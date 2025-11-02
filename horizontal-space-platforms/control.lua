require "my_math"

script.on_init(function()
    -- storage.platform_speeds = storage.platform_speeds or {}
    storage.asteroids = storage.asteroids or {}
    storage.asteroid_movements = storage.asteroid_movements or {}
    storage.asteroid_positions = storage.asteroid_positions or {}
end)
script.on_configuration_changed(function()
    -- storage.platform_speeds = storage.platform_speeds or {}
    storage.asteroids = storage.asteroids or {}
    storage.asteroid_movements = storage.asteroid_movements or {}
    storage.asteroid_positions = storage.asteroid_positions or {}
end)

local ASTEROID_SPEED_TO_PLATFORM_SPEED_RATIO = 1--0.875 -- Literally a magic number (its more complicated because its interpolated, etc.)

local function rotate90(vec)
    local nvec = {}
    local x = vec[1] or vec.x
    local y = vec[2] or vec.y
    nvec.x = -y
    nvec.y = x
    return nvec
end

local function platform_bounds(surface)
    local tiles = surface.find_tiles_filtered{
        -- name = "empty-space",           -- For some reason this finds some tiles far away
        -- invert = true,                  -- (something to do with chunk generation?)
        name = "space-platform-foundation" -- Resort to this which doesn't account for modded foundations
    }
    local min_x, min_y, max_x, max_y = 0,0,0,0
    for _, tile in pairs(tiles) do
        min_x = math.min(min_x, tile.position.x)
        min_y = math.min(min_y, tile.position.y)
        max_x = math.max(max_x, tile.position.x)
        max_y = math.max(max_y, tile.position.x)
        -- rendering.draw_circle{
        --     color = {0.125,0.25,0.125,0.25},
        --     radius = 0.5,
        --     filled = true,
        --     target = {tile.position.x+0.5, tile.position.y+0.5},
        --     surface = surface,
        --     time_to_live = 300,
        -- }
    end
    min_x = min_x + 0.5
    min_y = min_y + 0.5
    max_x = max_x + 0.5
    max_y = max_y + 0.5
    return min_x, min_y, max_x, max_y
end

local asteroid_offset = prototypes.utility_constants.asteroid_spawning_offset

-- From empirical observation, asteroids only spawn on top, left and right sides
local function is_within_offset(asteroid)
    local min_x, min_y, max_x, max_y = platform_bounds(asteroid.surface)
    local pos = asteroid.position
    local epsilon = 1.1
    local left_edge_x  = min_x + asteroid_offset.left_top.x
    local right_edge_x = max_x + asteroid_offset.right_bottom.x
    local top_edge_y   = min_y + asteroid_offset.left_top.y
    if math.abs(pos.y - top_edge_y)   < epsilon then return true end
    if math.abs(pos.x - left_edge_x)  < epsilon then return true end
    if math.abs(pos.x - right_edge_x) < epsilon then return true end
    -- game.print(serpent.line{posx = pos.x, posy = pos.y, lex = left_edge_x, rex = right_edge_x, tey = top_edge_y})
    -- rendering.draw_text{
    --     text = tostring(pos.x)..", "..tostring(pos.y),
    --     target = {entity=asteroid, offset={0,-1}},
    --     surface = asteroid.surface,
    --     color = {1,1,1,1},
    -- }
    return false
end

script.on_event(defines.events.on_script_trigger_effect, function(event)
    if event.effect_id ~= "hsp-asteroid-created" then return end
    local asteroid = event.source_entity
    ---@cast asteroid LuaEntity
    script.register_on_object_destroyed(asteroid)
    storage.asteroids[asteroid.unit_number] = asteroid

    local platform = asteroid.surface.platform
    local wo = is_within_offset(asteroid)
    if wo then
        asteroid.teleport(rotate90(asteroid.position), nil, true)
        local mov = asteroid.get_movement()
        local new_mov = rotate90(mov)
        -- game.print(serpent.line(asteroid.get_movement()).." | "..serpent.line(mov).." m "..tostring(magnitude))
        -- local acceleration = platform.speed - (storage.platform_speeds[platform.surface.name] or 0)
        -- local a = acceleration * -ASTEROID_SPEED_TO_PLATFORM_SPEED_RATIO
        -- local new_mov = vec2.add(mov, {a, a})
        asteroid.set_movement(new_mov, vec2.length(new_mov))
        -- game.print(serpent.line(mov).." | "..serpent.line(asteroid.get_movement()))
        -- rendering.draw_circle{
        --     color = {0,1,0,1},
        --     radius = 0.5,
        --     filled = true,
        --     target = asteroid,
        --     surface = asteroid.surface
        -- }
        -- game.tick_paused = true
    else
        -- game.print(asteroid.gps_tag)
        -- rendering.draw_circle{
        --     color = {1,0,1,1},
        --     radius = 0.5,
        --     filled = true,
        --     target = asteroid,
        --     surface = asteroid.surface
        -- }
    end
    storage.asteroid_movements[asteroid.unit_number] = asteroid.get_movement()
    storage.asteroid_positions[asteroid.unit_number] = asteroid.position
end)

script.on_event(defines.events.on_tick, function(event)
    for unit_number, asteroid in pairs(storage.asteroids) do
        if not asteroid.valid then goto next_asteroid end
        local mov = asteroid.get_movement()
        -- local diff = vec2.sub(mov, storage.asteroid_movements[unit_number])
        -- local new_mov = vec2.sub(mov, diff)
        -- new_mov = storage.asteroid_movements[unit_number]
        -- -- new_mov = vec2.add(new_mov, rotate90(diff))
        -- asteroid.set_movement(new_mov, vec2.length(new_mov))
        -- rendering.draw_line{
        --     from = asteroid.position,
        --     to = vec2.add(asteroid.position, vec2.scale(mov, 100)),
        --     color = {1,0,0,1},
        --     surface = asteroid.surface,
        --     width = 4,
        --     time_to_live = 1,
        -- }
        local new_pos = vec2.add(storage.asteroid_positions[unit_number], storage.asteroid_movements[unit_number])
        asteroid.teleport(new_pos)
        
        storage.asteroid_movements[unit_number] = mov
        storage.asteroid_positions[asteroid.unit_number] = asteroid.position
        ::next_asteroid::
    end
end)

--[=[script.on_event(defines.events.on_tick, function(event)
    local surface = game.players[1].surface
    local platform = surface.platform
    local acceleration = platform.speed - (storage.platform_speeds[surface.name] or 0)
    local asteroids = surface.find_entities_filtered{type = "asteroid"}
    for _, asteroid in pairs(asteroids) do
        local mov = asteroid.get_movement()
        local a = acceleration * -ASTEROID_SPEED_TO_PLATFORM_SPEED_RATIO
        local new_mov = vec2.add(mov, {a, a})
        asteroid.set_movement(new_mov, vec2.length(new_mov))
    end
    -- TODO: on_surface_renamed
    storage.platform_speeds[surface.name] = platform.speed
    --[[
    local surface = game.players[1].surface
    if storage.asteroid and storage.asteroid.valid then
        local mov = storage.asteroid.get_movement()
        local diff = vec2.sub(mov, (storage.asteroid_movement or {0,0}))
        local speed_diff = surface.platform.speed - (storage.platform_speed or 0)
        do -- per tick diff
            if speed_diff > 0 or vec2.length_squared(diff) > 0 then
                -- game.print(serpent.line(diff).." "..tostring(speed_diff))
            end
            storage.asteroid_movement = mov
            storage.platform_speed = surface.platform.speed
        end
        do -- total diff
            if storage.wait_1_tick then storage.wait_1_tick = false return end
            -- local diff = vec2.sub(mov, (storage.starting_movement or {0,0}))
            -- local speed_diff = surface.platform.speed - (storage.starting_speed or 0)
            storage.total_diff = vec2.add((storage.total_diff or {0,0}), diff)
            storage.total_speed_diff = (storage.total_speed_diff or 0) + speed_diff
            local ratio = vec2.length(storage.total_diff)/storage.total_speed_diff
            game.print(serpent.line(storage.total_diff).." "..tostring(storage.total_speed_diff).."r: "..ratio.." ("..tostring(ratio*60)..")")
        end
    else
        local asteroids = surface.find_entities_filtered{type = "asteroid"}
        local asteroid = asteroids[1]
        if not asteroid then return end
        game.print("\n === Asteroid changed === \n")
        storage.asteroid = asteroid
        rendering.draw_circle{
            color = {1,0,0,1},
            radius = 3,
            filled = true,
            target = asteroid,
            surface = surface
        }
        storage.starting_movement = asteroid.get_movement()
        storage.starting_speed = surface.platform.speed
        storage.total_diff = {0,0}
        storage.total_speed_diff = 0
        storage.wait_1_tick = true
    end
    --]]
end--]=]
require("horizontal-space-platforms/my_math")

local uc = data.raw["utility-constants"]["default"]

local function rotate90(vec)
	local nvec = {}
	local x = vec[1] or vec.x
	local y = vec[2] or vec.y
	nvec.x = -y
	nvec.y = x
	return nvec
end

function bb.rotate90(box)
	box = bb.normalize_format(box)
	local a = rotate90(box.left_top)
	local b = rotate90(box.right_bottom)
	local left = math.min(a.x, b.x)
	local right = math.max(a.x, b.x)
	local top = math.min(a.y, b.y)
	local bottom = math.max(a.y, b.y)
	return { left_top = { left, top }, right_bottom = { right, bottom } }
end

local function script_created_effect(name)
	return {
		type = "direct",
		action_delivery = {
			type = "instant",
			source_effects = {
				type = "script",
				effect_id = name,
			},
		},
	}
end

uc.space_platform_starfield_movement_vector = rotate90(uc.space_platform_starfield_movement_vector)
space_platform_acceleration_expression =
	"(thrust / (1 + weight / 10000000) - ((1500 * speed * speed + 1500 * abs(speed)) * (height * 0.5) + 10000) * sign(speed)) / weight / 60"
-- error(serpent.block(uc.asteroid_spawning_offset))

for _, prototype in pairs(data.raw["asteroid"]) do
	prototype.created_effect = script_created_effect("hsp-asteroid-created")
end
-- for _, prototype in pairs(data.raw["asteroid-chunk"]) do
--     prototype.created_effect = script_created_effect("hsp-asteroid-chunk-created")
-- end

local thruster = data.raw.thruster.thruster

thruster.fuel_fluid_box.pipe_connections[1].position = rotate90(thruster.fuel_fluid_box.pipe_connections[1].position)
thruster.fuel_fluid_box.pipe_connections[2].position = rotate90(thruster.fuel_fluid_box.pipe_connections[2].position)
thruster.oxidizer_fluid_box.pipe_connections[1].position =
	rotate90(thruster.oxidizer_fluid_box.pipe_connections[1].position)
thruster.oxidizer_fluid_box.pipe_connections[2].position =
	rotate90(thruster.oxidizer_fluid_box.pipe_connections[2].position)
thruster.fuel_fluid_box.pipe_connections[1].direction = defines.direction.north
thruster.fuel_fluid_box.pipe_connections[2].direction = defines.direction.south
thruster.oxidizer_fluid_box.pipe_connections[1].direction = defines.direction.south
thruster.oxidizer_fluid_box.pipe_connections[2].direction = defines.direction.north
thruster.graphics_set.flame_position = rotate90(thruster.graphics_set.flame_position)

thruster.collision_box = bb.rotate90(thruster.collision_box)
thruster.selection_box = bb.rotate90(thruster.selection_box)
thruster.tile_buildability_rules[1].area = bb.rotate90(thruster.tile_buildability_rules[1].area)
thruster.tile_buildability_rules[2].area = bb.rotate90(thruster.tile_buildability_rules[2].area)
thruster.plumes.render_box = bb.rotate90(thruster.plumes.render_box)

thruster.graphics_set.animation = util.sprite_load("__Foundry-Autocomplete-1__/graphics/thruster", {
	animation_speed = 0.5,
	frame_count = 32,
	scale = 0.5,
	shift = { -3, 0 },
})
thruster.graphics_set.integration_patch = util.sprite_load("__Foundry-Autocomplete-1__/graphics/thruster-bckg", {
	scale = 0.5,
	shift = { -3, 0 },
})
thruster.graphics_set.working_visualisations[5] = {
	-- effect = "flicker",
	fadeout = true,
	animation = util.sprite_load("__Foundry-Autocomplete-1__/graphics/thruster-light", {
		animation_speed = 0.5,
		frame_count = 32,
		blend_mode = "additive",
		draw_as_glow = true,
		scale = 0.5,
		shift = { -3, 0 },
	}),
}
thruster.graphics_set.flame_effect = util.empty_sprite()
-- {
--     filename = "__space-age__/graphics/entity/thruster/thruster-flame.png",
--     width = 384,
--     height = 832
-- }
thruster.plumes = {
	render_box = bb.rotate90({ { -15, -10 }, { 15, 100 } }),
	min_probability = 0.08,
	max_probability = 1,
	min_y_offset = -4,
	max_y_offset = 0,
	stateless_visualisations = {
		{
			offset_y = { -0.1, 0.1 },
			offset_x = { -10.5, -10.5 },
			offset_z = { 0.0, 0.0 },

			speed_y = { -0.014, 0.014 },
			speed_x = { -0.5, -0.7 },
			speed_z = { -0.014, 0.014 },

			probability = 0.3,
			count = 3,
			age_discrimination = -10,
			period = 200,
			fade_in_progress_duration = 0.25,
			fade_out_progress_duration = 0.6,
			spread_progress_duration = 0.375,
			begin_scale = 0.25,
			end_scale = 1.25,
			affected_by_wind = false,
			render_layer = "smoke",
			can_lay_on_the_ground = false,
			animation = {
				width = 210,
				height = 253,
				scale = 0.5,
				line_length = 9,
				frame_count = 60,
				shift = { 0, 0 },
				priority = "high",
				animation_speed = 0.25,
				tint = { r = 1, b = 0.95, g = 0.97, a = 0.5 },
				filename = "__Foundry-Autocomplete-1__/graphics/thruster-smoke.png",
				flags = { "smoke" },
			},
		},
		{
			offset_y = { -0.2, 0.2 },
			offset_x = { -14.5, -14.5 },
			offset_z = { 0.0, 0.0 },

			speed_y = { -0.014, 0.014 },
			speed_x = { -0.55, -0.65 },
			speed_z = { -0.014, 0.014 },

			probability = 0.5,
			period = 60,
			age_discrimination = -6,
			fade_in_progress_duration = 0.5,
			fade_out_progress_duration = 0.5,
			begin_scale = 0.5,
			end_scale = 1.25,
			affected_by_wind = false,
			render_layer = "smoke",
			can_lay_on_the_ground = false,
			animation = {
				height = 2024 / 8,
				width = 1216 / 8,
				line_length = 10,
				frame_count = 60,
				shift = { 0, 0 },
				priority = "high",
				animation_speed = 0.25,
				tint = { r = 0.75, b = 0.75, g = 0.75, a = 1 },
				filename = "__Foundry-Autocomplete-1__/graphics/thruster-smoke-glow.png",
				flags = { "smoke" },
				draw_as_glow = true,
			},
		},
		{
			offset_y = { -0.25, 0.25 },
			offset_x = { -13.0, -13.0 },
			offset_z = { 0.0, 0.0 },

			speed_y = { -0.014, 0.014 },
			speed_x = { -0.5, -0.7 },
			speed_z = { -0.014, 0.014 },

			probability = 0.2,
			count = 2,
			period = 200,
			--age_discrimination = 0,
			fade_in_progress_duration = 0.3,
			fade_out_progress_duration = 0.7,
			begin_scale = 0.5,
			end_scale = 3.0,
			affected_by_wind = false,
			render_layer = "smoke",
			can_lay_on_the_ground = false,
			animation = {
				width = 210,
				height = 253,
				line_length = 9,
				frame_count = 60,
				shift = { 0, 0 },
				priority = "high",
				animation_speed = 0.1,
				tint = { r = 1, b = 0.95, g = 0.97, a = 1.0 },
				filename = "__Foundry-Autocomplete-1__/graphics/thruster-smoke.png",
				flags = { "smoke" },
			},
		},
	},
}
thruster.keep_animation = true
thruster.keep_animations = true

data:extend({
    {
        type = "assembling-machine",
        name = "teapot",
        crafting_categories = {"tea-brewing"},
        icon = "__Foundry-Autocomplete-1__/graphics/icons/teapot-icon.png",
        flags = {"placeable-neutral", "placeable-player", "player-creation"},
        minable = {mining_time = 0.2, result = "teapot"},
        localised_name = {"item-name.teapot"},
        hidden = false,
        max_health = 150,
        collision_box = {{-2.4, -2.4}, {2.4, 2.4}},
        selection_box = {{-2.5, -2.5}, {2.5, 2.5}},
        selectable_in_game = true,
        energy_source =
        {
        type = "electric",
        usage_priority = "secondary-input"
        },
        energy_usage = "1000kW",
        crafting_speed = 1,
        fluid_boxes = {
            {
                production_type = "input",
                volume = 2000,
                pipe_connections =
                {
                    {
                        flow_direction="input",
                        direction = defines.direction.south,
                        position = {-1, 2}
                    },
                    {
                        flow_direction= "input",
                        direction = defines.direction.south,
                        position = {1, 2}
                    }
                }
            },
        },
        graphics_set = {
        animation = {
            layers = {
                {
                    filename = "__Foundry-Autocomplete-1__/graphics/entity/teapot-spritesheet.png",
                    priority = "high",
                    width = 300,
                    height = 350,
                    frame_count = 120,
                    line_length = 11,
                    animation_speed = 1,
                    shift = util.by_pixel(0, 0),
                    scale = 0.5
                }

            }
        }
        }
    }
})

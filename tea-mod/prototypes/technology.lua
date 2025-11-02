local tea_processing = {
    type = "technology",
    name = "tea-processing",
    localised_name = {"technology-name.tea-processing"},
    icon = "__Foundry-Autocomplete-1__/graphics/icons/tea-hot-highres.png",
    icon_size = 256,
    essential = false,
    effects =
    {
        {
            type = "unlock-recipe",
            recipe = "tea-seed-from-wood"
        },
        {
            type = "unlock-recipe",
            recipe = "tea-drying"
        },
        {
            type = "unlock-recipe",
            recipe = "teapot"
        },
        {
            type = "unlock-recipe",
            recipe = "teacup"
        },
        {
            type = "unlock-recipe",
            recipe = "tea-brewing"
        },
        {
            type = "unlock-recipe",
            recipe = "tea-reheating"
        }
    },
    prerequisites = {"automation"},
    unit =
    {
        count = 10,
        ingredients =
        {
            {"automation-science-pack", 1}
        },
        time = 30
    }
}

data:extend({tea_processing})

local tea_plant = util.table.deepcopy(data.raw["plant"]["tree-plant"])
tea_plant.name = "tea-plant"
tea_plant.localised_name = {"entity-name.tea-plant"}
tea_plant.minable.results = {
    {
        type = "item",
        name = "tea-leaves",
        amount_min = 5,
        amount_max = 15
    },
    {
        type = "item",
        name = "tea-seed",
        amount_min = 0,
        amount_max = 3
    }
}
tea_plant.collision_box = {left_top = {-0.1, -0.1}, right_bottom = {0.1, 0.1}}
tea_plant.selection_box = {left_top = {-1.5, -1.5}, right_bottom = {1.5, 1.5}}

tea_plant.pictures = {
    sheet = {
        filename = "__Foundry-Autocomplete-1__/graphics/plants/teaplant_combined_3x3.png",
        width = 192,
        height = 192,
        scale = 0.5
    }
}
tea_plant.icon = "__Foundry-Autocomplete-1__/graphics/icons/teaplant-icon.png"

tea_plant.variations = nil
tea_plant.variation_weights = nil

data:extend({tea_plant})

local tea_seed_from_wood = util.table.deepcopy(data.raw["recipe"]["wood-processing"])
tea_seed_from_wood.name = "tea-seed-from-wood"
tea_seed_from_wood.localised_name = {"recipe-name.tea-seed-from-wood"}
tea_seed_from_wood.ingredients = {
    {name = "wood", amount = 1, type = "item"}
}
tea_seed_from_wood.results = {
    {name = "tea-seed", amount = 1, type = "item"}
}

tea_seed_from_wood.icon = "__Foundry-Autocomplete-1__/graphics/icons/tea-seed-from-wood.png"

data:extend({tea_seed_from_wood})

local tea_drying = util.table.deepcopy(data.raw["recipe"]["iron-plate"])
tea_drying.name = "tea-drying"
localised_name = {"recipe-name.tea-drying"}
tea_drying.ingredients = {
    {name = "tea-oxidized", amount = 1, type = "item"}
}
tea_drying.results = {
    {name = "tea-black", amount = 1, type = "item"}
}
data:extend({tea_drying})

local teacup = util.table.deepcopy(data.raw["recipe"]["iron-gear-wheel"])
teacup.name = "teacup"
localised_name = {"recipe-name.teacup"}
teacup.ingredients = {
    {name = "stone-brick", amount = 1, type = "item"}
}
teacup.results = {
    {name = "teacup", amount = 1, type = "item"}
}
data:extend({teacup})

local teapot = util.table.deepcopy(data.raw["recipe"]["iron-gear-wheel"])
teapot.name = "teapot"
localised_name = {"recipe-name.teapot"}
teapot.ingredients = {
    {name = "stone-brick", amount = 20, type = "item"},
    {name = "copper-cable", amount = 6, type = "item"},
    {name = "iron-gear-wheel", amount = 10, type = "item"},
}
teapot.results = {
    {name = "teapot", amount = 1, type = "item"}
}
teapot.order = "a[teapot]"

data:extend({teapot})

local tea_brewing = {
    type = "recipe",
    subgroup = "fluid-recipes",
    name = "tea-brewing",
    localised_name = {"recipe-name.tea-brewing"},
    allow_productivity = true,
    category = "tea-brewing",
    enabled = true, -- TODO: research
    energy_required = 10,
    ingredients = {
        {
            amount = 10,
            name = "tea-black",
            type = "item"
        },
        {
            amount = 1,
            name = "teacup",
            type = "item"
        },
        {
            amount = 100,
            name = "water",
            type = "fluid"
        }
    },
    order = "a[tea]",
    results = {
        {
            amount = 1,
            name = "tea-hot",
            type = "item"
        }
    }
}

data:extend({tea_brewing})

local tea_reheating = util.table.deepcopy(data.raw["recipe"]["iron-plate"])
tea_reheating.name = "tea-reheating"
tea_reheating.localised_name = {"recipe-name.tea-reheating"}
tea_reheating.ingredients = {
    {name = "tea-cold", amount = 1, type = "item"}
}
tea_reheating.results = {
    {name = "tea-hot", amount = 1, type = "item"}
}
data:extend({tea_reheating})

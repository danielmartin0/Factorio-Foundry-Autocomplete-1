local tea_seed = util.table.deepcopy(data.raw["item"]["yumako-seed"])

tea_seed.name = "tea-seed"
tea_seed.localised_name = {"item-name.tea-seed"}
tea_seed.plant_result = "tea-plant"
tea_seed.place_result = "tea-plant"
tea_seed.icon = "__Foundry-Autocomplete-1__/graphics/icons/tea-seed.png"
tea_seed.pictures = nil
tea_seed.localised_description = nil

data:extend({tea_seed})

local tea_leaves = util.table.deepcopy(data.raw["item"]["wood"])
tea_leaves.type = "item"
tea_leaves.name = "tea-leaves"

tea_leaves.localised_name = {"item-name.tea-leaves"}
tea_leaves.spoil_result = "tea-oxidized"
tea_leaves.spoil_ticks = 18000

tea_leaves.icon = "__Foundry-Autocomplete-1__/graphics/icons/tealeaf_1.png"
tea_leaves.pictures = {}
for i = 1, 4 do
    tea_leaves.pictures[i] = {
        filename = "__Foundry-Autocomplete-1__/graphics/icons/tealeaf_"..tostring(2*i)..".png",
        width = 64,
        height = 64,
        scale = 0.5
    }
end

data:extend({tea_leaves})

local tea_oxidized = util.table.deepcopy(data.raw["item"]["wood"])
tea_oxidized.type = "item"
tea_oxidized.name = "tea-oxidized"
tea_oxidized.localised_name = {"item-name.tea-oxidized"}
tea_oxidized.spoil_result = nil
tea_oxidized.spoil_ticks = 0

tea_oxidized.icon = "__Foundry-Autocomplete-1__/graphics/icons/tealeaf_dry_1.png"
tea_oxidized.pictures = {}
for i = 1, 4 do
    tea_oxidized.pictures[i] = {
        filename = "__Foundry-Autocomplete-1__/graphics/icons/tealeaf_dry_"..tostring(2*i)..".png",
        width = 64,
        height = 64,
        scale = 0.5
    }
end

data:extend({tea_oxidized})

local tea_black = util.table.deepcopy(data.raw["item"]["wood"])
tea_black.type = "item"
tea_black.name = "tea-black"
tea_black.localised_name = {"item-name.tea-black"}
tea_black.spoil_result = nil
tea_black.icon = "__Foundry-Autocomplete-1__/graphics/icons/tea-black.png"
tea_black.pictures = nil

data:extend({tea_black})

local teapot = util.table.deepcopy(data.raw["item"]["oil-refinery"])
teapot.name = "teapot"
teapot.localised_name = {"item-name.teapot"}
teapot.icon = "__Foundry-Autocomplete-1__/graphics/icons/teapot-icon.png"

teapot.place_result = "teapot"
data:extend({teapot})

local teacup = util.table.deepcopy(data.raw["item"]["barrel"])
teacup.name = "teacup"
teacup.localised_name = {"item-name.teacup"}
teacup.icon = "__Foundry-Autocomplete-1__/graphics/icons/teacup.png"

data:extend({teacup})

local tea_hot = util.table.deepcopy(data.raw["capsule"]["bioflux"])
tea_hot.name = "tea-hot"
tea_hot.localised_name = {"item-name.tea-hot"}
tea_hot.icon = "__Foundry-Autocomplete-1__/graphics/icons/tea-hot.png"
tea_hot.spoil_result = "tea-cold"
tea_hot.spoil_ticks = 216000

data:extend({tea_hot})

local tea_cold = util.table.deepcopy(data.raw["item"]["barrel"])
tea_cold.name = "tea-cold"
tea_cold.localised_name = {"item-name.tea-cold"}
tea_cold.icon = "__Foundry-Autocomplete-1__/graphics/icons/tea-cold.png"

data:extend({tea_cold})

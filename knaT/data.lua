local knat_entity = util.table.deepcopy(data.raw['car']['tank'])
local knat_item = util.table.deepcopy(data.raw['item-with-entity-data']['tank'])
local knat_recipe = util.table.deepcopy(data.raw['recipe']['tank'])
local knat_technology = util.table.deepcopy(data.raw['technology']['tank'])

knat_item.name = 'knat'
knat_item.icon = '__Foundry-Autocomplete-1__/graphics/knat-icon.png'
knat_item.place_result = 'knat'

knat_technology.name = 'knat'
knat_technology.icon = '__Foundry-Autocomplete-1__/graphics/knat-technology-icon.png'
knat_technology.effects[1].recipe = 'knat'
knat_technology.prerequisites = { "explosives", "military-3", "automobilism" }

knat_recipe.name = 'knat'
knat_recipe.ingredients = {
    { type = "item", name = "advanced-circuit", amount = 32 },
    { type = "item", name = "iron-gear-wheel",  amount = 50 },
    { type = "item", name = "steel-plate",      amount = 15 },
    { type = "item", name = "engine-unit",      amount = 10 },
}
knat_recipe.results = { { type = 'item', name = 'knat', amount = 1 } }

knat_entity.name = 'knat'
knat_entity.icon = '__Foundry-Autocomplete-1__/graphics/knat-icon.png'
knat_entity.minable.result = 'knat'
knat_entity.resistances = {
    {
        type = "acid",
        decrease = 15,
        percent = 60
    },
    {
        type = "explosion",
        decrease = 15,
        percent = 60
    },
    {
        type = "impact",
        decrease = 50,
        percent = 80
    },
    {
        type = "physical",
        decrease = 15,
        percent = 70
    },
    {
        type = "fire",
        decrease = 0,
        percent = 70
    }
}
knat_entity.light[1].source_orientation_offset = knat_entity.light[1].source_orientation_offset + 0.5
knat_entity.light[2].source_orientation_offset = knat_entity.light[2].source_orientation_offset + 0.5
knat_entity.animation.layers[1].stripes = {
    {
        filename = "__base__/graphics/entity/tank/tank-base-3.png",
        width_in_frames = 2,
        height_in_frames = 16
    },
    {
        filename = "__base__/graphics/entity/tank/tank-base-4.png",
        width_in_frames = 2,
        height_in_frames = 16
    },
    {
        filename = "__base__/graphics/entity/tank/tank-base-1.png",
        width_in_frames = 2,
        height_in_frames = 16
    },
    {
        filename = "__base__/graphics/entity/tank/tank-base-2.png",
        width_in_frames = 2,
        height_in_frames = 16
    }
}
knat_entity.animation.layers[2].stripes = util.multiplystripes(2, {
    {
        filename = "__Foundry-Autocomplete-1__/graphics/knat-base-mask-recropped-1.png",
        width_in_frames = 1,
        height_in_frames = 16
    },
    {
        filename = "__Foundry-Autocomplete-1__/graphics/knat-base-mask-recropped-2.png",
        width_in_frames = 1,
        height_in_frames = 16
    },
    {
        filename = "__Foundry-Autocomplete-1__/graphics/knat-base-mask-recropped-3.png",
        width_in_frames = 1,
        height_in_frames = 16
    },
    {
        filename = "__Foundry-Autocomplete-1__/graphics/knat-base-mask-recropped-4.png",
        width_in_frames = 1,
        height_in_frames = 16
    }
})
knat_entity.animation.layers[3].stripes = util.multiplystripes(2, {
    {
        filename = "__base__/graphics/entity/tank/tank-base-shadow-3.png",
        width_in_frames = 1,
        height_in_frames = 16
    },
    {
        filename = "__base__/graphics/entity/tank/tank-base-shadow-4.png",
        width_in_frames = 1,
        height_in_frames = 16
    },
    {
        filename = "__base__/graphics/entity/tank/tank-base-shadow-1.png",
        width_in_frames = 1,
        height_in_frames = 16
    },
    {
        filename = "__base__/graphics/entity/tank/tank-base-shadow-2.png",
        width_in_frames = 1,
        height_in_frames = 16
    },
})
for _, turret_layer in pairs(knat_entity.turret_animation.layers) do
    turret_layer.middle_orientation = 0
end
knat_entity.light_animation.middle_orientation = 0

knat_entity.guns = { "tank-flamethrower", "tank-machine-gun", "tank-cannon" }

data:extend({ knat_item, knat_technology, knat_recipe, knat_entity })

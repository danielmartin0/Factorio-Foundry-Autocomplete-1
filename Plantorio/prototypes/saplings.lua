-- We want assembling machines plantable BUT we don't want to change the vanilla prototypes as this mod needs to work with other mods
-- Make a "sapling" item (item/recipe/entity)
-- Entity needs to die -> spawn assembler
-- Kill entity using the captive spawner starvation mechanic

-- We make a new recipe that consumes nutrients but helps the machines grow faster:
data:extend({
  { type = "recipe-category", name = "growing-phase" }
})

data:extend({
  {
    type = "recipe",
    name = "fertiliser",
    category = "growing-phase",
    enabled = true,
    energy_required = 5,
    ingredients = {
      {type="item", name="nutrients", amount=1}
    },
    results = {}, -- produces nothing, crafting makes the plants "die" faster
    auto_recycle = false,
    icon = "__Foundry-Autocomplete-1__/graphics/entity/sapling/sapling.png",
    icon_size = 626
  }
})

-- Sapling entity
local saplings = {}

-- sadly can't mass deepcopy as we'd have to strip all kinds of fluid boxes working animation pipe covers etc
for name, machine in pairs(data.raw["assembling-machine"]) do
  local sap = {
      type = "assembling-machine",
      name = name .. "-sapling",
      icon = "__Foundry-Autocomplete-1__/graphics/entity/sapling/sapling.png",
      icon_size = 64,
      flags = {"placeable-neutral", "player-creation"},
      minable = {mining_time = 0.2, result = nil},
      max_health = machine.max_health or 100,
      corpse = nil,
      dying_trigger_effect = { type="create-entity", entity_name=name, as_enemy=false, ignore_no_enemies_mode=true, protected=true },
      create_ghost_on_death = false,
      crafting_categories = {"growing-phase"},
      fixed_recipe = "fertiliser",
      energy_usage = "10kW",
      crafting_speed = 1,
      energy_source = {
          type = "void",
          usage_priority = "secondary-input"
      },
      production_health_effect = { not_producing = -1/60, producing = -10/60 },
      collision_box = machine.collision_box,
      selection_box = machine.selection_box,
      graphics_set = {
          animation = {
              layers = {
                  {
                      filename = "__Foundry-Autocomplete-1__/graphics/entity/sapling/sapling.png",
                      priority = "high",
                      width = 626,
                      height = 626,
                      frame_count = 1,
                      shift = util.by_pixel(0, 2),
                      scale = 0.3
                  }
              }
          }
      }
  }

  table.insert(saplings, sap)
end

data:extend(saplings)
-- Sapling item
local sapling_items = {}

for name, item in pairs(data.raw["item"]) do
  if item.place_result and data.raw["assembling-machine"][item.place_result] then
    local sap = table.deepcopy(item)
    sap.name = name .. "-sapling"
    sap.place_result = item.place_result .. "-sapling"
    table.insert(sapling_items, sap)
    local base_icon = item.icon or (item.icons and item.icons[1] and item.icons[1].icon)
    local base_icon_size = item.icon_size or (item.icons and item.icons[1] and item.icons[1].icon_size) or 64
    sap.icons = {
      { icon = base_icon, icon_size = base_icon_size, scale = 8, shift = {2, 2}, draw_background = true },
      { icon = "__Foundry-Autocomplete-1__/graphics/entity/sapling/sapling.png", icon_size = 626, scale = 1, shift = {-11, -11}, draw_background = true }
    }
  end
end

data:extend(sapling_items)

-- Recipes
local sapling_recipes = {}

for name, recipe in pairs(data.raw["recipe"]) do
  if data.raw["assembling-machine"][name] then
    local sap = table.deepcopy(recipe)
    sap.name = name .. "-sapling"
    sap.enabled = true  -- later lock behind tech
    sap.ingredients = {
      {type="item", name=name, amount=1},
      {type="item", name="landfill", amount=5}
    }
    sap.results = {
      {type="item", name=name .. "-sapling", amount=5}
    }
    sap.auto_recycle = true
    sap.icon = nil
    table.insert(sapling_recipes, sap)
  end
end

data:extend(sapling_recipes)

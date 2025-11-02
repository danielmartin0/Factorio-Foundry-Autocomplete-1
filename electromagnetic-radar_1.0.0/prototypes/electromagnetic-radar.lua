local hit_effects = require("__base__/prototypes/entity/hit-effects")
local item_sounds = require("__base__.prototypes.item_sounds")
local item_tints = require("__base__.prototypes.item-tints")

 data.extend({
 {
    type = "radar",
    name = "electromagnetic-radar",
    icon = "__Foundry-Autocomplete-1__/graphics/icons/electromagnetic-radar.png",
    flags = {"placeable-player", "player-creation"},
    minable = {mining_time = 0.1, result = "radar"},
    fast_replaceable_group = "radar",
    max_health = 450,
    corpse = "radar-remnants",
    dying_explosion = "radar-explosion",
    resistances =
    {
      {
        type = "fire",
        percent = 90
      },
      {
        type = "impact",
        percent = 50
      }
    },
    collision_box = {{-1.2, -1.2}, {1.2, 1.2}},
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    damaged_trigger_effect = hit_effects.entity(),
    energy_per_sector = "15MJ",
    max_distance_of_sector_revealed = 30,
    max_distance_of_nearby_sector_revealed = 6,
    energy_per_nearby_scan = "200kJ",
    energy_source =
    {
      type = "electric",
      usage_priority = "secondary-input"
    },
    energy_usage = "900kW",
    pictures =
    {
      layers =
      {
        {
          filename = "__Foundry-Autocomplete-1__/graphics/entity/electromagnetic-radar/electromagnetic-radar.png",
          priority = "low",
          width = 250,
          height = 350,
          apply_projection = false,
          direction_count = 64,
          line_length = 8,
          shift = util.by_pixel(1.0, -34.0),
          scale = 0.5
        },
        {
          filename = "__Foundry-Autocomplete-1__/graphics/entity/electromagnetic-radar/electromagnetic-radar-shadow.png",
          priority = "low",
          width = 320,
          height = 186,
          apply_projection = false,
          direction_count = 64,
          line_length = 8,
          shift = util.by_pixel(30.0, 16.0),
          draw_as_shadow = true,
          scale = 0.5
        }
      }
    },
    impact_category = "metal",
    working_sound =
    {
      sound = {filename = "__base__/sound/radar.ogg", volume = 0.8, modifiers = volume_multiplier("main-menu", 2.0)},
      max_sounds_per_prototype = 3,
      use_doppler_shift = false
    },
    radius_minimap_visualisation_color = {0.059, 0.092, 0.235, 0.275},
    rotation_speed = 0.01,
    water_reflection =
    {
      pictures =
      {
        filename = "__Foundry-Autocomplete-1__/graphics/entity/electromagnetic-radar/electromagnetic-radar-reflection.png",
        priority = "extra-high",
        width = 218,
        height = 213,
        shift = util.by_pixel(5, 35),
        variation_count = 1,
        scale = 5
      },
      rotate = false,
      orientation_to_variation = false
    },
    is_military_target = false,
    circuit_connector = circuit_connector_definitions["radar"],
    circuit_wire_max_distance = default_circuit_wire_max_distance
  },
--------------- ITEM
  {
    type = "item",
    name = "electromagnetic-radar",
    localised_name = {"entity-name.electromagnetic-radar"},
    localised_description = {"entity-description.electromagnetic-radar"},
    icon = "__Foundry-Autocomplete-1__/graphics/icons/electromagnetic-radar.png",
    subgroup = "defensive-structure",
    order = "d[radar]-a[radar]-b",
    inventory_move_sound = item_sounds.metal_large_inventory_move,
    pick_sound = item_sounds.metal_large_inventory_pickup,
    drop_sound = item_sounds.metal_large_inventory_move,
    place_result = "electromagnetic-radar",
    stack_size = 50,
    random_tint_color = item_tints.iron_rust
  },
--------------- RECIPE
  {
    type = "recipe",
    name = "electromagnetic-radar",
    ingredients =
    {
      {type = "item", name = "electronic-circuit", amount = 5},
      {type = "item", name = "iron-gear-wheel", amount = 5},
      {type = "item", name = "iron-plate", amount = 10}
    },
    results = {{type="item", name="electromagnetic-radar", amount=1}},
    enabled = false
  },
--------------- TECH
  {
    type = "technology",
    name = "electromagnetic-radar",
    localised_name = {"entity-name.electromagnetic-radar"},
    localised_description = {"entity-description.electromagnetic-radar"},
    icon = "__Foundry-Autocomplete-1__/graphics/technology/electromagnetic-radar.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "electromagnetic-radar"
      }
    },
    prerequisites = {"radar"},
    unit =
    {
      count = 500,
      ingredients = {
          {"automation-science-pack", 1},
          {"logistic-science-pack", 1},
          {"chemical-science-pack", 1},
          {"space-science-pack", 1},
          {"electromagnetic-science-pack", 1}
        },
      time = 30
    }
  },
})
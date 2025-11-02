-- ctrl-h cerveza-name to whatever the final mod name is
data:extend{
    {
	type="capsule",
	name="cold-one",
    subgroup="capsule",
    icon = "__cerveza-name__/graphics/cerveza.png",
    color_hint = { text = "B" },
	subgroup="raw-resource",
	order = "i[raw-fish]",
	capsule_action =
    {
      type = "use-on-self",
      attack_parameters =
      {
        type = "projectile",
        activation_type = "consume",
        ammo_category = "capsule",
        cooldown = 600,
        range = 0,
        ammo_type =
        {
          target_type = "position",
          action =
          {
            type = "direct",
            action_delivery =
            {
              type = "instant",
              target_effects =
              {
                {
                  type = "damage",
                  damage = {type = "poison", amount = -80},
                  use_substitute = false
                },
                {
                  type = "play-sound",
              sound = "__cerveza-name__/sound/burp.ogg"
                },
                {
                type = "create-sticker",
                sticker = "intoxicated-sticker",
                show_in_tooltip = true
              }


              }
            }
          }
        }
      }
    },
    stack_size = 100,
    weight = 1 * tons / 100 / 3
    },
    {
    type="sticker",
    name="intoxicated-sticker",
    duration_in_ticks=600,
    damage_interval=30,
    damage_per_tick={amount=1,type="poison"},
    target_movement_modifier=0.5,
    vehicle_speed_modifier=-2,
    target_movement_modifier_to=0.9,
    vehicle_friction_modifier=0.2
    }, {
    type="recipe",
    name="cold-one",
    enabled=true,
    item_subgroup="capsule",
    ingredients={
            {
                type = "item",
                name = "wood",
                amount = 10
            }
        },
    results={
             {
                type = "item",
                name = "cold-one",
                amount = 1
             }
            }
    }
}

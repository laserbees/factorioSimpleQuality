local config = require("lib.config")

local function apply_hand_crafting(force)
  force.manual_crafting_speed_modifier = config.get("hand-crafting-multiplier") - 1
end

local function apply_all()
  for _, force in pairs(game.forces) do
    apply_hand_crafting(force)
  end
end

script.on_init(apply_all)
script.on_configuration_changed(apply_all)
script.on_event(defines.events.on_force_created, function(event)
  apply_hand_crafting(event.force)
end)

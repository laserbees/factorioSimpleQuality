local config = require("lib.config")
local p = config.prefix
local defaults = config.presets.casual

local function double(name, order, min, max)
  return { type = "double-setting", name = p .. name, setting_type = "startup",
           default_value = defaults[name], minimum_value = min, maximum_value = max, order = order }
end

local function int(name, order, min, max)
  return { type = "int-setting", name = p .. name, setting_type = "startup",
           default_value = defaults[name], minimum_value = min, maximum_value = max, order = order }
end

local function bool(name, order)
  return { type = "bool-setting", name = p .. name, setting_type = "startup",
           default_value = defaults[name], order = order }
end

data:extend({
  { type = "string-setting", name = p .. "preset", setting_type = "startup",
    default_value = "casual", allowed_values = config.preset_names, order = "a" },

  { type = "string-setting", name = p .. "tiers", setting_type = "startup",
    default_value = defaults["tiers"],
    allowed_values = { "normal-rare-legendary", "normal-legendary", "all" }, order = "b-a" },
  bool("early-unlock", "b-b"),
  double("quality-chance-multiplier", "b-c", 0.1, 10),
  int("tier-skip-chance", "b-d", 0, 100),
  double("base-quality", "b-e", 0, 10),
  bool("no-quality-speed-penalty", "b-f"),
  int("recycler-return", "b-g", 1, 75),
  bool("early-recycler", "b-h"),
  double("legendary-strength", "b-i", 1, 10),
  bool("biolab-quality-drain", "b-j"),

  double("research-cost-multiplier", "c-a", 0.01, 10),
  double("lab-speed-multiplier", "c-b", 0.1, 100),
  double("crafting-speed-multiplier", "c-c", 0.1, 100),
  double("mining-speed-multiplier", "c-d", 0.1, 100),
  double("hand-crafting-multiplier", "c-e", 0.1, 100),
})

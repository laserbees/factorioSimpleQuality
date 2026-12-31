local config = require("lib.config")
local p = config.prefix
local defaults = config.defaults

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
  -- Tiers and unlocks
  { type = "string-setting", name = p .. "tiers", setting_type = "startup",
    default_value = defaults["tiers"],
    allowed_values = { "normal-rare-legendary", "normal-legendary", "all" }, order = "a-a" },
  bool("early-unlock", "a-b"),
  bool("early-recycler", "a-c"),

  -- Getting quality
  double("quality-chance-multiplier", "b-a", 0.1, 20),
  int("tier-skip-chance", "b-b", 0, 100),
  bool("no-quality-speed-penalty", "b-c"),
  double("base-quality", "b-d", 0, 10),

  -- What each tier gives
  double("rare-strength", "c-a", 1, 20),
  double("legendary-strength", "c-b", 1, 20),
  double("rare-productivity-module", "c-c", 1, 20),
  double("legendary-productivity-module", "c-d", 1, 20),
  double("rare-inserter-chest", "c-e", 1, 20),
  double("legendary-inserter-chest", "c-f", 1, 20),
  double("rare-accumulator", "c-g", 1, 50),
  double("legendary-accumulator", "c-h", 1, 50),

  -- Research
  bool("biolab-quality-drain", "d-a"),
  double("rare-science-drain", "d-b", 0.01, 1),
  double("legendary-science-drain", "d-c", 0.01, 1),
  double("research-cost-multiplier", "d-d", 0.01, 10),
})

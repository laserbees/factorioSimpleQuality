-- Default value of every setting. Each one is its own startup setting, and
-- the data stage reads the value the player chose.

local config = {}

config.prefix = "sq-"

config.defaults = {
  ["tiers"] = "normal-rare-legendary",
  ["early-unlock"] = false,
  ["quality-chance-multiplier"] = 10,      -- four quality module 3s = 100%
  ["tier-skip-chance"] = 0,                -- always exactly one tier up
  ["base-quality"] = 0,
  ["no-quality-speed-penalty"] = true,
  ["early-recycler"] = true,
  ["biolab-quality-drain"] = true,
  ["rare-strength"] = 2,
  ["legendary-strength"] = 4,
  ["rare-productivity-module"] = 2.5,      -- prod module 3: +25%
  ["legendary-productivity-module"] = 5,   -- prod module 3: +50%
  ["rare-inserter-chest"] = 3,
  ["legendary-inserter-chest"] = 5,
  ["rare-accumulator"] = 5,
  ["legendary-accumulator"] = 10,
  ["rare-science-drain"] = 0.6,
  ["legendary-science-drain"] = 0.25,
  ["research-cost-multiplier"] = 0.1,
}

function config.get(name)
  return settings.startup[config.prefix .. name].value
end

return config

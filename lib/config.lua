-- Resolves each setting from the chosen preset, or from the individual
-- settings when the preset is "custom". Used by both data and control stages.

-- Per-tier values: "rare-*" and "legendary-*" set fields on those quality
-- prototypes. Vanilla values are 1 + 0.3 x level (rare 1.6, legendary 2.5) for
-- strength, prod modules, inserters and chests; 1 + level (3, 6) for
-- accumulators.
local vanilla = {
  ["tiers"] = "all",
  ["early-unlock"] = false,
  ["quality-chance-multiplier"] = 1,
  ["tier-skip-chance"] = 10,
  ["base-quality"] = 0,
  ["no-quality-speed-penalty"] = false,
  ["recycler-return"] = 25,
  ["early-recycler"] = false,
  ["rare-strength"] = 1.6,
  ["legendary-strength"] = 2.5,
  ["rare-productivity-module"] = 1.6,
  ["legendary-productivity-module"] = 2.5,
  ["rare-inserter-chest"] = 1.6,
  ["legendary-inserter-chest"] = 2.5,
  ["rare-accumulator"] = 3,
  ["legendary-accumulator"] = 6,
  ["rare-science-drain"] = 0.98,
  ["legendary-science-drain"] = 0.95,
  ["biolab-quality-drain"] = false,
  ["research-cost-multiplier"] = 1,
  ["lab-speed-multiplier"] = 1,
  ["crafting-speed-multiplier"] = 1,
  ["mining-speed-multiplier"] = 1,
  ["hand-crafting-multiplier"] = 1,
}

local function derive(base, changes)
  local result = {}
  for k, v in pairs(base) do result[k] = v end
  for k, v in pairs(changes) do result[k] = v end
  return result
end

local casual = derive(vanilla, {
  ["tiers"] = "normal-rare-legendary",
  ["quality-chance-multiplier"] = 10,      -- 4 quality module 3s = 100%
  ["tier-skip-chance"] = 0,                -- always exactly one tier up
  ["no-quality-speed-penalty"] = true,
  ["recycler-return"] = 50,
  ["early-recycler"] = true,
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
  ["biolab-quality-drain"] = true,
  ["research-cost-multiplier"] = 0.1,
  ["lab-speed-multiplier"] = 2,
  ["crafting-speed-multiplier"] = 1.5,
  ["mining-speed-multiplier"] = 1.5,
  ["hand-crafting-multiplier"] = 2,
})

local generous = derive(casual, {
  ["base-quality"] = 1,
  ["recycler-return"] = 75,
  ["research-cost-multiplier"] = 0.05,
  ["lab-speed-multiplier"] = 4,
  ["crafting-speed-multiplier"] = 2,
  ["mining-speed-multiplier"] = 2,
  ["hand-crafting-multiplier"] = 3,
})

local presets = { vanilla = vanilla, casual = casual, generous = generous }

local config = {}

config.prefix = "sq-"
config.presets = presets
config.preset_names = { "casual", "generous", "vanilla", "custom" }

function config.get(name)
  local preset = settings.startup[config.prefix .. "preset"].value
  if preset ~= "custom" then
    local value = presets[preset][name]
    if value == nil then error("Simple Quality: preset " .. preset .. " has no value for " .. name) end
    return value
  end
  return settings.startup[config.prefix .. name].value
end

return config

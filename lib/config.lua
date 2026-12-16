-- Resolves each setting from the chosen preset, or from the individual
-- settings when the preset is "custom". Used by both data and control stages.

local presets = {
  vanilla = {
    ["tiers"] = "all",
    ["early-unlock"] = false,
    ["quality-chance-multiplier"] = 1,
    ["tier-skip-chance"] = 10,
    ["base-quality"] = 0,
    ["no-quality-speed-penalty"] = false,
    ["recycler-return"] = 25,
    ["early-recycler"] = false,
    ["legendary-strength"] = 2.5,
    ["biolab-quality-drain"] = false,
    ["research-cost-multiplier"] = 1,
    ["lab-speed-multiplier"] = 1,
    ["crafting-speed-multiplier"] = 1,
    ["mining-speed-multiplier"] = 1,
    ["hand-crafting-multiplier"] = 1,
  },
  casual = {
    ["tiers"] = "normal-rare-legendary",
    ["early-unlock"] = false,
    ["quality-chance-multiplier"] = 2,
    ["tier-skip-chance"] = 25,
    ["base-quality"] = 0,
    ["no-quality-speed-penalty"] = true,
    ["recycler-return"] = 50,
    ["early-recycler"] = true,
    ["legendary-strength"] = 3,
    ["biolab-quality-drain"] = true,
    ["research-cost-multiplier"] = 0.5,
    ["lab-speed-multiplier"] = 2,
    ["crafting-speed-multiplier"] = 1.5,
    ["mining-speed-multiplier"] = 1.5,
    ["hand-crafting-multiplier"] = 2,
  },
  generous = {
    ["tiers"] = "normal-rare-legendary",
    ["early-unlock"] = false,
    ["quality-chance-multiplier"] = 3,
    ["tier-skip-chance"] = 40,
    ["base-quality"] = 1,
    ["no-quality-speed-penalty"] = true,
    ["recycler-return"] = 75,
    ["early-recycler"] = true,
    ["legendary-strength"] = 3.5,
    ["biolab-quality-drain"] = true,
    ["research-cost-multiplier"] = 0.25,
    ["lab-speed-multiplier"] = 4,
    ["crafting-speed-multiplier"] = 2,
    ["mining-speed-multiplier"] = 2,
    ["hand-crafting-multiplier"] = 3,
  },
}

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

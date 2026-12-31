local config = require("lib.config")
local get = config.get

-------------------------------------------------------------------------------
-- Helpers
-------------------------------------------------------------------------------

local energy_prefixes = { k = 1e3, M = 1e6, G = 1e9, T = 1e12, P = 1e15, E = 1e18 }

-- Multiplies an energy string such as "150kW" and returns a new string.
local function scale_energy(energy, factor)
  if type(energy) ~= "string" or factor == 1 then return energy end
  local number, prefix, unit = energy:match("^([%d%.eE%+%-]+)(%a?)([WJ])$")
  if not number then return energy end
  local value = tonumber(number) * (energy_prefixes[prefix] or 1) * factor
  -- Plain decimal notation: the engine's energy parser does not take exponents.
  local text = string.format("%.3f", value):gsub("0+$", ""):gsub("%.$", "")
  return text .. unit
end

local function has_category(recipe, category)
  for _, c in pairs(recipe.categories or {}) do
    if c == category then return true end
  end
  return recipe.category == category
end

-------------------------------------------------------------------------------
-- Quality tiers
-------------------------------------------------------------------------------

local qualities = data.raw.quality
local tier_setting = get("tiers")
local chain = { "normal", "uncommon", "rare", "epic", "legendary" }

local kept = {
  normal = true,
  uncommon = tier_setting == "all",
  rare = tier_setting ~= "normal-legendary",
  epic = tier_setting == "all",
  legendary = true,
}

-- Rewire `next` so each kept tier points at the next kept tier.
local previous = nil
for _, name in ipairs(chain) do
  local q = qualities[name]
  if q then
    if kept[name] then
      if previous then previous.next = name end
      previous = q
    else
      q.hidden = true
      q.next = nil
    end
  end
end

-- Chance that a successful roll keeps climbing past the next tier.
local skip = get("tier-skip-chance") / 100
for _, name in ipairs(chain) do
  local q = qualities[name]
  if q and kept[name] and q.next then
    q.chain_probability = skip
  end
end

-- Per-tier strength. default_multiplier is the fallback for every bonus without
-- its own field: crafting and lab speed, power output, health, ammo damage,
-- spoil time and module strength. The explicit fields below override it.
local function set_tier(name, prefix)
  local q = qualities[name]
  if not q or not kept[name] then return end
  q.default_multiplier = get(prefix .. "-strength")
  q.module_productivity_multiplier = get(prefix .. "-productivity-module")
  q.inserter_speed_multiplier = get(prefix .. "-inserter-chest")
  q.inventory_size_multiplier = get(prefix .. "-inserter-chest")
  q.accumulator_capacity_multiplier = get(prefix .. "-accumulator")
  q.science_pack_drain_multiplier = get(prefix .. "-science-drain")
end
set_tier("rare", "rare")
set_tier("legendary", "legendary")

-------------------------------------------------------------------------------
-- Quality research
-------------------------------------------------------------------------------

local technologies = data.raw.technology
local early = get("early-unlock")
local first_tech = technologies["quality-module"]

-- Drop unlocks for removed tiers, and move kept tiers to the first quality
-- research when early unlock is on.
for _, tech in pairs(technologies) do
  if tech.effects then
    local effects = {}
    for _, effect in ipairs(tech.effects) do
      local drop = false
      if effect.type == "unlock-quality" then
        if not kept[effect.quality] then
          drop = true
        elseif early and first_tech and tech ~= first_tech then
          drop = true
        end
      end
      if not drop then table.insert(effects, effect) end
    end
    tech.effects = effects
  end
end

if early and first_tech then
  local present = {}
  for _, effect in ipairs(first_tech.effects or {}) do
    if effect.type == "unlock-quality" then present[effect.quality] = true end
  end
  first_tech.effects = first_tech.effects or {}
  for _, name in ipairs(chain) do
    if name ~= "normal" and kept[name] and qualities[name] and not present[name] then
      table.insert(first_tech.effects, { type = "unlock-quality", quality = name })
    end
  end
end

-- Hide quality techs that no longer unlock anything, and point anything that
-- depended on them at the first quality research instead.
local replaced = {}
for _, name in ipairs({ "epic-quality", "legendary-quality" }) do
  local tech = technologies[name]
  if tech and first_tech and #(tech.effects or {}) == 0 then
    tech.hidden = true
    tech.enabled = false
    replaced[name] = "quality-module"
  end
end

local function rewrite_prerequisites(tech)
  if not tech.prerequisites then return end
  local seen, result = {}, {}
  for _, prereq in ipairs(tech.prerequisites) do
    local target = replaced[prereq] or prereq
    if target ~= tech.name and not seen[target] then
      seen[target] = true
      table.insert(result, target)
    end
  end
  tech.prerequisites = result
end

for _, tech in pairs(technologies) do
  if not replaced[tech.name] then rewrite_prerequisites(tech) end
end

-------------------------------------------------------------------------------
-- Quality modules and base quality
-------------------------------------------------------------------------------

local chance_multiplier = get("quality-chance-multiplier")
local no_penalty = get("no-quality-speed-penalty")

for _, module in pairs(data.raw.module) do
  local effect = module.effect
  if effect and module.category == "quality" then
    if effect.quality and effect.quality > 0 then
      effect.quality = effect.quality * chance_multiplier
    end
    if no_penalty and effect.speed and effect.speed < 0 then
      effect.speed = nil
    end
  end
end

local base_quality = get("base-quality") / 100
if base_quality > 0 then
  for _, type_name in ipairs({ "assembling-machine", "furnace" }) do
    for name, machine in pairs(data.raw[type_name] or {}) do
      if name ~= "recycler" then
        machine.effect_receiver = machine.effect_receiver or {}
        machine.effect_receiver.base_effect = machine.effect_receiver.base_effect or {}
        local base = machine.effect_receiver.base_effect
        base.quality = (base.quality or 0) + base_quality
      end
    end
  end
end

-------------------------------------------------------------------------------
-- Recycler
-------------------------------------------------------------------------------

-- Vanilla recycling recipes return 25% of ingredients. Scale every generated
-- recycling recipe to the chosen return rate. Scrap is Fulgora's own resource
-- recipe, not a reverse recipe, so it is left alone.
local recycle_factor = get("recycler-return") / 25
if recycle_factor ~= 1 then
  for name, recipe in pairs(data.raw.recipe) do
    if name ~= "scrap-recycling" and has_category(recipe, "recycling") and recipe.results then
      for _, result in ipairs(recipe.results) do
        if result.type == "item" then
          if result.independent_probability then
            result.independent_probability = math.min(1, result.independent_probability * recycle_factor)
          elseif result.probability then
            result.probability = math.min(1, result.probability * recycle_factor)
          elseif result.amount then
            local total = (result.amount + (result.extra_count_fraction or 0)) * recycle_factor
            result.amount = math.floor(total)
            local fraction = total - result.amount
            result.extra_count_fraction = fraction > 1e-9 and fraction or nil
          end
        end
      end
    end
  end
end

-- Space Age locks the recycler behind Fulgora. Early recycler brings it back to
-- Nauvis right after quality modules and blue circuits.
if get("early-recycler") then
  local recycling = technologies["recycling"]
  if recycling then
    recycling.research_trigger = nil
    recycling.prerequisites = { "quality-module", "processing-unit" }
    recycling.unit = {
      count = 500,
      ingredients = {
        { "automation-science-pack", 1 },
        { "logistic-science-pack", 1 },
        { "chemical-science-pack", 1 },
      },
      time = 30,
    }
  end
  if data.raw.recipe.recycler then
    data.raw.recipe.recycler.surface_conditions = nil
  end
end

-------------------------------------------------------------------------------
-- Biolab
-------------------------------------------------------------------------------

-- Each quality has a science_pack_drain_multiplier (set per tier above), but a
-- lab only uses it when uses_quality_drain_modifier is set. Turn it on for the
-- biolab so higher quality biolabs use fewer science packs.
if get("biolab-quality-drain") and data.raw.lab.biolab then
  data.raw.lab.biolab.uses_quality_drain_modifier = true
end

-------------------------------------------------------------------------------
-- Progression
-------------------------------------------------------------------------------

local research_cost = get("research-cost-multiplier")
if research_cost ~= 1 then
  for _, tech in pairs(technologies) do
    local unit = tech.unit
    if unit then
      if unit.count then
        unit.count = math.max(1, math.floor(unit.count * research_cost + 0.5))
      elseif unit.count_formula then
        unit.count_formula = "(" .. unit.count_formula .. ")*" .. research_cost
      end
    end
  end
end

local lab_speed = get("lab-speed-multiplier")
if lab_speed ~= 1 then
  for _, lab in pairs(data.raw.lab) do
    lab.researching_speed = (lab.researching_speed or 1) * lab_speed
    lab.energy_usage = scale_energy(lab.energy_usage, lab_speed)
  end
end

local crafting_speed = get("crafting-speed-multiplier")
if crafting_speed ~= 1 then
  for _, type_name in ipairs({ "assembling-machine", "furnace" }) do
    for _, machine in pairs(data.raw[type_name] or {}) do
      if machine.crafting_speed then
        machine.crafting_speed = machine.crafting_speed * crafting_speed
        machine.energy_usage = scale_energy(machine.energy_usage, crafting_speed)
      end
    end
  end
end

local mining_speed = get("mining-speed-multiplier")
if mining_speed ~= 1 then
  for _, drill in pairs(data.raw["mining-drill"]) do
    drill.mining_speed = drill.mining_speed * mining_speed
    drill.energy_usage = scale_energy(drill.energy_usage, mining_speed)
  end
end

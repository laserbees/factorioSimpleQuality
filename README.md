# Simple Quality

A Factorio 2.1 + Space Age mod that makes quality quicker to get into and more rewarding, with fewer tiers to manage and cheaper research.

Every change is its own startup setting (Settings > Mod settings > Startup). Each setting's tooltip shows its default and the vanilla value.

## Settings and defaults

| Setting | Default | Vanilla |
| --- | --- | --- |
| Quality tiers | Normal, rare, legendary | All five |
| Unlock legendary with the first quality research | Off (legendary keeps its own research, without the epic step) | Off |
| Recycler available before Fulgora | On (return stays 25%) | Off |
| Quality module chance multiplier | 10 (quality module 3 = 25%, four of them = 100%) | 1 |
| Tier-skip chance | 0% (always exactly one tier up) | 10% |
| Remove quality module speed penalty | On | Off (-5% each) |
| Built-in quality chance for crafting machines | 0% | 0% |
| Rare / legendary strength (crafting and lab speed, power output, health, ammo, speed/efficiency/quality modules) | 2x / 4x | 1.6x / 2.5x |
| Rare / legendary productivity module strength | 2.5x / 5x (prod module 3 +25% / +50%) | 1.6x / 2.5x |
| Rare / legendary inserter speed and chest size | 3x / 5x | 1.6x / 2.5x |
| Rare / legendary accumulator capacity | 5x / 10x | 3x / 6x |
| Biolab quality reduces science use | On | Off |
| Rare / legendary biolab science use | 60% / 25% | 98% / 95% |
| Research cost multiplier | 0.1 | 1 |

Science pack durability, mining drain, the 300% productivity cap, robot battery and recycler return are left as vanilla.

The research cost multiplier stacks with the map's own technology price setting.

## Install

Put the release zip (`simple-quality_<version>.zip`) in your mods folder without unzipping it, or clone this repository into the mods folder as `simple-quality`:

- Windows: `%APPDATA%\Factorio\mods`
- macOS: `~/Library/Application Support/factorio/mods`
- Linux: `~/.factorio/mods`

## Notes

- Best on a new game. Uncommon and epic items already in a save stay but can't be upgraded further.
- Requires Space Age.

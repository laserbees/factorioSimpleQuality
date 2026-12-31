# Simple Quality

A Factorio 2.1 + Space Age mod that makes quality quicker to get into and more rewarding, with fewer tiers to manage, plus optional faster progression for short play sessions.

## What it does (Casual preset, the default)

Quality tiers are cut to normal, rare and legendary. Rare unlocks with the Quality module research; legendary stays at its own research, without the epic step.

| Setting | Vanilla | Casual |
| --- | --- | --- |
| Quality module chance | 1% / 2% / 2.5% | 10% / 20% / 25% (four quality module 3s = 100%) |
| Tier-skip chance | 10% | 0% (always exactly one tier up) |
| Quality module speed penalty | -5% | none |
| Strength: crafting and lab speed, power output, health, ammo, speed/efficiency/quality modules | rare 1.6x, legendary 2.5x | rare 2x, legendary 4x |
| Productivity module 3 | +16% / +25% | +25% / +50% |
| Inserter speed and chest size | 1.6x / 2.5x | 3x / 5x |
| Accumulator capacity | 3x / 6x | 5x / 10x |
| Biolab science use by lab quality | 98% / 95% (biolab not opted in) | 60% / 25% |
| Science pack durability, mining drain, productivity cap, robot battery | vanilla | vanilla |
| Recycler | 25%, Fulgora only | 50%, available on Nauvis |
| Research cost | 1x | 0.1x |
| Lab / crafting / mining / hand crafting speed | 1x | 2x / 1.5x / 1.5x / 2x |

The research cost setting stacks with the map's own technology price setting.

All settings are startup settings. Pick a preset, or choose **Custom** to set each value yourself.

## Install for local testing

Clone or copy this repository into your Factorio mods folder as a folder named `simple-quality`:

- Windows: `%APPDATA%\Factorio\mods\simple-quality`
- macOS: `~/Library/Application Support/factorio/mods/simple-quality`
- Linux: `~/.factorio/mods/simple-quality`

Then enable it in the in-game Mods menu and restart.

## Notes

- Best on a new game. Uncommon and epic items already in a save stay but can't be upgraded further.
- Requires Space Age (quality above normal needs the expansion).

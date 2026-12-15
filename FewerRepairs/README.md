# Fewer Repairs (half)

Breakdowns happen half as often. Every average interval between failures and every minimum gap between failures is doubled.

| Setting | Default | With mod |
|---|---|---|
| `MeanMinutesBetweenIncidents` | 14 min | 28 min |
| `CableDamageMeanMinutes` | 12 min | 24 min |
| `DriveMeanMinutes` | 480 min | 960 min |
| `RackFilterMeanMinutes` | 40 min | 80 min |
| `RackLoopMeanMinutes` | 32 min | 64 min |
| `RackMeanMinutesBetweenOutages` | 36 min | 72 min |
| `MinSecondsBetween*` (6 values) | 60–200 s | x2 |
| `DCTMainframeSettings.BladeMeanMinutes` | 320 min | 640 min |
| `DCTMainframeSettings.MinSecondsBetweenBladeFailures` | 240 s | 480 s |

**Status:** Values verified in game. The effect on failure frequency is inferred from the setting names and only shows over longer play.

**Multiplayer:** Single player and co-op host only.

## Install

Requires [DCT ModKit](https://github.com/ModworksDCT/DCTModKit) v0.1.0 or newer.

1. Download `FewerRepairs-v1.0.0.zip` from this mod's [release](https://github.com/ModworksDCT/DCT-Mods/releases/tag/FewerRepairs-v1.0.0).
2. Extract it into `DataCenter Tycoon\DCTMods\`, so that `DCTMods\FewerRepairs\mod.json` exists.
3. Restart the game.

Remove the folder, or add `-FewerRepairs` to `DCTMods\load_order.txt`, to turn the mod off.
The changed values live in memory only and return to default without the mod. What you build or do with the mod stays in your save.

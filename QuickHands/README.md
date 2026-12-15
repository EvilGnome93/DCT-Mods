# Quick Hands

QoL: every hold-to-repair action takes half the time: valves, levers, crank, coolant drain/fill, restarts, cable cuts, extracting, pouring, wrapping. Selling and the workbench harness are halved too.

| Setting | Default | With mod |
|---|---|---|
| 15 hold/turn times in `DCTBreakdownSettings` | 0.45–7 s | x0.5 |
| `DCTBuildActionSettings.SellHoldSeconds` | 0.4 s | 0.2 s |
| `DCTWorkbenchSettings.HarnessHoldSeconds` | 1.2 s | 0.6 s |

**Status:** Values verified in game.

**Multiplayer:** Single player and co-op host only.

## Install

Requires [DCT ModKit](https://github.com/ModworksDCT/DCTModKit) v0.1.0 or newer.

1. Download `QuickHands-v1.0.0.zip` from this mod's [release](https://github.com/ModworksDCT/DCT-Mods/releases/tag/QuickHands-v1.0.0).
2. Extract it into `DataCenter Tycoon\DCTMods\`, so that `DCTMods\QuickHands\mod.json` exists.
3. Restart the game.

Remove the folder, or add `-QuickHands` to `DCTMods\load_order.txt`, to turn the mod off.
The changed values live in memory only and return to default without the mod. What you build or do with the mod stays in your save.

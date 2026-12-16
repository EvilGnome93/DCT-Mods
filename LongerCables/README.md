# Longer Cables

Raises the maximum cable length from 20 m to 50 m. You can choose 20 to 100 m.

| Setting | Default | With mod |
|---|---|---|
| `DA_DCT_HardwareCatalog.MaxCableLength` | 2000 cm (20 m) | 5000 cm (50 m), 20 to 100 m |

## Setting

In the [ModRack Launcher](https://github.com/ModworksDCT/DCT-Launcher), choose Longer Cables under **My mods** and set
**Maximum cable length** (20 to 100 m, in steps of 5 m). Without the launcher, write it into `DCTMods\LongerCables\config.json`:

```json
{ "max_length": 75 }
```

The new length counts from the next game start.

**Status:** Tested in game with 50 m and 100 m: cables up to the set length can be laid.

**Multiplayer:** Single player and co-op host only.

## Install

Requires [DCT ModKit](https://github.com/ModworksDCT/DCTModKit) v0.1.0 or newer.

1. Download `LongerCables-v1.1.0.zip` from this mod's [release](https://github.com/ModworksDCT/DCT-Mods/releases/tag/LongerCables-v1.1.0).
2. Extract it into `DataCenter Tycoon\DCTMods\`, so that `DCTMods\LongerCables\mod.json` exists.
3. Restart the game.

Remove the folder, or add `-LongerCables` to `DCTMods\load_order.txt`, to turn the mod off.
The changed values live in memory only and return to default without the mod. What you build or do with the mod stays in your save.

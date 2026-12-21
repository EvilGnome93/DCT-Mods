# DCT Mods

Small mods for **DataCenter Tycoon**, built on [DCT ModKit](https://github.com/ModworksDCT/DCTModKit).
Every mod has its own release, so you can pick only the ones you want.

> Unofficial community project. Not affiliated with or endorsed by the developer of DataCenter Tycoon.

| Mod | What it does | Download |
|---|---|---|
| [LongerCables](LongerCables) | Maximum cable length 20 m → **50 m** | [v1.0.0](https://github.com/ModworksDCT/DCT-Mods/releases/tag/LongerCables-v1.0.0) |
| [FewerRepairs](FewerRepairs) | Breakdowns happen **half as often** | [v1.0.0](https://github.com/ModworksDCT/DCT-Mods/releases/tag/FewerRepairs-v1.0.0) |
| [QuickHands](QuickHands) | Hold-to-repair actions, selling and harness take **half the time** | [v1.0.0](https://github.com/ModworksDCT/DCT-Mods/releases/tag/QuickHands-v1.0.0) |
| [LongReach](LongReach) | Interaction reach 4 m → 7 m, cable point reach 9 m → 15 m | [v1.0.0](https://github.com/ModworksDCT/DCT-Mods/releases/tag/LongReach-v1.0.0) |
| [BetterBots](BetterBots) | Bots carry 4 instead of 2 items and fly 50 % faster | [v1.0.0](https://github.com/ModworksDCT/DCT-Mods/releases/tag/BetterBots-v1.0.0) |

**Experimental, changes game code in memory:**

| Mod | What it does | Download |
|---|---|---|
| [SameKindStacking](SameKindStacking) | Stack distributors of the **same kind** (e.g. power strip on power strip), **3 to 6 parts** high | [v0.2.0](https://github.com/ModworksDCT/DCT-Mods/releases/tag/SameKindStacking-v0.2.0) |

SameKindStacking needs DCT ModKit **v0.2.0**, your approval in `DCTMods\code_patches.txt` and a save backup. Read its
[README](SameKindStacking) first.

The values of the five data mods were verified in game with DataCenter Tycoon (UE 5.8), UE4SS v4.0.0 and DCT ModKit v0.1.0.

## Install

1. Install [DCT ModKit](https://github.com/ModworksDCT/DCTModKit#installation) (includes UE4SS setup).
2. Download the zip of each mod you want from its release.
3. Extract it into `DataCenter Tycoon\DCTMods\`, so that `DCTMods\<Mod>\mod.json` exists.
4. Restart the game. `ue4ss\UE4SS.log` lists every loaded mod.

The five data mods are plain JSON (`tweaks/*.json`): no code, and all values return to default when a mod is removed.
What you built with a mod stays in your save, for example long cables or same-kind stacks. Edit the numbers to taste and press **Ctrl+F7** in game to reload them.

## Community mods

Made your own mods? The ModRack Launcher can show them too. See [how to add your repo](CONTRIBUTING.md).

## Releases

Tags follow `<ModId>-v<version>`, e.g. `LongerCables-v1.0.0`. Each release contains one zip with one mod folder.

## License

All rights reserved, see [LICENSE](LICENSE). Playing with the mods is free, uploading them again needs permission. Community
mods have their own licenses. Versions before 21 December 2026 were published under the MIT License, which still applies
to them.

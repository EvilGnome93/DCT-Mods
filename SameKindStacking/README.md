# Same-Kind Stacking (experimental)

Stack distributors of the same kind: for example a power strip on a power strip. The game normally allows
only one of each kind per stack.

**This mod changes game code in memory** (2 bytes, no file is modified) and is off until you approve it.

**Still the same as in the base game**

- At most three parts per stack.
- Sizes must match: 3 on 3, 5 on 5, 8 on 8. Junctions and repeaters stack with each other.
- The space above must be free.

**Status:** Tested in single player with stacked power strips: both feed their racks, and the stack survives saving and restarting.

**Not tested**

- What happens to these stacks when the mod is off or no longer matches after a game update
- Two junctions of the same kind directly on a cable
- Co-op

> **Back up your saves first** (`%LOCALAPPDATA%\AITycoon\Saved\SaveGames`). Stacks you build are part of your save
> and stay there when you remove the mod. Take them apart before you do.

**Multiplayer:** Single player and co-op host only (co-op is untested).

The build hint "Stack on a strip" may not appear for parts of the same kind. Placing them works anyway.

## Install

Requires [DCT ModKit](https://github.com/MajinBarx/DCTModKit) **v0.2.0** or newer.

1. Download `SameKindStacking-v0.1.0.zip` from this mod's [release](https://github.com/MajinBarx/DCT-Mods/releases/tag/SameKindStacking-v0.1.0).
2. Extract it into `DataCenter Tycoon\DCTMods\`, so that `DCTMods\SameKindStacking\mod.json` exists.
3. Create the text file `DCTMods\code_patches.txt` if it does not exist, and add the line `SameKindStacking`.
4. Restart the game and load your save. `ue4ss\UE4SS.log` should show
   `code patch [SameKindStacking] allow same kind in a stack: patched 2 bytes`.

If the log says the pattern was not found, your game version is different and the mod does nothing.
To turn the mod off, remove the line from `code_patches.txt` and restart.

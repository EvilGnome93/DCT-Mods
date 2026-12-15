# Same-Kind Stacking (experimental)

Stack distributors of the same kind: for example a power strip on a power strip. The game normally allows
only one of each kind per stack. Stacks can be **3 to 6 parts** high. The default is 3, like in the base game.

**This mod changes game code in memory** (up to 9 bytes, no file of the game is modified) and is off until you approve it.

## Setting: parts per stack

- **ModRack Launcher:** open the settings of this mod and move the slider "Parts per stack" (3 to 6).
- **By hand:** create `DCTMods\SameKindStacking\config.json` with `{ "max_stack": 5 }`.

Restart the game afterwards. At game start the mod writes the value into its own `patches\stacking.json`.

**Still the same as in the base game**

- Sizes must match: 3 on 3, 5 on 5, 8 on 8. Junctions and repeaters stack with each other.
- The space above must be free.

**Status:** Version 0.1.0 was tested in single player with two stacked power strips: both feed their racks, and the stack
survives saving and restarting. Version 0.2.0 was tested in single player with the setting at 6, on the game version of
13 December 2026 (build 27357314).

**Good to know:** the game was made for three levels. From the 4th level up, cables get the same offset as on the 3rd, so they may overlap.

**Not tested**

- What happens to these stacks when the mod is off or no longer matches after a game update
- Two junctions of the same kind directly on a cable
- Co-op

> **Back up your saves first** (`%LOCALAPPDATA%\AITycoon\Saved\SaveGames`). Stacks you build are part of your save
> and stay there when you remove the mod. Take them apart before you do.
> A lower setting only limits what you build from then on. Existing higher stacks stay.

**Multiplayer:** Single player and co-op host only (co-op is untested).

The build hint "Stack on a strip" may not appear for parts of the same kind. Placing them works anyway.

## Install

Requires [DCT ModKit](https://github.com/ModworksDCT/DCTModKit) **v0.2.0** or newer.

1. Download `SameKindStacking-v0.2.0.zip` from this mod's [release](https://github.com/ModworksDCT/DCT-Mods/releases/tag/SameKindStacking-v0.2.0).
2. Extract it into `DataCenter Tycoon\DCTMods\`, so that `DCTMods\SameKindStacking\mod.json` exists.
3. Create the text file `DCTMods\code_patches.txt` if it does not exist, and add the line `SameKindStacking`.
4. Restart the game and load your save. `ue4ss\UE4SS.log` should show
   `code patch [SameKindStacking] allow same kind in a stack: patched 2 bytes`
   and seven more lines like it.

**Updating from 0.1.0:** the ModRack Launcher asks for your approval again, because the code patches changed.

If the log says the pattern was not found, your game version is different and the mod does nothing.
To turn the mod off, remove the line from `code_patches.txt` and restart.

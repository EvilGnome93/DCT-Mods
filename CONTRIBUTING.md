# Add your mods to the ModRack Launcher

The [ModRack Launcher](https://github.com/ModworksDCT/DCT-Launcher) shows mods from this repo and from the community projects
in [sources.json](sources.json). Your mods stay in your own repo, and you publish new versions yourself.

This needs a launcher version newer than 0.1.1.

## 1. Publish a release for each mod

| What | Example |
|---|---|
| Tag | `CoolMod-v1.0.0` |
| Release title | `Cool Mod 1.0.0` (the launcher shows it as "Cool Mod") |
| First line of the text | One sentence about what the mod does. The launcher shows it. |
| File | `CoolMod-v1.0.0.zip` with the mod in the folder `CoolMod/` |

- `mod.json` needs `id`, `name`, `version`, `author`, `description` and `min_modkit`. Id and version must match the tag.
- The ZIP must not contain programs, game files or compiled Lua.
- DLLs are allowed directly in `CoolMod/dll/` (no subfolders), loaded with `DCT.dll("Name.dll")` from DCT ModKit 0.5.0 on.
  Such a mod needs `"min_modkit": "0.5.0"` or higher. Put the source code of every DLL in your repo, because nobody can
  read a DLL itself, and build the release from it. MajinBarx looks at the source code of every new DLL.
- Scripts (`.ps1`, `.bat`, `.cmd`, `.js`, `.vbs`) are only allowed in two folders, and MajinBarx reads every one of them:
  - `CoolMod/tools/`: helpers to build or pack the mod. The launcher does not install this folder (since launcher 0.10.0).
  - `CoolMod/scripts/`: scripts that your mod starts while the game runs. The launcher installs them. Explain in the pull
    request what each one does, and start them with the path of your own mod folder only.
- Give the mod complete defaults in `DCT.config()`, because `config.json` may be missing.
- A pre-release is shown as experimental, and only if there is no finished version.

### Does it work in co-op? (optional)

Tell players whether your mod works in co-op. Launcher versions up to 1.0.2 don't show it yet.

| State | Line in the release text | In `mod.json` |
|---|---|---|
| Works | `Co-op: working` | `"coop": "working"` |
| Still being tested | `Co-op: testing` | `"coop": "testing"` |
| Not supported | `Co-op: not supported` | `"coop": "not_supported"` |

The line must stand alone, without more text. **Get mods** reads it from the release, **My mods** reads `mod.json`.
You can also add the line to a release that is already out. Choose "working" only if you tested it with another player.

### Texts in more languages (optional)

Your repo and releases can stay in English. To show players a description in their language, add two things.
Launcher versions before 0.6.0 ignore them and show the English text.

- **Get mods:** put a line with the language code anywhere below the first line of the release text:

  ```
  More cables per shelf.

  DE: Mehr Kabel pro Regal.
  ```

- **My mods:** keep `description` in English and add `descriptions` to `mod.json`:

  ```json
  "description": "More cables per shelf.",
  "descriptions": { "de": "Mehr Kabel pro Regal." }
  ```

Settings can have texts in several languages too, see
[Settings for players](https://github.com/ModworksDCT/DCTModKit#settings-for-players).

## 2. Add your repo

Add your entry **below the existing ones** in [sources.json](sources.json) and open a pull request. Don't change or remove
entries of other modders, or their mods disappear from the launcher. Put a comma after the entry above yours:

```json
[
  { "repo": "someone-else/their-repo", "author": "someone-else", "mods": ["TheirMod"] },
  { "repo": "your-name/your-repo", "author": "your-name", "mods": ["CoolMod", "OtherMod"] }
]
```

Every mod id can exist only once. The launcher shows only the ids in this list.

To check the entry first, run `python tools/check_sources.py`. To see it in the launcher, start it with
`ModRack-Launcher.exe --sources <path to your sources.json>`.

## 3. What happens then

An automatic check looks at your releases and makes sure that no existing entry was lost. Then MajinBarx reviews the
mods. After the merge they appear in the launcher as community mods with your name, usually within half an hour.

New versions appear on their own, without another pull request. To add another mod later, add its id to your entry. A project can be removed
from the list at any time, for example if an update harms players. Removing it does not uninstall mods.

Being on the list does not mean that every version was reviewed. The launcher tells players this before they install a
community mod.

# Add your mods to the DCT Launcher

The [DCT Launcher](https://github.com/MajinBarx/DCT-Launcher) shows mods from this repo and from the community projects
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
- "Pack as ZIP" in the launcher creates the file with the right name.
- The ZIP must not contain programs, DLLs, game files or compiled Lua.
- Give the mod complete defaults in `DCT.config()`, because `config.json` may be missing.
- A pre-release is shown as experimental, and only if there is no finished version.

## 2. Add your repo

Add an entry at the end of [sources.json](sources.json) and open a pull request:

```json
[
  { "repo": "your-name/your-repo", "author": "your-name", "mods": ["CoolMod", "OtherMod"] }
]
```

Every mod id can exist only once. The launcher shows only the ids in this list.

To check the entry first, run `python tools/check_sources.py`. To see it in the launcher, start it with
`DCT-Launcher.exe --sources <path to your sources.json>`.

## 3. What happens then

An automatic check looks at your releases, and MajinBarx reviews the mods. After the merge they appear in the launcher
as community mods with your name, usually within half an hour.

New versions appear on their own, without another pull request. A new mod needs a new entry. A project can be removed
from the list at any time, for example if an update harms players. Removing it does not uninstall mods.

Being on the list does not mean that every version was reviewed. The launcher tells players this before they install a
community mod.

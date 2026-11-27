# Install and remove the experimental mod

[**Download Sws2JitCacheStandalone_v1.pak**](https://github.com/U-Bahn-Sim-Berlin/Sws2JitCacheExperiment/releases/download/v0.1.0-experimental.1/Sws2JitCacheStandalone_v1.pak)
and get the checksum from the
[experimental release](https://github.com/U-Bahn-Sim-Berlin/Sws2JitCacheExperiment/releases/tag/v0.1.0-experimental.1).

## Before installing

- Windows x64 only. Tested on game build **df2975**, LuaJIT 2.1.1695266395.
  Other game builds/platforms are **not validated**.
- Read [the risks](SAFETY.md). Back up saves and any existing copy of this mod.
- Exit the game normally first. Do not use this as a hot-reload procedure.
- Download the separately attached **`Sws2JitCacheStandalone_v1.pak`** and its
  `.pak.sha256` file from the project's release. GitHub's automatic source ZIP
  is **not** an installable mod. The pak is enabled and ready to use.

There is no installer, administrator requirement or external observer required
for normal mod use. Do not install a DLL, driver, overlay or SDK to use the pak.

## Files and installation

The installed layout is one file:

```text
Mods/
  Sws2JitCacheStandalone_v1.pak
```

1. Check the pak hash against the attached SHA-256 file, for example:

   ```powershell
   Get-FileHash -Algorithm SHA256 .\Sws2JitCacheStandalone_v1.pak
   ```

   A checksum detects a changed download; it is not an independent security audit.
2. Find the game's user-data **Mods** folder. On a typical Windows installation:
   `Documents\My Games\SubwaySim 2\Mods`. Documents may be redirected; use the
   actual folder the game uses. Create Mods if missing.
3. If the named pak already exists, **stop and back it up outside Mods**.
   If upgrading from the earlier trial layout, also move its known
   `Sws2JitCacheExperiment_v1.pak` and
   `Sws2JitCacheExperiment\jit_cache_experiment.lua` outside Mods first. Preserve
   backups and unknown files; do not run both editions together. Leave unrelated
   mods alone. Remove an old directory only if it is empty.
4. Copy **`Sws2JitCacheStandalone_v1.pak` directly into Mods**. Do not unpack the
   pak, create a subdirectory for it, or add a loose Lua file.
5. Use the game's supported local-mod configuration. Do not silently edit global
   settings or enable every mod. If local mods are disabled, consult the game's
   official instructions before changing that preference.
6. Launch the game normally and load your usual scene. Avoid changing graphics,
   traffic or frame caps merely to make the result look faster.

The player pak contains the **enabled 8192/4000 profile and its manifest**. Copying
this file is the opt-in; no configuration edit is needed. This standalone pak was
tested through the normal loader, with startup acceptance and independent live-
value verification on df2975. It is not DLL injection or a native patch. The
repository's canonical Lua source remains disabled; it is not the player artifact.

## Verify activation

Inspect the game's user-data `log.txt` for this mod's acceptance message containing
`maxmcode=8192 KiB and maxtrace=4000`. A load-success message alone does not prove
that the parameter request succeeded. Missing APIs, a disabled JIT or an
unexpected runtime/platform cause a protected skip/failure message, not a native
fallback. The mod does not enable a disabled JIT.

The startup message establishes API acceptance, **not independent verification
of the live value or an FPS benefit**. The investigation independently checked
the live values with a separate exact-hash-guarded read-only observer. That
diagnostic tool is not distributed or required for installation.

The earlier pak-plus-loose-file trial could produce a missing-`mod.lua` directory
warning. That warning was absent in the standalone-pak startup check. Do not add
a loose directory or second manifest; it is no longer part of the installation.

## Disable, uninstall or roll back

Exit the game normally before changing these files.

- **Disable or uninstall:** move this release's exact
  `Mods\Sws2JitCacheStandalone_v1.pak` outside Mods, then relaunch normally.
  There is no separate override to remove. Do not remove unknown files or
  another mod's content.
- **Roll back an earlier installation:** restore your own backed-up files, not
  guessed values from another machine, then relaunch normally.

Editing/removing files does not undo already accepted parameters in a running
game. Defaults can differ between game builds; removing this experiment does
not reset another mod's settings. No save migration is performed by this mod.

If performance/stability worsens, disable it and compare under your usual
conditions. Report both improvements and regressions, including hitches.

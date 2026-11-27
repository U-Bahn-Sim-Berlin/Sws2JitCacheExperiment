# Reproducing the study and building the mod

## Player installation

Use the enabled **`Sws2JitCacheStandalone_v1.pak`** from the release, not the
source archive. Exit the game, back up any earlier experiment files outside Mods,
copy the pak directly into Mods, and launch normally. No SDK, Python, Lua edit or
profiling tool is required. See [installation and rollback](INSTALL.md).

## Published source

The repository contains original mod source, licensing and human-facing reports.
Diagnostic tooling, tests, raw captures, extracted game content and build outputs
are not included. Their absence does not make the private measurements independently
recalculable; the published protocol is guidance for a new study.

The canonical source under `mod/Sws2JitCacheExperiment` remains disabled by
default. Its initial experiment requests 2048 KiB; the separate enabled player
profile requests **8192 KiB / 4000 traces**. Source and player pak are intentionally
distinct. Do not copy loose development files alongside the standalone player pak.

## Developer build prerequisites

- A lawful Windows x64 game installation; only df2975 was tested.
- Official SubwaySim 2 Modding SDK v1.4.0, reference commit
  `ba32458f2fec90d79e61982198d5593e4dbb03a2`.
- A compatible existing Unreal installation; the reference build used UE 5.7.4
  with SDK/editor module BuildId 47537391. Never edit a BuildId to bypass a mismatch.

Use a disposable SDK workspace and the official content-plugin Lua import and
selected-plugin cook/package workflow. The source plugin supplies the two authored
Lua files and content-plugin metadata; no game or SDK files belong in this repo.
For a deliberate player-profile build, explicitly enable both source switches,
set the code budget to 8192 KiB, retain the 4000 trace limit, and make the acceptance
message and mod manifest describe those exact values. Preserve the canonical
disabled source separately. The standalone release uses the plugin/mount identity
`Sws2JitCacheStandalone`; copy/rename the plugin descriptor accordingly when
preparing that separate release plugin.

Only generated registry metadata and the two authored script asset pairs belong
in the cooked pak. Inspect its inventory and verify archive integrity before
distribution. Do not package game assets, SDK modules, runtime DLLs or extracted
scripts. Different paths/tool versions can produce different cooked bytes; a new
hash needs its own provenance/content review and activation check. Source edits
are not an installation or hot-reload procedure.

The investigation verified an enabled standalone pak through normal loader
startup and an independent exact-hash read-only live-value check. This establishes
activation on the tested build, not a new FPS result or long-session guarantee.
Current release validation details are in [the release notes](RELEASE_NOTES.md).

Official references:

- [Modding SDK](https://github.com/SimuverseInteractive/SubwaySim2-ModdingSDK)
- [Content plugin workflow](https://wiki.subwaysim.com/doku.php?id=manual:subwaysim:getting_started:create_plugin)
- [Build a mod](https://wiki.subwaysim.com/doku.php?id=manual:subwaysim:map_construction:build_mod)

## Repeat the performance study

1. Record the exact game build, runtime identity, hardware and live graphics,
   frame-generation, VSync and frame-cap settings. Disable this experiment after
   a game update until compatibility has been checked.
2. Use a representative, documented route/save/viewpoint and consistent AI state
   where possible. Keep the game foreground and unpaused, and define warmup.
3. Alternate enabled/disabled configurations across normal restarts. Back up the
   exact known mod files; do not combine parameter mods or silently change settings.
4. Capture application presentation intervals with an external official PresentMon
   installation: explicit game PID filter, a unique trace session, no input tracking,
   and no injection overlay. Request elevated capture only through an operator-opened
   terminal; never stop unrelated sessions. Profiling software is supplied separately.
5. Use the metric definitions in [BENCHMARK.md](../BENCHMARK.md). Check capture exit
   status, dropped/invalid intervals and swapchain selection. Keep hitches and report
   lows as well as averages; presentation FPS is not displayed/frame-generated FPS.
6. Keep diagnostic CPU traces separate from FPS comparisons. System-wide ETW can
   expose unrelated activity; obtain informed consent and keep raw files private.
7. Check simulation correctness as well as timing: movement, coupling, signals,
   collision events and timetables must not regress.

The brief independent live-value checks used an external read-only observer with
exact executable/runtime hash validation. Runtime version strings alone do not
validate native offsets. Unknown game builds require offline layout revalidation;
never bypass an identity guard. No observer, internal hook, DLL injection, thread
suspension or process-memory write is required to use the mod.

Do not upload full game logs, ETLs, saves, extracted assets, personal paths or
process listings in public reports. Start with minimal redacted reproduction
details and aggregate timings. No causal speedup should be inferred from cache
counters alone.

# 0.1.0-experimental.1 — experimental prerelease

**Publication status:** [published experimental prerelease](https://github.com/U-Bahn-Sim-Berlin/Sws2JitCacheExperiment/releases/tag/v0.1.0-experimental.1).
Download the attached `.pak` and checksum, not GitHub's source archive.

## Player-facing package

- Windows x64 opt-in profile: **maxmcode=8192 KiB**, **maxtrace=4000**.
- Single enabled **`Sws2JitCacheStandalone_v1.pak`**: copy into Mods and launch.
- Uses the normal mod API; no loose override, manual Lua edit or SDK required.
- One protected request per load, protected logging, no native fallback.
- Reversible installation; no save migration, installer or background service.
- MIT-licensed authored code and documentation.
- Author: **U-Bahn Sim Berlin**.

The standalone manifest is version 0.1.0-experimental.1 and describes the enabled
8 MiB/4000 profile. `Standalone` distinguishes it from the earlier disabled pak
that required a separate loose override. Do not install both editions together.
This is authored mod content, not a game or SDK component.

## Validation

- 54 private offline Python checks for analysis, source guards and packaging;
  diagnostic/testing code is not distributed in this repository.
- 25 isolated Lua host tests, including the exact enabled source requesting
  8192/4000 once, correct logging, disabled-JIT skip and runtime API acceptance.
- PowerShell syntax and installed WPR-profile XML schema validation.
- Authored pak inventory review, UnrealPak test/verification and exact-identity
  release audit with adjacent checksum.
- Author-corrected pak: runtime script uasset/uexp pair byte-identical to the
  activation-tested reference; isolated cooked-manifest execution confirms that
  only the author field changed. All 25 Lua checks also pass against the actual
  cooked runtime script in a separate host.
- Standalone normal-loader startup acceptance and independent live 8192/4000
  precheck: two samples, no read errors, JIT enabled and hook mask zero.

The activation-tested reference pak SHA-256 is
`5ca02c1aea636aa433d8da4ec5e768c021e2b990fe72dc34a09b7fc831faaca4`.
It was checked on the exact df2975 executable/runtime pair identified in
[BENCHMARK.md](../BENCHMARK.md). Raw validation records remain private.

Host tests do not access the game process or substitute for the earlier live
loader/precheck/FPS study. The standalone pak cooks the same tested enabled Lua
source into a self-contained package. Its additional startup/precheck validates
activation, not a new FPS result or long-session stability guarantee.

The recorded activation-tested pak predates the author-metadata correction to
U-Bahn Sim Berlin. The author-corrected download has SHA-256:
`aaf835b78dd467cb69669538a019244ac4a28eed856bad57ec16aba94f7e89c7`.
It passed the offline checks above; that corrected pak was not separately
installed or run through the game loader. No new FPS result is claimed.

## Evidence, not promises

Median of three run-average presentation FPS values:
**61.24** (initial larger cache), **44.63** (override disabled), **53.40** (restored).
AI randomness/session differences remain. Lows are mixed and one return run
contains a 420 ms hitch. Cache observations and a CPU trace identify useful
developer follow-up but do not prove a general FPS fix.

## Known limitations

- Tested build df2975 only. Runtime version checks cannot establish future-build
  compatibility; no other platform was tested.
- No general worker-thread API or safe parallel gameplay patch was established.
- The old loose-directory missing-mod.lua warning was absent in the standalone
  startup check. Other game startup warnings can still occur; this is not a
  promise of an otherwise warning-free log.
- Existing copies/parameter mods must be reviewed rather than overwritten.
- No game/SDK binaries, original game assets, extracted scripts, raw captures or
  proprietary decompilation are distributed. The pak contains only authored mod
  script assets and generated metadata.

See [BENCHMARK.md](../BENCHMARK.md) for every successful run and
[SAFETY.md](SAFETY.md) before using the package.

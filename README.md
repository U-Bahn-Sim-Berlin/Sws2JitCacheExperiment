# SubwaySim 2 JIT Cache Experiment

By **U-Bahn Sim Berlin**. An **experimental Windows mod** and an accompanying
investigation of SubwaySim 2's CPU-side Lua/engine bottleneck. The mod requests
a larger LuaJIT compiled-code budget and trace limit through the game's exposed
`jit.opt.start` API.

**This is not a multithreading patch, a guaranteed FPS fix, or an official mod.**

## For players

The opt-in release profile requests **maxmcode=8192 KiB (8 MiB)** and
**maxtrace=4000**. It makes one protected request per script load. It does not
enable a disabled JIT, inject code, hook native functions, write process memory,
change graphics/AI/collisions/GC, or replace gameplay methods.

- [Install, verify and uninstall](docs/INSTALL.md)
- [Compatibility, risks and known warning](docs/SAFETY.md)
- [Experimental release notes](docs/RELEASE_NOTES.md)

**Install:** exit the game, copy **`Sws2JitCacheStandalone_v1.pak`** from the release
into `Documents\My Games\SubwaySim 2\Mods`, then launch normally. The release pak
is already enabled—no Lua file, source edit, SDK or external observer required.
Back up any earlier copy first; see [upgrade instructions](docs/INSTALL.md).

[**Download the ready-to-use `.pak`**](https://github.com/U-Bahn-Sim-Berlin/Sws2JitCacheExperiment/releases/download/v0.1.0-experimental.1/Sws2JitCacheStandalone_v1.pak)
([release notes and checksum](https://github.com/U-Bahn-Sim-Berlin/Sws2JitCacheExperiment/releases/tag/v0.1.0-experimental.1)).
Do not use GitHub's automatic source archive for installation. Source stays
disabled by default; the player pak is a separate opt-in build. There is no
installer or updater. Only Windows x64 game build **df2975** with the runtime
identified in the report was tested; newer builds are unvalidated.

## What the measurements show

Same-build exploratory session results, **application presentation FPS**, not
displayed or frame-generated FPS:

| Session, in capture order | JIT code budget / trace limit | FPS across three runs | Median run FPS |
| --- | --- | --- | ---: |
| Initial larger-cache trial | 8 MiB / 4000 | 51.13 / 61.24 / 73.31 | 61.24 |
| This override disabled | 512 KiB / 1000 | 42.96 / 44.63 / 47.15 | 44.63 |
| Larger-cache trial restored | 8 MiB / 4000 | 50.02 / 53.40 / 65.97 | 53.40 |

The reversal is consistent with a benefit, **but randomized AI, simulation
progression, warmup and session differences prevent an isolated causal speedup
claim**. Smoothness was mixed: the first return run had a **420 ms hitch** and a
9.89 FPS 1% low. Those samples are retained, not hidden.

Separate read-only samples showed substantially less cache-allocation churn at
8 MiB than 2 MiB/4000 traces. These are sampled decreases, not exact flush counts
or proof of an FPS gain. A CPU trace also found one game thread ~97% scheduled
while the process already used multiple cores. The serial bottleneck remains.

## For developers and reviewers

- [Findings, hypotheses and actionable follow-up](docs/DEVELOPER_REPORT.md)
- [Protocol, full per-run results and limitations](BENCHMARK.md)
- [Study reproduction and mod source](docs/REPRODUCING.md)

Raw captures, full logs, disassembly, extracted game scripts/assets and machine
state are **not published**. Raw-file hashes establish identity, not public access
to the underlying evidence. Static findings are explicitly distinguished from
runtime measurements. This is a single-machine research report, not a general
performance guarantee.

## Mod source

`mod/` contains the original disabled-by-default Lua source and content-plugin
metadata. The enabled player pak is a separate build; downloading or copying
source files is not installation. No SDK, game runtime or diagnostic tooling is
included. See [source/build notes](docs/REPRODUCING.md).

## License and affiliation

Original mod code and documentation: [MIT](LICENSE).
[Third-party boundaries](THIRD_PARTY.md) apply. Not affiliated with or endorsed by
the game's developers, publisher, or engine/tool vendors. Contributions should
prioritize reproducible evidence and simulation correctness over headline FPS.

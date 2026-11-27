# Benchmark protocol and results

## Interpretation first

This is an exploratory **single-machine** study on build df2975. Larger-cache
sessions recorded higher average presentation FPS than an intervening no-override
session. The return comparison strengthens evidence consistent with benefit,
but **does not isolate a causal speedup or establish consistently better lows**.
Do not turn the session medians into a guaranteed percentage improvement.

All 15 successful FPS runs are included in the tables below, including hitches
and the earlier 2 MiB experiments. Failed captures are not FPS results. One earlier paused or
backgrounded cache capture is excluded from gameplay conclusions.

## Build, machine and conditions

- Game executable df2975 SHA-256:
  `151b13901ff4409df06318372b39274b095b8226e3afe405372d9b9b94dbbcb8`.
- LuaJIT 2.1.1695266395, Windows x64; runtime SHA-256:
  `a9386f0a1a9ea933c15ef0af5a180136b26a5f67365aa3492f9ccd0b5e417eee`.
- Machine inventory: Core i5-14600K (14 cores / 20 logical processors),
  GeForce RTX 4070 SUPER, ~64 GiB RAM, Windows 11 Pro build 26200,
  driver version 32.0.16.1714. Inventory was collected when preparing the report,
  not continuously during captures. Sustained clocks/thermals were not measured.
- Saved settings inspected: 3840x2160, VSync off, frame limit 0, resolution scale
  100, numeric DLSS mode 2, passengerCount 0.25, numeric AI line density 2,
  graphics quality fields mostly 3. These are file observations, not proof of all
  live settings during every run. Saved AA settings conflict; the numeric DLSS
  mode was not independently translated. Frame generation, driver caps and exact
  live AA are not established.
- Operator reported/requested same map/area, foreground and unpaused. Exact
  route/save/viewpoint, weather, time, AI state and warmup were not archived as a
  reproducible scenario. No input/focus tracking was enabled.
- Parameter acceptance was checked in startup logging and independently by a
  guarded external read-only observer before each configuration's FPS set. These
  checks were not simultaneous with every presentation interval.

The no-override case means **this experiment's loose parameter override was
disabled**, leaving its disabled-by-default pak in place. It is not evidence
that every other mod, driver setting or background application was absent.

The FPS study used a disabled baseline pak plus an enabled loose Lua profile.
The player release later cooked that same enabled source into a single standalone
pak. A normal-loader startup and exact-hash read-only precheck verified live
8192/4000 activation with the standalone pak alone. No new FPS run was collected
for this packaging check; do not label the historical runs as standalone-pak tests.

## Presentation metrics

Standalone official PresentMon **2.6.0**, process-filtered ETW, unique session per
capture, five-second return-to-game delay, nominal 60-second duration, v1 metrics,
no input tracking. Binary SHA-256:
`b2a706bc6ad475749e3b7e3409263aa1e6906d45bdcf993f6dbc0f660188f1af`.
Release digest matched and Intel Authenticode signature was valid.

- **Average presentation FPS:** `1000 * valid interval count / sum(interval ms)`.
  Not the mean of instantaneous FPS.
- **1% low:** `1000 / mean(slowest ceil(1% of valid interval count) intervals)`.
- Frame-time percentiles use linear interpolation between sorted intervals.
- Dropped presents remain in application timing and are counted separately.
- Select the swapchain with most valid intervals and verify its identity. Every
  reported run contained one DXGI stream; do not combine unrelated swapchains.
- These are application presentation metrics—not necessarily displayed FPS,
  frame-generated output, input latency or GPU utilization.

All successful FPS runs exited zero, had zero dropped presents and zero invalid
intervals. Each set used the same process/start identity and swapchain within
that session; the game was restarted between parameter configurations.

## Results in configuration order

### Earlier 2 MiB experiments

| Configuration / run | Presentation FPS | 1% low FPS | p99 ms | >50 ms | >100 ms |
| --- | ---: | ---: | ---: | ---: | ---: |
| 2 MiB / 1000 — 01 | 81.44 | 43.09 | 19.92 | 0 | 0 |
| 2 MiB / 1000 — 02 | 65.39 | 33.67 | 22.98 | 1 | 0 |
| 2 MiB / 1000 — 03 | 51.72 | 22.49 | 35.79 | 2 | 1 |
| 2 MiB / 4000 — 01 | 63.97 | 29.19 | 29.54 | 0 | 0 |
| 2 MiB / 4000 — 02 | 57.07 | 27.85 | 28.55 | 0 | 0 |
| 2 MiB / 4000 — 03 | 54.73 | 27.05 | 32.51 | 1 | 0 |

The first set's private filenames begin at control-03 because earlier capture
attempts failed. Those failures did not become benchmark observations. These
2 MiB controls were **already modified**, not vanilla defaults. The first set
also spanned a long session gap; do not treat its spread as stable repeat noise.

### Larger cache, override disabled, larger cache restored

| Session / run | Presentation FPS | 1% low FPS | p99 ms | Maximum ms | >50 ms | >100 ms |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 8 MiB / 4000 initial — 01 | 51.13 | 21.84 | 35.13 | 136.98 | 3 | 1 |
| 8 MiB / 4000 initial — 02 | 61.24 | 13.27 | 33.77 | 194.36 | 28 | 11 |
| 8 MiB / 4000 initial — 03 | 73.31 | 34.73 | 27.90 | 31.26 | 0 | 0 |
| No override, 512 KiB / 1000 — 01 | 42.96 | 20.86 | 39.51 | 63.09 | 10 | 0 |
| No override, 512 KiB / 1000 — 02 | 44.63 | 21.65 | 37.00 | 98.63 | 3 | 0 |
| No override, 512 KiB / 1000 — 03 | 47.15 | 26.90 | 30.65 | 49.73 | 0 | 0 |
| 8 MiB / 4000 return — 01 | 50.02 | 9.89 | 39.69 | 419.96 | 14 | 8 |
| 8 MiB / 4000 return — 02 | 53.40 | 37.42 | 25.04 | 35.83 | 0 | 0 |
| 8 MiB / 4000 return — 03 | 65.97 | 31.67 | 29.71 | 36.10 | 0 | 0 |

Median of the three run-average FPS values: **61.24 -> 44.63 -> 53.40**.
Both larger-cache sets exceed the intervening no-override set in every average.
Lows/hitches do not improve uniformly. In particular, the return set's first
run contains a 420 ms interval and eight intervals over 100 ms. Their cause is
unknown; they were not silently excluded as loading/background artifacts.

This is not a randomized, deterministic ABBA study. Traffic, progression, scene,
warmup, temperature or other session differences can explain part of the change.
The combined 8 MiB/4000-vs-default comparison also changes **two** parameters;
it does not identify each parameter's independent FPS effect.

## Cache and CPU diagnostics (separate from FPS captures)

| 60-second read-only sample | 2 MiB / 4000 | 8 MiB / 4000 |
| --- | ---: | ---: |
| Successful samples / read errors | 241 / 0 | 240 / 0 |
| Live trace range | 0..1513 | 743..3994 |
| Allocated code range | 0..2 MiB | 1..4.9375 MiB |
| Samples at code budget | 24 | 0 |
| Adjacent allocation decreases | 110 | 1 |
| Decreases also accompanied by fewer traces | 104 | 1 |

Non-atomic sampled decreases are consistent with churn, **not exact full-flush
counts**. Workloads differ and sampling misses intervening events. No individual
reset trigger was observed directly. JIT remained enabled, hook mask zero and
parameters stable in these captures. Foreground/unpaused conditions were
requested but not independently verified.

A separate approved CPU ETW trace had a 31.670 s span and zero lost buffers/events.
A game thread was scheduled for 30.724 s (~97% of one logical CPU); total process
work averaged ~8.29 logical CPUs on a 20-logical-processor machine. Sampled
subtrees include Lua bindings and native train updates. These diagnostics have
overhead and are not additional comparable FPS runs. See
the [developer report](docs/DEVELOPER_REPORT.md).

## Reproduce and improve the study

Use [the reproduction guide](docs/REPRODUCING.md) with a fresh game PID and output
filenames. Before any native-state reader, verify an exact supported executable
and runtime pair; do not add a new hash just to bypass rejection.

For stronger evidence: archive a lawful save/route description and viewpoint,
record live graphics/frame-generation/driver-cap settings and warmup, alternate
configuration order across more runs, and collect frame-critical CPU/GPU timing.
Keep all hitches unless a predeclared exclusion criterion applies. Do not infer
benefit from cache counters alone.

## Tool discovery and evidence availability

The NVIDIA FrameView-bundled executable initially exited silently. Static
inspection of that exact version's parser found special session-name handling
incompatible with the required unique capture names. No shared NVIDIA sessions
were stopped. Standalone official PresentMon resolved the collection blocker;
do not infer that every FrameView/PresentMon version has the same behavior.

Raw CSV/ETL/logs, full disassembly and proprietary extracted contents remain
private. This repository publishes the protocol, aggregate result tables and
original mod source, not diagnostic tooling or raw rows. Readers can reproduce
a new study, but cannot independently recalculate these particular aggregates
without the retained private captures.

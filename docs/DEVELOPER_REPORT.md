# Developer report: LuaJIT cache pressure and serial simulation work

## Executive summary

On one df2975 Windows x64 installation, default JIT limits coincided with frequent
sampled code/trace collapses. A guarded normal-API mod successfully requests
8192 KiB / 4000 traces. Larger-cache sessions recorded higher average presentation
FPS than an intervening default-limit session, including a return comparison,
but randomized AI and session differences prevent an isolated causal speedup claim.

Separately, a game thread was ~97% scheduled while total game CPU work averaged
~8.29 logical CPUs. Much of the sampled critical-thread activity passes through
Lua/native integration and native train/component updates. This is **not** evidence
that LuaJIT was disabled or that the entire game lacks multithreading.

The mod is a parameter experiment, not a fix for the underlying engine/simulation
work. Its public source remains disabled; enabling the release profile is explicit.

The player artifact is now a single enabled `Sws2JitCacheStandalone_v1.pak`.
A separate normal-startup check verified acceptance and live 8192/4000 values
with that pak alone. This packaging check adds no FPS measurement; the exploratory
comparisons below used the earlier disabled-pak-plus-loose-profile layout with
the same enabled Lua source.

## Evidence classification

| Finding | Evidence | What remains unknown |
| --- | --- | --- |
| Defaults 512 KiB / 1000; trial 8192 KiB / 4000 accepted | Startup acceptance plus independent exact-hash read-only prechecks | Not continuously verified throughout every FPS capture |
| Larger budget coincides with much less sampled cache churn | Separate 60 s state snapshots: 110 adjacent allocation decreases at 2 MiB/4000 vs 1 at 8 MiB/4000 | Not exact flush counts; different workloads; individual causes unobserved |
| Possible FPS benefit with reversal | Three-run session medians 61.24 -> 44.63 -> 53.40 | Confounded by AI/progression/warmup/session variation; lows mixed |
| Near-saturated game thread | WPR context-switch accounting, 30.724 s scheduled / 31.670 s span; zero lost events | Not proof every frame is CPU-bound; scheduling includes profiling/interrupt effects |
| Native Lua call work is material | Dispatcher subtree in 20.66% of hot-thread sample hits; Train.setSegment in 7.71% | Inclusive, overlapping, not exclusive bridge overhead or call counts |
| No safe generic Lua worker route established | Bounded SDK, documented API, shipped coroutine/timer and dispatcher inspection | Hidden/internal capabilities and supported native-extension loading remain unresolved |

Metrics and build identities are in the [benchmark report](../BENCHMARK.md),
with the CPU observations summarized below. Private captures, diagnostic tools
and extracted contents are not presented as a publicly available data set.

## Cache behavior: observations and hypotheses

The original runtime's 512 KiB budget repeatedly filled in early read-only
observations. At 2 MiB/1000 traces, sampled occupancy reached 999 while sampled
allocation stayed below the larger code ceiling. Static allocator/start-path
analysis of the unchanged runtime supports whole-cache flushes on trace-slot
exhaustion. Budget exhaustion/allocation failures can also lead to flushing.
The samples do not establish which cause triggered each observed collapse.

Raising only maxtrace to 4000 shifted sampled pressure to the 2 MiB budget.
At 8 MiB/4000, the later 60 s sample reached 3994 traces and ~4.94 MiB allocation,
without sampling the 8 MiB ceiling. Churn was much lower in that sample, yet
there is no basis to assume all remaining resets are solved or to keep increasing
limits without evidence. Older df2974 cache observations are not df2975 FPS controls.

Useful engine-side follow-up:

1. Expose aggregate counters for **flush reasons**, compilation/abort time, code
   allocations and trace-slot pressure without invasive hooks.
2. Evaluate default budgets across representative maps, traffic, saves and machines.
3. Correlate compilation/GC/flush events with frame-critical CPU and GPU timing.
4. Test warmup and steady-state behavior separately and retain tail-latency regressions.

## Serial work: what was identified

Sampled return addresses plus bounded static registration inspection identify
the normal **Train.setSegment** binding, recursive train/bogie update work and
further component/engine operations beneath the busy thread. Required movement
cannot simply be dropped. Offline bytecode inspection also shows that the normal
virtual-movement caller already skips very small movement; a blanket parked-train
optimization is not justified by this investigation.

LuaJIT appears in ~36.6% of this thread's recorded sampled stacks, but native
descendants contribute to that inclusive figure. Unknown/JIT-looking addresses
were not blindly classified. GC sweep/table traversal is visible, but the data
does not justify disabling or retuning GC.

Useful engine-side questions, **not proven fixes**:

- Are unchanged transforms/bounds/overlaps propagated repeatedly through coupled
  vehicles or component hierarchies? Can genuine duplicates be coalesced while
  preserving ordering, collision events and side effects?
- Can position/bogie/path result arrays avoid avoidable allocations, copies or
  Lua/native boundary crossings? Retained references and mutable return values
  make blanket memoization unsafe without an explicit contract.
- Can immutable route/AI calculations be separated from main-thread world changes
  and submitted as bounded jobs, with versioned inputs and stale-result rejection?
- Which expensive callbacks actually sit on the frame-critical dependency chain,
  versus worker work that the game thread happens to assist?

## Why the public mod does not "unlock all cores"

The supplied SDK is predominantly content/prebuilt material, with no tracked
native game/binding headers or source build rules. No supported generic arbitrary-
Lua job/result API was found in the inspected surface. CoroutineManager uses
create/resume and EventManager invokes listeners directly; that is cooperative
scheduling, not worker execution. Actor.spawnAsync is a specialized API, not
documented general computation submission.

The inspected Lua binding dispatcher also saves/restores a shared active-context
pointer. Moving it onto arbitrary workers without an established synchronization
contract risks races; serializing it would not parallelize its work. Changing
Unreal's generic async-tick flag does not make Lua/UObject access thread-safe.

A supported offload design needs immutable snapshots, worker-owned state, bounded
queues, composition/world revision tags, main-thread result validation/application
and a correctness benchmark. We have not implemented that integration. No native
hooks, DLL injection or FFI-thread fallback is proposed.

## What would make a stronger follow-up study?

Use a documented reproducible route/save/viewpoint and controlled AI seed where
possible; alternate configurations and independently verify focus/settings/warmup.
Record clocks, thermals and GPU/CPU timing alongside frame presentation. Compare
correctness of train movement, coupling, signals, collision events and timetables,
not just FPS. Report regressions and keep long frames unless a predeclared,
independently evidenced exclusion applies.

The published protocol and MIT-licensed mod can guide a new study using separately
supplied profiling tools.
Nothing in this report requires redistributing game assets, private symbols or
full traces. No issue/report has been submitted to an external developer on the
operator's behalf.

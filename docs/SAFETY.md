# Compatibility and safety

## Supported by this investigation

The release is an **experimental opt-in**, not a general performance fix.
Only Windows x64 df2975 with LuaJIT 2.1.1695266395 was tested. The default
configuration observed there was 512 KiB / 1000 traces; the opt-in profile asks
for 8192 KiB / 4000 traces. Memory use and compilation work can increase.

The standalone validation startup identified the `closed_beta` Steam branch.
No other branch/build was separately validated; a public download does not imply
that every current Steam installation matches this tested executable/runtime.

The Lua script checks the runtime version/platform, exposed APIs and enabled
JIT state, then makes one protected `jit.opt.start` request per load. It has no
retries or native fallback and attempts at most one protected log call.

**The mod's version-string check is not a game-build hash check.** A future game
update can keep the same LuaJIT version. Compatibility is therefore unproven even
if the request is accepted. Disable the experiment after an update until it has
been checked. Never bypass the optional observer's separate exact-hash guard.

## What it does not do

- No native hooks, FFI tricks, DLL injection, thread suspension or process writes.
- No LuaJIT-internal profiler/error hooks or exception hooks.
- No JIT enable/disable, explicit cache flush, GC or hot-loop retuning.
- No gameplay method replacements, reduced AI, collision changes or altered
  simulation update rates.
- No thread-priority/affinity, OS power-plan, driver or graphics changes.
- No network access, telemetry, automatic downloads or auto-updater in the mod.

This does **not** prove zero risk. Another mod may alter the same JIT parameters;
load order, hot reload or future runtime behavior can change the outcome. Do not
install multiple versions of this experiment or combine parameter mods blindly.

## Research tools are separate from the mod

The player pak contains only authored mod assets and generated registry metadata,
not a memory observer or profiler executable. This repository does not distribute
diagnostic tooling. The investigation's separate external observer used read/query
rights, exact executable/runtime hashes and bounded non-atomic reads; unknown
identities stopped it. Read-only observation can still add overhead and does not
establish an exact cache-reset cause.

Presentation captures used external process-filtered ETW with unique sessions
and no input tracking or injection. Separate CPU traces were **system-wide** and
explicitly approved. Such ETLs can expose unrelated activity and machine details;
keep them private. Neither diagnostic method is required for normal mod use.

An earlier invasive research hook attempt crashed the game. It was not part of
this mod and instrumentation was suspected, not proven to expose a game defect.
Those techniques were abandoned; they are not installation or fallback steps.

## Performance and correctness claims

The measurements support a possible average-FPS benefit on one machine, not a
guaranteed percentage, universally improved smoothness or repaired multithreading.
A 420 ms hitch remains in the published aggregate results. The source study did
not fully control AI state, exact workload, warmup or all live graphics settings.

Use backups, compare for yourself, and stop if symptoms worsen. MIT's no-warranty
terms apply. Do not submit full game logs, saves, ETLs, extracted assets, personal
paths or process listings publicly when reporting an issue; start with minimal
redacted reproduction details and aggregate timings.

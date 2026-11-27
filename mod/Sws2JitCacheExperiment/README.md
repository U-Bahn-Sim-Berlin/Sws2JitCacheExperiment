# Guarded LuaJIT cache experiment

Original source, disabled by default. Runtime guard: LuaJIT 2.1.1695266395, Windows/x64, already enabled JIT, ordinary exposed jit.opt.start API. One protected request per load, no retries or native fallback, at most one protected log attempt. No hooks, FFI, profiler, GC, hot-loop, or gameplay changes.

Development configurations used during the investigation:

- `disabled`: no setting request.
- `code2mib`: maxmcode=2048; leaves maxtrace unchanged (observed control=1000).
- `trace4k`: maxmcode=2048 and maxtrace=4000; relative to the control, changes only maxtrace.
- `code8mib_trace4k`: separately approved maxmcode=8192 with maxtrace=4000; changes only code budget relative to trace4k. Authored source remains disabled with a 2048 KiB default.

These names describe the historical settings, not bundled tooling commands.
The player download is a separate
enabled `Sws2JitCacheStandalone_v1.pak`; it needs no loose override. See
[installation](../../docs/INSTALL.md), [safety](../../docs/SAFETY.md) and
[source reproduction](../../docs/REPRODUCING.md). Back up and verify known authored
files before replacement; never overwrite unknown work or hot-apply settings.

SDK packaging uses the official content-plugin workflow. This source folder is
not an installable pak. No SDK, game runtime or proprietary content is bundled.

Rollback: exit normally, move the standalone pak outside Mods, restore only your
own known backup if needed, then relaunch. Defaults can vary by build or other
mod. Do not combine the standalone pak with the earlier disabled-pak/loose-file
trial layout. Removing a file while the game runs does not undo accepted settings.

Author: **U-Bahn Sim Berlin**. Original source is MIT-licensed. No game DLL or
diagnostic tooling is bundled. API acceptance is not independent live-value
verification, a future-build compatibility guarantee, or proof of an FPS gain.

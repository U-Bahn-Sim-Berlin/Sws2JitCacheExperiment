# Third-party boundaries

The MIT license covers U-Bahn Sim Berlin's original mod code and documentation.
It does not relicense SubwaySim 2, its SDK, Unreal Engine, LuaJIT, PresentMon,
Windows Performance Toolkit, or their trademarks and dependencies.

- **Game/SDK/engine:** supplied separately by their owners. No game or SDK
  executable, runtime DLL, original game script, extracted game asset, or
  decompiled game code is included in the source or player pak.
- **Mod pak:** the optional release includes only the project's own cooked Lua
  assets and generated registry metadata. It requires the game; it does not
  include the game's runtime, SDK modules, or engine.
- **PresentMon:** obtained separately from the
  [official releases](https://github.com/GameTechDev/PresentMon/releases).
  Used separately during the study; no capture tooling is distributed here.
- **WPR, WPA and xperf:** Microsoft tools used separately for diagnostics. Not
  redistributed. CPU ETL files can contain system-wide information and stay local.
- **LuaJIT:** the game supplies its own runtime. No DLL or runtime internals are
  included. The mod uses the normally exposed API, not native offsets or FFI.

The project is community research, not affiliated with or endorsed by Simuverse
Interactive, Aerosoft, Epic Games, Intel, Microsoft, or NVIDIA. Product and company
names belong to their respective owners.

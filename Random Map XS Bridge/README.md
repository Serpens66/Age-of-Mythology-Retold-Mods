# Random Map XS Bridge

Random Map XS Bridge lets independent Retold mods add trigger code to the same
random map. The generated bridge owns the override of
`game/random_maps/lib2/rm_core.xs`. Module packages add uniquely named files
under `lib2/rm_xs_modules/`. The bridge calls their registration functions
once, after the map's `generate()` and before `postGenerate()`.

The verified stock source is Steam build 23996698 / Retold 19.17020. Maps
that include this core directly or indirectly use the bridge automatically.
Custom maps can call the registry themselves. Scenario and campaign startup
use their own entry points.

## Set up SerpUI Live

Use PowerShell 7.3 or later from the repository root with Retold closed.

```powershell
$game = '<Steam installation of Age of Mythology Retold>'
$snapshot = '../../game_current'
$mods = '<Steam player profile>/mods'
$serpui = Join-Path $mods 'local/SerpUI Live'
$bridge = Join-Path $mods 'local/Random Map XS Bridge'

& './SerpUI/Build-SerpUILive.ps1' -InstallRoot $game -SnapshotPath $snapshot -OutputRoot $serpui
& './Random Map XS Bridge/Build-XSBridge.ps1' -InstallRoot $game -OutputRoot $bridge -ModulePath $serpui
```

In the game, enable **Random Map XS Bridge** and **SerpUI Live**. Use
SerpUI Live as the SerpUI edition for this setup. Keep the bridge above any
mod that replaces the same core file. On a map without the bridge's entry
point, SerpUI Live still displays its generated base values.

When upgrading an older standalone SerpUI Live package, move that package
out of `mods/local/` and place the new package in a clean directory. A
file-by-file copy into the old directory would leave its old core override.

Once mods have been discovered and enabled in Retold, close the game and
generate the registry from that profile:

```powershell
& './Random Map XS Bridge/Build-XSBridge.ps1' -InstallRoot $game -OutputRoot $bridge -StatusPath (Join-Path $mods 'myth-mod-status.json')
```

This selects enabled modules in mod-priority order. Re-run it when a module
is enabled, disabled, reprioritized, or moved. The bridge builder reads the
profile's selection and writes its generated package. For packaging or
testing, `-ModulePath` accepts explicit mod folders in the desired order.

If an enabled legacy mod supplies an alternative `rm_core.xs`, check the
reported path. An explicit `-BaseCorePath` composes the bridge with the
selected source if its `main()` still has the expected stock call sequence.
Put the composed bridge above that source mod in Retold. A legacy mod with a
different entry point can provide a module adapter.

## Ship a module

Add a file at
`game/random_maps/lib2/rm_xs_modules/<module_id>/entry.xs` inside your mod.
Use a unique lower-case ID, such as `myname_weather`. Put this declaration on
the first line. The final field is your registration function.

```xs
// rm-xs-module: 1 myname_weather mynameWeatherRegister

void mynameWeatherRegister()
{
   rmTriggerAddScriptLine("rule mynameWeatherStart");
   rmTriggerAddScriptLine("active");
   rmTriggerAddScriptLine("highFrequency");
   rmTriggerAddScriptLine("{");
   rmTriggerAddScriptLine("   trSetUniqueCounterDisplay(\"myname_weather\", \"Weather module is running.\");");
   rmTriggerAddScriptLine("   xsDisableSelf();");
   rmTriggerAddScriptLine("}");
}
```

Use your namespace for RM functions and for every rule, global, and helper
emitted into the shared trigger script. Keep the registration function
parameterless. Larger modules can generate the adapter from regular
trigger XS, as SerpUI Live's builder does. Use `rmTriggerAddScriptLine()`
when composing with existing inline trigger code.

To try a complete package, copy [Example](Example) as **XS Bridge Example**
under `mods/local/`, include it when building the bridge, and enable it.
On Ghost Lake a HUD counter appears after three game seconds. When supplying
explicit folders, pass both modules together:

```powershell
$example = Join-Path $mods 'local/XS Bridge Example'
& './Random Map XS Bridge/Build-XSBridge.ps1' -InstallRoot $game -OutputRoot $bridge -ModulePath @($serpui, $example)
```

A custom map outside the shared core can include
`lib2/rm_xs_modules/registry.xs` and call `rmXsBridgeRegisterModules()` once
during generation. Declare the bridge as a dependency for that map. Maps
already using the bridge's core get the call through `main()`.

See the [shared entry point notes](../Documentation/XS_and_Scenarios.md#sharing-a-random-map-trigger-entry-point-between-mods)
for verified behavior, scope, and remaining engine checks.

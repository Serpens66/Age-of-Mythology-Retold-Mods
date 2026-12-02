# XSBridge

XSBridge lets independent Retold mods add trigger code to the same
random map. The generated bridge owns the override of
`game/random_maps/lib2/rm_core.xs`. Module packages add uniquely named files
under `lib2/rm_xs_modules/`. The bridge calls their registration functions
once, after the map's `generate()` and before `postGenerate()`.

The verified stock source is Steam build 23996698 / Retold 19.17020. Maps
that include this core directly or indirectly use the bridge automatically.
Custom maps can call the registry themselves. Scenario and campaign startup
use their own entry points.

## Try the example

The [complete example mod](Example) displays **XS Bridge Example is
running.** after three game seconds on Ghost Lake. Its only gameplay file
is [entry.xs](Example/game/random_maps/lib2/rm_xs_modules/bridge_example/entry.xs).

Use PowerShell 7.3 or later from the repository root with Retold closed.
Replace the placeholder paths with your game directory and player profile.
The game's Mod Manager can open the profile's mod folder for you. Use a
new folder for the example.

```powershell
$game = '<Steam installation of Age of Mythology Retold>'
$mods = '<Steam player profile>/mods'
$example = Join-Path $mods 'local/XS Bridge Example'
$bridge = Join-Path $mods 'local/XSBridge'

Copy-Item -LiteralPath './XSBridge/Example' -Destination $example -Recurse
& './XSBridge/Build-XSBridge.ps1' -InstallRoot $game -OutputRoot $bridge -ModulePath $example
```

In the Mod Manager, enable **XSBridge** and **XS Bridge Example**, then
start a Ghost Lake skirmish. If you also use SerpUI Live or other modules,
include them in the same registry. The command above generates a registry
for the example alone. The setup below shows how to rebuild from the
enabled mods in your profile.

## Set up SerpUI Live

Use PowerShell 7.3 or later from the repository root with Retold closed.

```powershell
$game = '<Steam installation of Age of Mythology Retold>'
$snapshot = '../../game_current'
$mods = '<Steam player profile>/mods'
$serpui = Join-Path $mods 'local/SerpUI Live'
$bridge = Join-Path $mods 'local/XSBridge'

& './SerpUI/Build-SerpUILive.ps1' -InstallRoot $game -SnapshotPath $snapshot -OutputRoot $serpui
& './XSBridge/Build-XSBridge.ps1' -InstallRoot $game -OutputRoot $bridge -ModulePath $serpui
```

In the game, enable **XSBridge** and **SerpUI Live**. Use
SerpUI Live as the SerpUI edition for this setup. Keep the bridge above any
mod that replaces the same core file. On a map without the bridge's entry
point, SerpUI Live still displays its generated base values.

When upgrading an older standalone SerpUI Live package, move that package
out of `mods/local/` and place the new package in a clean directory. A
file-by-file copy into the old directory would leave its old core override.
Move any existing package with the bridge's former name out of
`mods/local/` when installing the new XSBridge folder.

Once mods have been discovered and enabled in Retold, close the game and
generate the registry from that profile:

```powershell
& './XSBridge/Build-XSBridge.ps1' -InstallRoot $game -OutputRoot $bridge -StatusPath (Join-Path $mods 'myth-mod-status.json')
```

This selects enabled modules in mod-priority order. Re-run it when a module
is enabled, disabled, reprioritized, or moved. The bridge builder reads the
profile's selection and writes its generated package. For packaging or
testing, `-ModulePath` accepts explicit mod folders in the desired order.

## Publishing and updates

Module authors can target API 1 independently. The bridge code needs no
per-module update. Each player generates a local bridge package for their
own enabled modules. Retold loads that generated registry and does not
discover module declarations in game. If using a published bridge as a
starting point, use the generated local package as the active bridge.
Publication and installation from the mod portal still need a test.

The documented Retold Mod Manager workflow installs and enables each mod
explicitly. No automatic dependency installation or activation was found.
List XSBridge and the registry-building step in the consumer mod's
description so players know how to install the shared loader once for
their profile. [Official Retold mod installation guide](https://support.ageofempires.com/hc/en-us/articles/29922012212244-Scenario-Mods-Download-and-Installation-Instructions-Myth-Retold)

The builder checks the Steam build and stock `rm_core.xs` hash. Supporting
a new Retold build requires checking the hook against its map library
before updating those checks.

## Bundled copies

Two bundles can contain the same bridge code. Retold takes the
`registry.xs` from the highest-priority bundle with that file. If both
copies have the same complete registry, both consumers can run. If each
bundle lists only its own consumer, only the winner's consumer runs.

For independently published mods, ship the adapter in each mod and use
one generated XSBridge package with all enabled consumers. This keeps
module selection independent of which mod happens to appear higher in
the list. [Load-order test results](../Documentation/XS_and_Scenarios.md#duplicate-bridge-copies)

## Legacy core overrides

If an enabled legacy mod supplies an alternative `rm_core.xs`, check the
reported path. An explicit `-BaseCorePath` composes the bridge with the
selected source if its `main()` still has the expected stock call sequence.
Put the composed bridge above that source mod in Retold. A legacy mod with a
different entry point can provide a module adapter.

## Ship a module

Start with the example's directory layout. Add a file at
`game/random_maps/lib2/rm_xs_modules/<module_id>/entry.xs` inside your mod.
Use a unique lower-case ID, such as `myname_weather`. The first line tells
the builder which API version, module ID, and registration function to use.

```xs
// rm-xs-module: 1 myname_weather mynameWeatherRegister
```

Rename the module folder to match the ID and define the named parameterless
`void` function in that file. Retold calls it during map generation. The
function emits trigger lines with `rmTriggerAddScriptLine()`. Those rules
run once the match starts. Use your namespace for the registration function
and for every rule, global, and helper it emits. Larger modules can generate
the adapter from ordinary trigger XS, as the SerpUI Live builder does.

Ship your adapter with your mod and link players to this setup guide in the
mod description. When supplying explicit folders, pass all modules together:

```powershell
$example = Join-Path $mods 'local/XS Bridge Example'
& './XSBridge/Build-XSBridge.ps1' -InstallRoot $game -OutputRoot $bridge -ModulePath @($serpui, $example)
```

A custom map outside the shared core can include
`lib2/rm_xs_modules/registry.xs` and call `rmXsBridgeRegisterModules()` once
during generation. List XSBridge as a requirement in the map description. Maps
already using the bridge's core get the call through `main()`.

See the [shared entry point notes](../Documentation/XS_and_Scenarios.md#sharing-a-random-map-trigger-entry-point-between-mods)
for verified behavior, scope, and remaining engine checks.

# XSBridge

XSBridge lets your mod run its own XS script when a Retold random map
starts. Your mod ships with two XSBridge files. Players enable your mod
in the Mod Manager and start a new match.

## Find the two XSBridge files

Open [SharedFiles/game/random_maps/lib2](SharedFiles/game/random_maps/lib2)
next to this README. It contains `rm_core.xs` and `xsbridge_auto.xs` for
Retold 19.17020.

`SharedFiles` is generated locally and is absent from a fresh checkout.
If you don't have the folder, use a copy of the two files from the
maintainer or [create the folder from your Steam installation](#create-the-sharedfiles-folder).

## Add XSBridge to your mod

**1. Copy both files into your mod.** In your mod's folder, create
`game/random_maps/lib2/` if needed. Put both files there as they are.

```text
game/random_maps/lib2/rm_core.xs
game/random_maps/lib2/xsbridge_auto.xs
```

**2. Register your module.** Pick a unique ID such as `yourname_weather`.
Use a lowercase ASCII letter first, followed by lowercase letters, digits
or underscores. In `game/data/gameplay/techtree_mods.xml`, add the marker
below. If the file already exists, put only the `tech` element inside its
existing `techtreemods` root.

```xml
<techtreemods>
  <tech name="XSBridgeModuleV1_yourname_weather">
    <status>UNOBTAINABLE</status>
    <effects/>
  </tech>
</techtreemods>
```

**3. Add your trigger.** Save the script as
`game/data/trigger/xsbridge_v1/yourname_weather.xs`. Use the same ID as in
the tech name and prefix your rule, function and global names to avoid
collisions with other mods.

```xs
rule yournameWeatherStart
active
highFrequency
{
   trSetUniqueCounterDisplay("yourname_weather", "Weather module loaded.");
   xsDisableSelf();
}
```

Enable your mod and start Ghost Lake to see the message. To try the
[example mod](PlugAndPlay/Example), copy its folder into your local mods
and add the same two files as in step 1.

## Compatibility

Retold selects one copy of each shared file by mod priority. Identical
copies behave the same. The hook reads the merged tech records at map
generation and includes the active consumers' scripts in module ID order.
Enabling or disabling a consumer takes effect the next time a compatible
map is generated.

The hook runs on random maps that use the shared core. A custom random map
with its own entry point can include `lib2/xsbridge_auto.xs` and call
`xsBridgeAutoRegisterV1()` after generation and before finalizing its
triggers. Coordinate with mods that replace the core with different code.
The marker changes the gameplay checksum. Multiplayer and Mod Manager
publication remain unverified. For scenario, campaign and Arena behavior,
see the [map and mode test results](../Documentation/XS_and_Scenarios.md#map-coverage-and-mode-selection).

If you used the old registry workflow, disable the standalone XSBridge
package and use a fresh self-contained build of each consumer.

## Create the SharedFiles folder

Use PowerShell 7.3 or later from the repository root. Replace the
placeholder with your Steam game folder, the one containing
`AoMRT_s.exe`. The command creates the `SharedFiles` folder next to
this README. Run it once for Steam build 23996698 / Retold 19.17020.

```powershell
./XSBridge/New-XSBridgeCore.ps1 -InstallRoot '<path to your Retold installation>' -OutputRoot './XSBridge/SharedFiles'
```

The generator verifies the stock core hash. Share the generated files
with other mod authors so they can start directly at step 1. If a game
update changes the stock core, the maintainer can prepare an updated
copy of the two files.

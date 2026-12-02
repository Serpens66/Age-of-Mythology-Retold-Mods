# XSBridge

XSBridge is a copy-in kit for mods that add trigger XS to Retold random maps.
Each consumer mod carries the same two shared files. Players enable the
consumer mods in Retold's Mod Manager and start a new match.

## Add XSBridge to your mod

**1. Copy the shared kit.** Merge its `game/` folder into your mod unchanged.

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

Enable your mod and start Ghost Lake to see the message. The
[complete example source](PlugAndPlay/Example) can also be combined
with the shared kit as a test package.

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

## Prepare the shared kit

This step is for the kit maintainer. Prepare it once for the verified
Steam build 23996698 / Retold 19.17020. The repository tracks the loader
and generator. Generate the kit from a local Steam installation.

```powershell
./XSBridge/New-XSBridgeCore.ps1 -InstallRoot '<Retold installation>' -OutputRoot '<new kit folder>'
```

Share the output `game/` folder with mod authors. Authors who receive the
kit copy the same two files, and players install the finished consumer
mod. The generator verifies the stock core hash. If a game update changes
the core, prepare a refreshed kit and keep the module registration format.
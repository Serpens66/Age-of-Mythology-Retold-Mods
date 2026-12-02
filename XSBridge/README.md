# XSBridge

XSBridge is a Retold mod that loads scripts from other mods on supported
random maps. One XSBridge installation can serve multiple consumer mods.
The current package targets Retold 19.17020 (Steam build 23996698).

## Install and play

Install and enable **XSBridge** and the consumer mods you want to use,
then start a new random-map match. For local installation, extract the
package into the `local` folder opened by Retold's Mod Manager. The
resulting `XSBridge` folder must contain `info.txt` and `game/`.

Use a fresh build of each consumer when migrating from a version that
bundled XSBridge. In the new setup only XSBridge ships `rm_core.xs`.
XSBridge and its consumers can be in either order. If another mod
replaces `rm_core.xs`, Retold uses the higher-priority copy.

## Add XSBridge to your mod

1. Pick a unique module ID such as `yourname_weather`. Start it with a
   lowercase ASCII letter and use only lowercase letters, digits and underscores.
2. Add the technology below to `game/data/gameplay/techtree_mods.xml`.
   If that file exists, add just the `tech` element to its existing root.
3. Save your script as `game/data/trigger/xsbridge_v1/yourname_weather.xs`.
   Tell players to enable XSBridge alongside your mod.

```xml
<techtreemods>
  <tech name="XSBridgeModuleV1_yourname_weather">
    <status>UNOBTAINABLE</status>
    <flag>HideFromDialogs</flag>
    <flag>HideAllNotifications</flag>
    <effects/>
  </tech>
</techtreemods>
```

```xs
rule yournameWeatherStart
active
highFrequency
{
   trSetUniqueCounterDisplay("yourname_weather", "Weather module loaded.");
   xsDisableSelf();
}
```

The [example mod](PlugAndPlay/Example) includes a warning for when the
script does not load. To use it, copy the example's three `Warn`
technologies and its `stringmods.txt` entry, then update the IDs and
message for your mod. XSBridge sets the registered tech to `ACTIVE`
after the match's triggers compile. The warning checks that tech after
a short delay. It checks script loading for this match, so a map with
no XSBridge hook can also trigger it.

Try the example with XSBridge on Ghost Lake. The example displays a HUD
counter after three seconds. Keep each module's XS rules and symbols
unique. Module registration changes the gameplay checksum. Multiplayer
and the installation path through the mod portal remain unverified.

## Build the XSBridge package

Run this once as the XSBridge maintainer, using PowerShell 7.3 or later
from the repository root. Replace the first path with the Steam game
folder that contains `AoMRT_s.exe`.

```powershell
$retold = 'C:\path\to\Age of Mythology Retold'
./XSBridge/Build-XSBridge.ps1 -InstallRoot $retold -OutputRoot ./XSBridge/Package/XSBridge
```

Zip the resulting `XSBridge` folder to distribute it. When a game update
changes the stock core, update this package. Consumers keep the same
registration format. See the [map and mode test results](../Documentation/XS_and_Scenarios.md#map-coverage-and-mode-selection).

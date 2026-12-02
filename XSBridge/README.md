# XSBridge

XSBridge loads scripts from other mods on supported Retold random maps (those which use `rm_core.xs`).
This package targets **Retold 19.17020 (Steam build 23996698)**.

## Install and play

Install and enable **XSBridge** and your consumer mods, then start a new
random-map match. To install the ZIP locally, open your local mods folder
from Retold's Mod Manager and extract the `XSBridge` folder there.
It should contain `info.txt` and `game/`.

XSBridge and its consumers can be in either order. If another mod replaces
`rm_core.xs`, Retold uses the higher-priority copy. Use fresh consumer
packages if your previous versions bundled this file.

## Add XSBridge to your mod

1. Add this entry inside `game/data/gameplay/techtree_mods.xml`'s
   `techtreemods` root. Replace `author_mymod` with your own unique ID.
   Use lowercase letters, digits and underscores, starting with a letter.
2. Put your script at `game/data/trigger/xsbridge_v1/author_mymod.xs`.
3. List XSBridge as a required mod. Leave its map files in the XSBridge package.

```xml
<tech name="XSBridgeModuleV1_author_mymod">
  <status>UNOBTAINABLE</status>
  <flag>HideFromDialogs</flag>
  <flag>HideAllNotifications</flag>
  <effects/>
</tech>
```

The [example mod](Example) shows the file layout and an optional XML
warning for when the script fails to load. Enable it with XSBridge and
start Ghost Lake to see its test message.

## Build the package

Maintainers can build the mod from the repository root with PowerShell 7.3
or later. Use the Steam folder containing `AoMRT_s.exe`.

```powershell
./XSBridge/Build-XSBridge.ps1 -InstallRoot '<Retold folder>' -OutputRoot ./XSBridge/Package/XSBridge
```

Zip the resulting `XSBridge` folder. If a Retold update changes the stock
map core, rebuild XSBridge. The consumer registration format stays the same.
See the [map coverage and test results](../Documentation/XS_and_Scenarios.md#map-coverage-and-mode-selection).

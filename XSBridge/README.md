# XSBridge

XSBridge loads xs-scripts from other mods on supported Retold random maps (those which use `rm_core.xs`).  
This way multiple mods can load their xs-script at once, without each of them needing to overwrite `rm_core.xs`.  

## Version and updates
**Retold 19.17020 (Steam build 23996698)**.  
XSBridge contains the vanilla code from `rm_core.xs` and therefore this file needs to update if the game had an update and changed this file.  

## Install

Install and enable **XSBridge**, either by download from Releases or in the ingame Mod Browser. (release: C:\Users\Serpens66\Games\Age of Mythology Retold\76561198102311542\mods\local)

## Add XSBridge to your mod

1. Add this entry inside your mods `game/data/gameplay/techtree_mods.xml`'s
   `techtreemods` root. Replace `author_mymod` with your own unique ID.
   Use lowercase letters, digits and underscores, starting with a letter.
2. Put your script at `game/data/trigger/xsbridge_v1/author_mymod.xs`.
3. List XSBridge as a required mod in your mod description.

```xml
<tech name="XSBridgeModuleV1_author_mymod">
  <status>UNOBTAINABLE</status>
  <flag>HideFromDialogs</flag>
  <flag>HideAllNotifications</flag>
  <effects/>
</tech>
```

The [example mod](Example) shows the file layout and an **optional XML ingame
warning** for when users did not install XSBridge.

## Build the package

Maintainers can build the mod from the repository root with PowerShell 7.3
or later. Use the Steam folder containing `AoMRT_s.exe`.

```powershell
./XSBridge/Build-XSBridge.ps1 -InstallRoot '<Retold folder>' -OutputRoot ./XSBridge/Package/XSBridge
```

Zip the resulting `XSBridge` folder. If a Retold update changes the stock
map core, rebuild XSBridge. The consumer registration format stays the same.
See the [map coverage and test results](../Documentation/XS_and_Scenarios.md#map-coverage-and-mode-selection).

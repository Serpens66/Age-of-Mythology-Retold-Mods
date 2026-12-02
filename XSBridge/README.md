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

## Update XSBridge after a game patch

If Retold changes `game/random_maps/lib2/rm_core.xs`, open the game folder
using **Steam → Manage → Browse local files**. Copy that file from the
game into the [XSBridge mod's `game/random_maps/lib2/`](game/random_maps/lib2)
folder. Edit the mod copy in a text editor.

1. Insert this line immediately above `mutable void main()`.

   ```xs
   include "lib2/xsbridge_auto.xs";
   ```

2. Inside `main()`, insert this line immediately after `generate();`
   and before `postGenerate();`.

   ```xs
   xsBridgeAutoRegisterV1();
   ```

Keep `xsbridge_auto.xs` next to the patched file. It is XSBridge code and
only needs changes if a patch breaks the XS interfaces it uses. Test
XSBridge and the [example mod](Example) on Ghost Lake. The release ZIP
contains the XSBridge folder with `info.txt` and `game/`.

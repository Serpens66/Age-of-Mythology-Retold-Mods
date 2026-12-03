# XSBridge

XSBridge loads xs-scripts from other mods on supported Retold random maps (those which use `rm_core.xs`).  
This way multiple mods can load their xs-script at once, without each of them needing to overwrite `rm_core.xs`.  

## Version and updates
**Compatible with Retold 19.18883 (Steam build 26901076).**
XSBridge 2.0.0 still matches the game's `rm_core.xs` apart from its two
hook lines. Update the bundled copy if a later patch changes the game's file.

## Install

Download `XSBridge-2.0.0.zip` from the [GitHub release](https://github.com/Serpens66/Age-of-Mythology-Retold-Mods/releases/tag/xsbridge-v2.0.0) or subscribe in the in-game Mod Browser if it offers the same version.
Extract the `XSBridge` folder into your local mod folder (eg. `C:\Users\USER\Games\Age of Mythology Retold\76561198102311542\mods\local`) and enable it ingame.  
If another active mod also replaces `rm_core.xs`, the higher-priority copy wins.

When upgrading from 1.0.0, update your consumer mods and any custom maps
that call XSBridge directly to use the names below.

## Add XSBridge to your mod

1. Add this entry inside your mods `game/data/gameplay/techtree_mods.xml`'s
   `techtreemods` root. Replace `author_mymod` with your own unique ID.
   Use lowercase letters, digits and underscores, starting with a letter.
2. Put your script at `game/data/trigger/xsbridge/author_mymod.xs`.
3. List XSBridge as a required mod in your mod description.

```xml
<tech name="XSBridgeModule_author_mymod">
  <status>UNOBTAINABLE</status>
  <flag>HideFromDialogs</flag>
  <flag>HideAllNotifications</flag>
  <effects/>
</tech>
```

For a minimal test, create `game/data/trigger/xsbridge/author_mymod.xs`
inside your mod folder and paste this rule. The filename matches the
`author_mymod` part of the registration above.

```xs
rule authorMyModStart
active
highFrequency
{
    trSetUniqueCounterDisplay("author_mymod_loaded", "My mod was loaded.");
    xsDisableSelf();
}
```

Start a new match on a supported random map. The rule shows a HUD message
once. Replace it with your own XS code after testing.

The [example mod](Example) shows the file layout and an **optional XML ingame
warning** for when the module does not load. This includes a disabled
bridge or a map that bypasses it. Every registered ID must have its
matching script file. A missing file can prevent the triggers from compiling.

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
   xsBridgeAutoRegister();
   ```

`xsbridge_auto.xs` is XSBridge code and only needs changes if a patch breaks the XS interfaces it uses.  

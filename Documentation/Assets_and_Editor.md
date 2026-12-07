# Assets, UI, audio and editor tools

The [BAR inventory](BAR_Inventory.md) separates gameplay data from models,
textures, layouts, caches and sound definitions. Use CryBarEditor to locate
and selectively export dependencies. Version-specific tool capabilities are
described by the upstream project. This baseline used CryBar CLI 1.3.20 and
Resource Manager 0.7.0. The locally installed CryBarEditor folder is 1.0.7.
[CryBarEditor project and downloads](https://github.com/CryShana/CryBarEditor)

## Models, animations and visual effects

1. Read the shipped **ModelSystemModding**, **TMModel**, **Composite_Model**,
   **AnimXML**, **SimDatabase** and **Popcorn_VFX** manuals for the relevant
   part of the pipeline. Use `ArtImportFilesForModders.bar` for import
   descriptors and `ArtExamplesForModders.bar` for examples with FBX inputs.
2. Stage the FBX and matching `.fbximport` descriptors in a local mod. Add
   `.destructionimport` metadata when required. The official editor's
   **Objects > Model Convert Tool** writes `.tmm` and `.tmm.data` for models
   and `.tma` for animations. Use **Model Viewer** and **Model Visuals Debug**
   to inspect the output, skeleton, collision and animation references.
3. Wire the model through the relevant model manifest and AnimXML, and point
   the ProtoUnit to the AnimXML. Use the SimDatabase manual for `visual` and
   `animxml` records whose data can affect the simulation. Add only the
   required records through `simdata_mods.xml`. The public model update
   also documents `modelManifest_mods.xml` for model registration. Restart after enabling or
   disabling a model mod and inspect `mythlog.txt` for missing model,
   animation or bone references.

[Official PC model modding](https://www.ageofempires.com/news/age-of-mythology-retold-update-18-49472/) ·
[Model Viewer and Visual Debug](https://www.ageofempires.com/news/age-of-mythology-retold-update-18-56738/) ·
[AnimXML diagnostics](https://www.ageofempires.com/?p=136228)

For a material change, distinguish base color, normals and masks. The current
`ArtAtlanteanTextures.bar` listing shows DDT variants by asset and age.
CryBarEditor's DDT replacement workflow can retain source texture settings.
Check the exact material and variant the model uses.
[CryBar asset examples](https://github.com/CryShana/CryBarEditor/blob/main/Documentation/Modding.md#example-5-texture-changes)

When replacing a stock visual, check its attachment and camera metadata on
19.18883. The shipped Troll variants emit projectiles from the throwing
hand. Taowu, Fenris Wolf Brood and Raiju use run thresholds of 7, 7 and
6.05 respectively for their boosted movement. Check Perspective Camera
and overhead VFX on the units listed in the graphics notes, and test
destruction attachments on uneven terrain. Photo Mode permits a minimum
camera height of -4.
[Official 19.18883 notes](https://www.ageofempires.com/news/age-of-mythology-retold-update-19-18883/)

## UI, localization and hotkeys

- See [UI layout overrides](#ui-layout-overrides) for a pregame screen and
  in-game HUD example from Mythic UI.
- Follow the actual resource reference for layout or icon changes.
  [No Formation](<../No Formation/game/data/gameplay/proto_unit_command_mods.xml>)
  demonstrates custom command icon paths and supplies the images in its own
  `game/ui_myth/mod_icons/` tree.
- The CryBar guide's older Hoplite icon example points to a PNG in
  `UIResources.bar`. On 19.17020, the listed member is
  `resources/greek/player_color/units/hoplite_icon.dds` in both
  `UITextureCache.bar` and `UITextureCache4K.bar`. The shipped ProtoUnit still
  references `resources\greek\player_color\units\hoplite_icon.png`. Distinguish
  this logical path from the DDS cache entry and its internal `intermediate/`
  root. Verify the actual mod override in the relevant texture modes. The
  19.14612 notes confirm god portrait overrides after the DDS transition.
  [Official DDS override fix](https://www.ageofempires.com/?p=136064)
- UI text resolves through string IDs. Use the language directory and
  `stringmods.txt` for small localization changes. The 19.16313 notes
  describe English history entries under `game/data/strings/English/history/`,
  linked by learning material and table-of-contents data. For personal hotkeys,
  use the shipped Hotkey guide and profile `user.con`. Distinguish these
  bindings from modded default keymaps, command definitions and visible grid
  actions. Test the relevant input and UI mode.
  [Official history support](https://www.ageofempires.com/?p=136228) ·
  [Grid hotkey fix](https://www.ageofempires.com/?p=136331)

### Command hotkeys and affected layouts

The Command Hotkeys list includes **Deliver Resources to Closest Dropsite**
and **Deliver Resources to Closest Dropsite (No Return)**. Both start
unbound. They send selected carriers of Food, Wood or Gold to the nearest
valid dropsite. The first queues a return if the unit was gathering or
hunting an eligible resource. The second leaves the unit at the dropsite.
The release notes document the UI function
`void uiGathererReturnResourcesToClosestDropsiteInSelected(bool queueContinueActiveResource)`.
Use `true` for the return order and `false` for drop-off only.
The installed `gameplay/hotkeys/default_keymap.xml` has the
`Gatherer Dropoff` and `Gatherer Dropoff Then Stop` entries in the
`game` context and Villager category. The UI function is absent from the
bundled retail Doxygen. The keymap establishes its command context.

When overriding stock layouts, preserve the UI setting **Reset Building
Rotation on UI Mouseover**, which defaults to off, and the match setup
option for defeated AI to become neutral. The controller HUD collapses
inactive idle banners and shows idle fishing ships. A tap of D-Pad Up
includes those ships in the idle worker cycle before falling back to
active villagers, while holding it selects idle villagers on land.
Controller radial menus use advanced technology tooltip overrides when
defined. The Gauntlet roster exposes locked Legends through lock and
unlock state, and major-god collection badges include portrait checklists.

For in-game HUD changes, preserve Underworld Invasion's estimated Eidolon
count during placement and the group-delete confirmation rules for
commandable or force-deletable units. Keep the updated stock ability,
tech-tree and Compendium bindings when extracting a layout. Check hover
and controller tooltips separately.
[Official 19.18883 notes](https://www.ageofempires.com/news/age-of-mythology-retold-update-19-18883/)

### Non-ASCII text in XAML

Use numeric XML character references for localized text written directly in
Retold XAML. For German, write `&#xE4;`, `&#xF6;`, `&#xFC;`, `&#xC4;`,
`&#xD6;`, `&#xDC;`, and `&#xDF;` for ä, ö, ü, Ä, Ö, Ü, and ß. Keep CRLF
line endings. For existing game text, keep its `core:LocString` binding.
These references are for XML and XAML. For `stringmods.txt`, follow the
encoding of the corresponding shipped string table.

On Steam 26901076 / Retold 19.18883 the local tooltip test rendered a literal
UTF-8 `ä` as `Ã¤` in a XAML `Text` attribute. The replacement
`Gottheitenf&#xE4;higkeiten` decodes to the intended word in the XML parser.
The F11 tooltip fixture rendered the corrected word on the same build.

### UI layout overrides

The installed archive is `game/ui/UI.bar`. Its logical root is
`game/ui_myth/`. Export the target XAML from the installed build and mirror
its logical path inside the [local mod](Mod_Workflow.md#package-and-activate).
For example, the archive member `Content/Pregame/Mods_BrowseMods.xaml`
belongs at `<ModName>/game/ui_myth/Content/Pregame/Mods_BrowseMods.xaml`.
Start with the complete current file and edit the affected controls in place.
Keep the existing `x:Class`, names referenced elsewhere, resource keys and
bindings that the other controls use.

**Example, statically compared with Steam 23996698 / Retold 19.17020.**
The local [Mythic UI package](Sources.md#workspace-sources) ships four
whole-file XAML overrides under `game/ui_myth/content/`. Its filenames are
lowercase. Use the installed archive's spelling for a new override.

| Shipped member in `UI.bar` | What the Mythic UI override illustrates |
| --- | --- |
| `Content/Pregame/Mods_BrowseMods.xaml` | Adds only height and font size to the `ModTagDropdown` and the search `PreviewTextBox` in the comparison. The tag and search bindings, `CurrentPageItems` and `DisplayLoadingGraphics` match the installed file. |
| `Content/InGame/HUD_MouseResources.xaml` | Reorganizes the mouse HUD through resource dictionaries, grid placement, styles and templates. It defines a `CommandPanelAlternate` style and references it from the same dictionary. |
| `Content/InGame/HUD_AlternativeMouseResources.xaml` | Rearranges the alternative mouse HUD's resource counters. An image style uses a `DataTrigger` on `UnitPanel.PlayerCivName` to select `/resources/in_game/res_favor_zeus.png`, which the package supplies under `game/ui_myth/resources/in_game/`. |
| `Content/InGame/GameSummaryPopup.xaml` | Reworks the rules grid with label and value text blocks. For example, it binds a value to `SelectedVictoryConditionString`, which is also present in the installed UI. |

Trace image URIs separately from the layouts. Mythic UI ships
`resources/in_game/res_panel/res_food.png` under both `game/ui_myth/`
(136 × 56) and `game/ui_myth_4k/` (272 × 112). The installed
`ResourceFoodFrame` still uses a PNG URI, while both installed texture caches
contain `resources/in_game/res_panel/res_food.dds`. This comparison
establishes the paths and files. Which texture takes precedence on this build
needs a game test in both texture modes.

For the Mod Manager, the installed target is
`Content/Pregame/Mods_ModManager.xaml`. It binds the list to `DisplayedItems`
and the selected item to `HighlightedMod`. Mythic UI supplies the neighboring
Browser screen only. The Manager's refresh behavior and whether an override
loads on first opening remain open.

On Steam 23996698 / Retold 19.17020 the Manager enables
`core:AthensInput.HandleFocusWithinList` on `ModList`. SerpUI's experimental
override binds that setting to the inverse of `AthensInput.Current.IsInMouseMode`
using the same source and converter already used on this page. The change
addresses a possible focus-driven scroll reset. The list still receives
`DisplayedItems` from the game, so the effect of replacing or clearing that
collection remains open. This override was checked statically.

The first attempt at the jump after toggling an installed mod moved the viewport
from the Manager's `AlternatingList` control template to an outer
`ScrollViewer` using the shipped `AthensDynamicScrollViewer` style. The
Manager retains its `DisplayedItems`, `HighlightedMod` and two-way
`IsEnabled` bindings. The scrollbar and scroll prompts now belong to the
outer viewer. This keeps the viewport independent of the list template,
but a temporary reduction in content height can still clamp the offset.
Statically checked against `UI.bar/Content/Pregame/Mods_ModManager.xaml`
and the shipped styles on Steam 23996698 / Retold 19.17020.

On 2026-12-03 an isolated test on the same build reproduced the reset.
The startup log listed only SerpUI as active. In Mod Manager's Installed
view, the temporary test mod was selected at the bottom of the list.
Pressing the shipped `X` shortcut to enable it moved the viewport to the
top. After returning to the bottom, pressing `X` to disable it did the
same. In both cases the detail pane retained the test mod and the action
prompt flipped between Enable Mod and Disable Mod. Retold's own
screenshots captured the before and after states on a separate desktop.
The user also reported the reset in their test. The outer viewport
change did not resolve the issue. The exact reset mechanism is open.

Follow-up probes on the same build used temporary layout packages with
distinct menu titles to confirm that their XAML loaded. A fixed
`MinHeight` retained a scrollable extent, but disabling the mod from the
bottom still returned to the top. The shipped
`controls:AthensScrollViewer` with `AutoCorrectScrollOffset="True"` also
reset on both toggles, as did a renamed list with
`IsSynchronizedWithCurrentItem="False"`, a one-time `DisplayedItems`
binding, and a `ListBox` wrapped in a `Border`. With list focus handling disabled
for all input modes, the test mod was enabled in the post-run registry,
but the screenshot hotkey produced no post-toggle image in either run.
That test does not establish where the viewport ended up. The test
variants were kept out of the SerpUI layout.

#### SerpUI scroll fix

On Steam 23996698 / Retold 19.17020, assigning `VerticalOffset` in XAML
logged `[WPFG] Read-only change is not allowed`. SerpUI instead uses a
page-local `ScrollViewer` template. Its scrollable content is a spacer
measured from `ModList.ActualHeight`. A separate clipped presenter renders
the list at the negative of the viewer's offset. The list continues to
use the game's `DisplayedItems`, `HighlightedMod` and row toggle bindings.

For keyboard navigation, the row can route the shipped
`ScrollBar.ScrollToVerticalOffsetCommand` using its index and the
50-unit row height. The command runs for a different focused mod in
non-mouse mode. It compares installed mod priorities with the previous
`HighlightedMod`, so restoring focus to that mod leaves the viewport
where the user scrolled. A variant that routed the command for every
focused row moved the viewport back to the selected mod after toggling.

A temporary package with a distinct title verified that the override
loaded in the Installed view. The installed SerpUI package passed the
same test as the only active mod at startup. Selecting the last row
with End, scrolling away with U, and toggling the test package on and off
with X kept the same visible rows in the before and after images. Home
moved selection and view back to the first row. The window-directed mouse probe moved
the pointer over the row toggle, but did not change the enabled flag.
The click path and controller behavior still need direct game tests.

#### Native Mod Manager investigation

Static inspection with Ghidra 12.1.3 and Cutter's Rizin 0.8.1 used
`AoMRT_s.exe` from Steam 23996698 / Retold 19.17020
(SHA-256 `DD15D1D838E78FAA1BC9854BECC3994F4F3A4548EF30EFD24108ABEDC1B84FFF`).
The addresses below are RVAs relative to the image base.

- The leaf at `0xA248C0` returns the shipped `Mods_ModManager.xaml` path.
  The type descriptor for `AthensModManagerPageViewModel` is at
  `0x54818D0`. The string table lists `DisplayedItems` and
  `HighlightedMod` at `0x4740788` and `0x47407A8`.
- MSVC RTTI at `0x52A0DC0` names a lambda inside
  `AthensModManagerPageViewModel::OnModEvent(BostonModManagerEvent const*)`.
  This identifies a native mod-event handler associated with the view
  model. It does not establish which notifications rebuild the list or
  whether the handler writes a scroll offset.
- The shipped `game/config/game.con` routes `X` in `modManagerList` to
  `uiFrontendModManagerToggleSelectedMod()`. The executable contains that
  command name at `0x4133F08`. Its target and the scroll reset were not
  resolved statically. The view-model factory at `0xA298C0` calls
  `0xA267D0`, where both tools encountered bytes they could not decode as
  a valid function entry in the on-disk executable. No runtime tracing
  was performed.

**Additive UI changes and priority.** The installed `UI.bar` explicitly
includes shared dictionaries such as `Content/Pregame/ModResources.xaml`.
A dictionary can supply resources to the XAML that references it. A mod
still needs a reference from a loaded layout or dictionary to use a new
dictionary. The checked archive, loose UI files and CryBar guide provide
no evidence of automatic discovery of `*_mods.xaml` files or of merging
controls from two overrides of the same layout. Additive `stringmods.txt`
can change UI strings referenced by ID. [CryBar additive modding guide](https://github.com/CryShana/CryBarEditor/blob/main/Documentation/Modding.md#additive-modding-method)

[SerpUI](../SerpUI/info.txt) and Mythic UI 308410 share the four paths in the
table above on 19.17020. SerpUI's stock-based Browser override includes the
filter sizing attributes from the inspected Mythic UI package. Mod priority
selects the whole file at each shared path. This is a static path comparison.
[Official mod priority guide](https://support.ageofempires.com/hc/en-us/articles/29922620916756-What-does-the-mod-Priority-represent-Myth-Retold)

**Hover tooltip duration, statically checked on 19.17020.** In
`UI.bar/Content/InGame/HUD_MouseResources.xaml`, the age button binds
`ProgressionAndGodAbilities.AgeToolTip` without a duration (line 4631).
The alternative mouse HUD uses the same binding (line 492). Each of the 24
command-grid buttons in the standard mouse HUD sets
`ToolTipService.ShowDuration="30000"` (lines 7374–7650). SerpUI uses
`999999999` milliseconds for the supported XAML hover tooltips, following the
shipped world-twist tooltip in `Content/Pregame/LobbyResources.xaml` (line 1033).
In-game hover and dismissal still need verification.

**Coverage recheck, 2026-12-03, Steam 23996698.** A static comparison of the
303 installed `UI.bar` XAML layouts with the effective SerpUI layouts found
1,054 tooltip declarations with a duration of `999999999` milliseconds. This
includes all four god power buttons in each mouse HUD with the live tooltip
content. The sole zero-duration setter is the stock Gauntlet node trigger
outside mouse mode in `Content/Pregame/AOTG/Gauntlet/GauntletLabyrinthNode.xaml`.

The world popups in `HUD_MouseResources.xaml` and `HUD_GamepadResources.xaml`
follow `ShowWorldTooltip`. The god power placement popup in the mouse HUD
follows `ShowGodPowerTooltip`. Their dwell times are still open. In
`Content/Pregame/Settings.xaml`, `OptionTooltipWorldDispTime` controls the
world tooltip's opening delay. Whether `tooltipUIHideTime` in
`game/config/game.cfg` controls either popup's lifetime remains open.

The reward hints in `VictoryDefeatPopup.xaml`, `AotgMissionDetailsResources.xaml`
and the stock `PunchCardRewardsPopup.xaml` fade out on hover exit. The stock
`Content/InGame/AgeUpPopup.xaml` calls `OnHover` and `OnDismiss` on pointer
entry and exit and binds the detail panel to `ShowToolTip`. Those files
declare no hover timeout for these panels.

**Verification.** Use a fresh game session with the local override enabled.
A temporary, visible change on the target screen can establish that the game
loads the file before testing the intended change. Check the relevant HUD
layout or menu controls and inspect `mythlog.txt` for loading errors. After a
game update, compare with the new stock XAML and reapply the relevant edits.
The Mythic UI comparison above was static. It establishes how the package
is built, and runtime behavior still needs to be verified.

#### Pinned tooltip with a glossary term

`Serp Tooltip Pin Test` overrides the standard mouse HUD from Steam 26901076
/ Retold 19.18883. Its **Anheften** toggle opens a popup bound to the first
God Power button's tooltip object. The stock button and its bindings are
preserved. The underlined **Gunst** label uses a separate hoverable element.
Its `IsMouseOver` binding controls a second box beside the original content,
inside the same popup. An earlier diagnostic variant placed that second box
in a nested `Popup`. It opened near the left edge of the screen when forced
open, even though its declared placement target was the term.

**Game tested without a mouse.** In an isolated Watering Hole single-player
match (seed `29259`), only the diagnostic fixture and XSBridge were active.
XS granted Bolt in slot one. A storyboard opened and closed the main popup
and supplied a boolean input to the same visibility trigger used by the
glossary. The four Retold screenshots showed the full stock Bolt description,
the description with the explanation beside it, the description alone again,
and both boxes closed. The game clock advanced by 29,660 ms during observation.
The user confirmed the click and hover sequence in a manual Zeus skirmish.
Their screenshot shows the pointer over **Gunst** with both boxes visible,
and exposed the literal UTF-8 rendering issue described above.

The first keyboard attempt used an AVUI `AccessText` mnemonic. The user
observed that **Alt+K** did not pin the tooltip in a match. The log showed
no loading error for that control. Whether the mnemonic failed to register
or the game consumed its input remains open.

The F11 experiment observed `GlobalOptions.TimeVisible`, while
`toggleTime` cycles through hidden, short, and expanded clock displays.
The short-to-expanded transition leaves the observed boolean unchanged.
A follow-up tested **Toggle Score Display** (**F10** by default) by
observing both transitions of `Scoreboard.IsScoreboardVisible`.
That version still changed the native score visibility.

The first God Power slot uses one popup for both hover preview and pinned
display. The content presenter uses the stock tooltip object and styling.
Pinning keeps the main box in place and reveals the glossary term beneath
it. A viewport-sized transparent surface catches a click while the tooltip
is pinned. The click stops the storyboard that holds the pin. The pin
and close buttons were removed.

**Repeated-pin probe, Retold 19.18883.** In Watering Hole (seed `29259`),
a scripted hover input drove the preview in the standard mouse HUD. A
comparison of the main tooltip rectangle before and after pinning in the
shared-popup probe found no differing pixels in the sampled interior.
The F10 run sent two keypresses with separate hover windows and posted one
click to the world area and another to the tooltip area. The screenshots
after both clicks show the tooltip closed. Physical pointer routing
during the keypress remains a manual check.

**Automatic pin.** In the current test layout, one storyboard opens the
preview after 350 ms of hover and makes it eligible for pinning five
seconds later. Leaving the slot removes that clock. A separate storyboard
holds the pin independently of hover. A click on the viewport or Escape
in the pinned popup's keyboard scope removes the holding clock so that
the next hover can start a fresh cycle.

The isolated Watering Hole probe on 19.18883 used scripted hover with the
standard mouse HUD. It captured a short preview disappearing, automatic
pinning after a longer hover, dismissal by Escape with no game menu
visible, then a second automatic pin and dismissal by click. Escape and
the click were sent to the test window. The fixture briefly disabled
viewport hit testing for screenshots while pinned and restored it for
both dismissal events.

#### SerpUI god power tooltips

SerpUI presents the stock Godpower tooltip model in a shared popup.
`Content/InGame/SerpUI_TooltipPin.xaml` previews it after 350 ms of hover
and pins it three seconds after the preview opens. A click or Escape
dismisses the pin. The equipped controller uses one popup for both phases
and handles a release-click or Escape through one button. It clears the
hover and hold clocks on a later UI tick. Both mouse HUDs use this controller
for the four equipped slots. The Choose Any GodPower statue uses a separate popup
controller that stays mounted in the mouse HUD while the command panel
changes selection. Only a hovered power choice in statue mode suppresses
its native tooltip. The command panel sends a numbered slot to the HUD
after it observes the native tooltip closed and disabled. The HUD reads
the slot's command model and retains the same popup for preview and pin.
Losing statue eligibility hides its surface and clears the pin clock on a
later UI tick.

`Content/InGame/SerpUI_GodPowerDetails.xaml` keeps the power values in the
main panel and displays one hover row per spawned object or detailed effect.
The side card renders the portrait next to the stats and displays the stock
unit description below. The
[XS tooltip builder and runtime](XS_and_Scenarios.md#serpui-live-tooltips-on-standard-random-maps)
publish the data by slot and row.

**Game tested, Steam 26901076 / Retold 19.18883.** On Watering Hole
(seed `29259`), simulated hover tested all four equipped slots in the
standard mouse HUD. A short hover closed normally. A held card survived
leaving the original slot, and a directed click and Escape each closed it.
Bolt updated from 10,000 to 4,321 divine damage in the open card. Plague of
Serpents showed separate land and water rows. The land card rendered the
Serpent portrait, stats to its right, and the stock description below.
A 485-unit side card wrapped the attack text less than the 460-unit trial.

The current shared layout takes the width of the right-hand grid column for
the side card, up to 970 UI units. The column reserves a gap and an 8-unit
viewport margin. Standard WPF layout checks covered widths from 640 to 2560;
the wider layout rendered in the later Sentinel takeover test.

In the same setup, the pinned Choose Any Godpower research tooltip showed
the unowned Sentinel changing from 250 to 1,234 maximum HP after the pointer
signal ended. Bolt also pinned from a different research slot. The page arrow
kept its native tooltip service. These checks used simulated hover on the
standard mouse HUD.

Earlier probes found that condition composition did not arm the research
storyboard even when each input matched independently. A later per-slot
controller rollout also activated readers on neighboring buttons. The current
layout separates routing, eligibility and timing. It keeps the popup and its
clock in a single controller and supplies the source button as data context. The
dismissal action releases the hold on a later UI tick. A directed outside click
cleared a held Sentinel tooltip without terminating the match. After re-pinning,
a directed Escape closed it while the statue stayed selected and the game menu
stayed closed. The outside click also deselected the statue.

**Statue takeover regression, Steam 26901076.** A physical mouse test
reported overlapping previews and a crash on click. The user and an earlier
automated crash dump show the same native null read (`0xC0000005` at
`AoMRT_s.exe+0x1312CBA`, `mov rax,[rbx]` with RBX zero). The dumps do not
identify the object or prove which interface callback caused the fault.

With native-first preview and one pinned popup, a scripted Watering Hole
test pinned Sentinel, showed its detail card, updated HP from 250 to 1,234
and closed both panels using the shared Escape action. The statue stayed
selected and the match continued. The directed window click caused no crash
but did not invoke the release-click action. Physical hover and click were
outside that run.

**Shared preview layout experiment, Steam 26901076.** A Watering Hole
fixture opened the built-in ToolTip programmatically and pinned the
Sentinel research button. The shared note and outcome templates rendered two
main panels of about 414 × 146 pixels. Escape dismissed the pin. A subsequent
physical hover on Steppe crashed before the native preview became visible.
The three layout overrides were restored to the native preview with plain
stat rows and the separate pinned layout. The fixture had bypassed the
native hover service.

The Steppe minidump (`AoMRT_sCTQ959B5.dmp`) shows an access violation
reading `0x1F8` at `AoMRT_s.exe+0x13C88D5`. The faulting instruction
reads `[r8+0x1F8]` with R8 zero. This differs from the earlier dismissal
fault at `+0x1312CBA`. Stack unwinding and AVUI reflection identify
`BindingExpression`, `ElementObjectRef` and `TemplateNameScope` in the
active call chain. These frames place the fault in named-element resolution
within a UI template. The dump does not identify the referenced element.
After restoring the layout, a private-desktop test sent `WM_MOUSEMOVE`
and `WM_MOUSEHOVER` to the game window. The actual command button kept
`IsMouseOver` and `ToolTipService.IsOpen` false. This run verified startup
and clean exit. Physical hover still needs verification.

**Single statue popup experiment, Steam 26901076.** A Watering Hole test with SerpUI,
XSBridge, Choose Any GodPower and Fast Mythic Age drove the production
preview and pin clock with a scripted hover signal. A short hover opened
and dismissed the Sentinel card. Its main panel kept the same bounds and
pixel-identical interior across preview and pin. The native tooltip stayed
disabled and empty on the choice button. The navigation button kept its
native tooltip enabled. A simulated outcome hover displayed the unit
detail card. Escape dismissed both cards and the statue stayed selected.
The game continued and exited normally. The test kept the statue selected
and did not cover deselection. The user subsequently reported crashes on
deselecting the statue without hover. The dumps at 22:58:41 and 23:02:55
match the earlier `TemplateNameScope` fault, while the 23:01:47 dump
matches the earlier collection fault at `+0x1312CBA`. The two failure
paths can occur before the popup opens.

On Steppe (seed `4645`, Steam 26901076), the native-tooltip fallback
and the archived single-popup version both passed selection switches between
the Choose Any GodPower statue and a villager.
Targeted bindings for `uiClearSelection()` and
`deselectOrShowGameMenu()` then cleared the statue selection and hid the
command panel without a crash in either run. The two versions used the same
XS module, XSBridge, Choose Any GodPower and Fast Mythic Age. No mouse
input was sent, so the physical deselection crash remains unreproduced.

**Resident statue popup, Steam 26901076.** On Steppe (seed `4645`) with
SerpUI, XSBridge, Choose Any GodPower and Fast Mythic Age, a scripted hover
latched the Sentinel command from an unset slot. The native tooltip stayed
closed during custom preview. The main panel remained open after the hover
signal ended and the pin took over. Switching to a villager cleared the
pin, and selecting the statue again did not restore it. A fresh pin worked
and Escape dismissed it. Earlier iterations used the actual engine commands
to clear an idle statue selection. Physical hover and click routing remain
outside these private-desktop tests.

**Equipped Deconstruction dismissal, Steam 26901076.** The user reported
a crash when clicking to close a pinned toolbar tooltip.
The `AoMRT_sILT90GH1.dmp` dump at 23:41:12 shows an access violation
at `AoMRT_s.exe+0x1312CBA` and the same 22 recovered frames as the
earlier AVUI collection fault. The older toolbar controller removed
the pin clock from `PreviewMouseDown` and closed two popups in that path.
The replacement uses one popup and defers the release-click or Escape
cleanup by 120 ms.

On Steppe with SerpUI, XSBridge, Choose Any GodPower and Fast Mythic Age,
scripted hover opened Deconstruction and closed the short preview on leave.
A longer hover retained the pin after leave. Enter on the focused dismissal
button closed the pin through the production click handler and the game
continued. No physical mouse input was sent.

A second Steppe run pinned equipped Sentinel and exposed its detail card
with a simulated outcome hover. Its portrait, combat stats and localized
unit description rendered. The displayed live health changed from 250 to
1,234 while pinned. Escape dismissed the main and detail panels without
opening the menu. Both runs used the standard mouse HUD. Static checks
confirmed that both mouse layouts use the same equipped-pin controller.

**Repeated tooltip collection crash, Steam 26901076.** The dumps
`AoMRT_sQI5P6DU3.dmp` and `AoMRT_sTN013IP6.dmp` match the same recovered
22-frame path as the equipped Deconstruction crash. The calling collection
is derived from `AVUI::ObservableCollectionBase`. Its notification enters
`ListCollectionView` and `ItemCollection`. In the container generator region,
Retold dispatches an action with ordinal 1, corresponding to Remove, then
reads a guarded owner reference. At `+0x1312CB8` it zeroes RBX and at
`+0x1312CBA` it reads through RBX. The exact container and source of every
removal are unresolved.

SerpUI keeps its prompt IDs and publishes an inactive text and off-map
position when a value or statue selection ends. The layouts ignore these
records. The publisher checks for changed live values at its existing rate.
Active records are also refreshed every ten seconds to recover missing
entries after loading a save. The equipped tooltip keeps its presenter and
collection binding after the first preview, so dismissal does not clear
them through an `IsOpen` binding. The same-ID replacement internals of
`trWorldSpacePromptArea` are unresolved in the retail executable.

On Steppe (seed `4645`), the final source completed three pin-and-dismiss
cycles in the equipped HUD and three at the Choose Any GodPower statue in
one match. The equipped test covered Deconstruction and Sentinel. Enter
and Escape invoked the production dismissal action. Two actual selection
clears removed the statue command panel between cycles. Sentinel's open
detail retained its portrait and description as live health changed from
250 to 1,234. The game exited normally and created no dump. These tests
used simulated hover and window-targeted keys for dismissal. They did
not reproduce physical mouse release.

The user subsequently reported that the crashes stopped in regular play
with this build. Preserve the following constraints in tooltip changes:

- Keep the controller and its data view alive through dismissal and statue
  selection changes. Close through a release-click and defer teardown until
  the input handler returns. Keep preview and pin in the same popup.
- Keep SerpUI transport IDs stable. Retire a record with inactive text and
  an off-map position instead of calling `trWorldSpacePromptHide`. Limit
  unchanged publications to save-recovery refreshes. The native collection
  fault follows a Remove notification and can also appear on selection
  changes with no tooltip visible.
- Avoid shared layout triggers in the native `ToolTip` template that look up
  a named child while the template is being constructed or retired. The
  shared-preview experiment hit a separate
  `BindingExpression → ElementObjectRef → TemplateNameScope` null read.
- Test repeated open, pin and close in one match, plus actual deselection
  and a detail card with live changes. Programmatic popup creation and
  keyboard dismissal cover only part of the physical mouse path.

On Steam 26901076, a regular mouse hover over Bolt was reported to show an
empty tooltip. An earlier test had rendered a separately opened copy of the
custom tooltip, so it had missed the HUD button's opening path. Both mouse
HUD files now bind `ToolTip` directly to the stock button model. The shared
`SystemResources/Tooltips.xaml` template presents the game's content and
reads the optional slot notes from the placement target. It selects among
four slot templates from `Content/InGame/SerpUI_GodPowerLive.xaml`.

**Equipped tooltip re-entry, Steam 26901076.** A Steppe fixture pinned
Valor, dismissed it through the production click handler and drove a new
hover signal 40 ms into the 120 ms close delay. The older XAML canceled the
new hover clock even though the input stayed active. The popup did not
reopen. The new hover trigger waits for the dismissal pulse to finish,
then starts a fresh preview if the hover signal is still active. The
rule applies to every equipped slot, including both Valor variants. The
statue controller uses the same dismissal gate. Closing either popup
ends its active pin while the hover trigger owns its own clock.

**Cold statue preview.** The outcome row mounts its detail body on first
hover and keeps the body for the lifetime of that row. Opening the main
tooltip no longer creates the three detail lists for the portrait, stats
and description before they are needed. XS still samples the selected
statue page independently of button hover. In a matched private Steppe
test with the side card closed, the longest blocking window capture during
the first hover fell from about 235 ms to 41 ms. The first captures showing
the popup started at nearly the same wall time. This comparison therefore
shows a shorter capture stall, while the actual display latency was
unresolved by frame sampling.

The detail body places stats and the description beside the portrait. The
card has a responsive minimum width of half the available side lane. A
compact text column widens in stages only when its measured content uses
more height than the portrait area. The side lane still caps the card.
The equipped Communal Hearth test rendered the full description in two
lines beside its portrait and stats, in a card about 525 pixels wide at
the test resolution. The previous fixed-width card used about 717 pixels.

Retold's inline icon tag accepts a size and image path. On 19.18883, changing
the size alone did not align the top of the icon with the text. At font
size 18, the 16-pixel heart's visible ink began five pixels above adjacent
digits in the HUD. A local `Image` style with a `TranslateTransform` moved
the icon in a static XAML `TextBlock`, but the same local setter had no
effect on native icons in SerpUI's runtime-bound `TextBlock`. Automatic
icon sizing made the image larger. Explicit `Image` elements beside text,
as used by the stock unit panel, are a separate layout option.

A temporary prototype on Steam 26901076, Watering Hole seed 29259, used the
existing slot markers and displayed each test stat in a grid with a real
`Image` and a wrapping, bound `TextBlock`. In the actual Sentinel statue
tooltip the test icon and glyph ink occupied the same pixel rows at the
captured UI scale. The long row wrapped below its own text. The value in
the open tooltip changed from 1234 to 2345 while 118 off-slot prompts were
republished each second. This check covered continued updates and did not
measure frame times. Reusing the slot after a page change cleared the test
rows. The prototype ran in an isolated package.

A second prototype used a `WrapPanel` for two short stat tiles in the
Plague of Serpents HUD tooltip. Both appeared on one line. The long test
row wrapped underneath its text. The HP and damage tiles updated from 50
to 137 and 5 to 17 in the open popup. The separate heart and the adjacent
glyphs occupied the same 12 pixel rows, while the inline heart in the
original card remained five pixels higher. The fixture set both the panel
and its row boundaries to a fixed width of 800 UI units. The resulting
popup was about 21 screen pixels wider in the same test window. That
measurement reflects the fixture's width rule. An equal-content comparison
with automatic width and the cost of a complete multi-icon rollout were
outside the probe.

The equipped Godpower bar and the Choose Any GodPower statue present
stat icons as XAML images next to their values in both main and detail
cards. Each image opens a short label inside the existing popup.
`SerpUI_StatPresentations.xaml` maps each stat presentation to an icon
and string ID. Stock labels use the game language. Additional labels use
German and English, with English as the fallback. `Live/Tooltips.xs`
publishes ordered tile IDs alongside the aggregate text for native
fallbacks. Detail rows use one sequence per card and retire its unused
tail when the outcome changes. The detail views match a prompt to the
selected outcome's slot before testing its row.

Holding an outcome row for three seconds pins its detail card after the
main card is pinned. The side card can then accept pointer hits. The
equipped popup reuses one detail viewer for its selected row. The
resident statue popup retains its row-local detail controller. Both
frames overlay their cards. The wide stage can use the remaining side
lane for long rows, including the age-specific effects.

On Steam 26901076, a private Steppe test at 1440 × 900 and HUD scale 1.0
measured the top of the icon and the adjacent capital letter in the
three equipped Blood Pact stat rows. The difference was 0–1 screen
pixels. A second run changed both saved mouse-HUD scale settings to
0.8, confirmed the smaller layout, and measured the same difference.
Both tests used the game's renderer and scripted hover signals.

The Blood Pact detail card showed one general line and five age lines
at 1440 × 900. This included the two lines that previously wrapped. The
Communal Hearth kept its portrait and full description in a compact
card. A fixture displayed the localized main-card labels by driving
the icon-hint state. Physical pointer movement and release-click
routing were outside these checks.

The earlier partial revision completed a combined Steppe test on Steam
26901076 with SerpUI, XSBridge, Choose Any GodPower and Fast Mythic Age.
Sentinel's equipped card changed from 250 to 1,234 HP. The statue card
showed 1,234 HP with both pin frames visible. Directed Enter closed
both panels and the selection was cleared. The frame counter sampled
29 FPS at the final statue check, compared with 60 in the matched
run of the previous revision. The session ended normally and the
runner verified the restored profile and mod settings.

An earlier prototype's combined test fell from around 60 to 19, 12
and 9 FPS after opening three detail cards. Its first statue capture
timed out. With the ordered tile IDs and the slot comparison, a
scripted Steppe transition from an equipped detail to the statue main
card completed normally and advanced about 26 seconds in a
30-second observation. Separate renderer checks on Steam 26901076
showed Sentinel's individual stat tiles and both pin frames in each
HUD path. The standalone statue test showed 250 HP and the localized
`Hitpoints` label. The combined run covered the statue main card.
Physical pointer routing and repeated mixed cycles with both detail
paths remain open.

**Idle performance control, Steam 26901076.** In separate Steppe
matches with seed `4645`, the installed revision `cac938b`, the earlier
revision `b7f3058`, and the same setup without SerpUI each showed 60 FPS
at three Steam-overlay samples, 8, 25 and 42 seconds after resume. The
simulation advanced 41.454, 41.490 and 41.535 seconds, respectively.
Each run used a 1440 × 900 renderer, XSBridge, Fast Mythic Age and
Choose Any GodPower. The camera faced mostly unexplored terrain. These
controls cover idle HUD work before opening any tooltip.

A second Steppe test on the same build granted Blood Pact, Communal
Hearth and Sentinel in equipped slots and exercised the cards with
scripted hover. Revision `cac938b` showed 60 FPS before hover, 57 on
the Blood Pact main card, 34 with its detail card open, and 57 after it
closed. Communal Hearth showed 33 FPS with its detail open and 44
after closing. Sentinel showed 25 FPS with its detail open, 24 after a
live HP update, and 32 after closing. These are rendered Steam-overlay
samples, and the post-close samples belong to the same match.
Revision `b7f3058` sampled 60 FPS across the same three equipped-card
cycles, with one 58 FPS sample at the Blood Pact main preview.

An extended run of revision `cac938b` opened Sentinel's main and detail
cards from the actual statue selection. The detail showed 1,234 HP and
the localized `Hitpoints` hint. The held card later showed 2,345 HP.
The Steam overlay showed 11 FPS at the first visible statue detail
(57 seconds of game time, 78 seconds elapsed) and 12, 11, 12 and 12
FPS at elapsed seconds 83, 94, 110 and 120. The final image still
showed the statue selected and its detail pinned after a directed
Escape event. These samples cover the open state. The previous revision
showed 60 FPS with the same Sentinel statue detail open and 1,234 HP
visible (55 seconds of game time, 59 seconds elapsed). A second opening
with 2,345 HP also showed 60 FPS, as did the final image at 116 seconds
of game time with a villager selected and both cards closed.

The matched rerun used a scripted selection of a real villager to
close the statue UI. Revision `cac938b` showed 60 FPS before hover,
35, 34 and 25 FPS with the equipped Blood Pact, Communal Hearth and
Sentinel details open, and 55, 41 and 35 after their respective
closures. The statue Sentinel detail showed 12 FPS. Rendered frames
verified a villager selected and no card visible at elapsed seconds
110 and 120, when the overlay read 12 and 13 FPS (90 and 99 seconds
of game time). The same final state in `b7f3058` showed 60 FPS. Both
runs exited normally and the runner verified restoration of the
modified profile files and guarded replay slots.

Blood Pact's side card rendered the icons for the general effect and
age rows, but omitted their labels and values. The earlier revision's
card displayed the values. The Communal Hearth card displayed its
description and stats. At HUD scale 1.0, the rendered red heart and
its adjacent `900` both occupied screen rows 224–232 in that sample.
Sentinel's live HP prompt updated to 1,234 and activated the scripted
`Hitpoints` hint. The equipped detail card omitted the numeric value.
The equipped Blood Pact main card showed its bright two-pixel pin
frame. The side card retained its thin outline in the scripted run.
The script does not verify physical hover routing, detail pin timing
or release-click behavior.

A static count for the first statue page in the Archaic Age, using
the current English catalog and the available slots on that page,
gives 273 prompt IDs in `cac938b` and 87 in `b7f3058`. The current
implementation retires entries by marking them inactive. The resident
HUD still binds to the prompt collection, and an initialized detail
body includes three views of that collection. This identifies work
that can persist after closing a card. The count does not measure how
much each view or refresh contributes to the frame rate.

A renderer diagnostic bound to both ``WorldSpacePrompts.Prompts.Count``
and the resident research ``ItemsControl.Items.Count``. Both showed 74
with three equipped powers before hover, throughout the equipped-card
cycles and after a live stat change. Both rose to 347 on opening the
first statue page and stayed there on its repeated refreshes. The
displayed collection did not grow on repeated hovers or on the
same-page refreshes exercised here. The tooltip work still rose as
more views were realized over those same records. Suppressing detail
tiles in an isolated control improved the closed-state result from
about 12–13 FPS to 20 FPS, with the expected loss of individual detail
icons. Other matched runs kept the icons and reduced hidden row work.

The installed fix shares one equipped popup and its prompt view across
all four buttons in each mouse HUD. Outcome visuals are instantiated
for the matching slot. XS caches individual tiles and staggers the
existing save-recovery refresh across statue slots. The controllers,
prompt IDs, native fallbacks and card roles are retained. The detail
stat panel can use the side lane. A separate cap keeps short cards'
descriptions beside their portraits.

On Steam 26901076, the matched 1440 × 900 run of the fix showed 60 FPS
before hover, 35 with Blood Pact's detail open, 57 after it closed,
20/47 for Communal Hearth open/closed, and 21/60 for equipped Sentinel
open/closed. The statue Sentinel cycles sampled 20 and 19 FPS while
open. After the final switch to a villager, the rendered HUD showed
55 and 53 FPS with both cards closed and 347 prompts retained, versus
12 and 13 FPS in revision 35. This verifies recovery after closing in
the matched fixture. Rendering a populated detail card remains costly.

Blood Pact's general effect and five age rows each fit on one line
within the pinned viewport. Communal Hearth retained its portrait,
compact two-line description and aligned heart and HP glyphs. The
equipped Sentinel showed the HP mutation from 250 to 1,234. The statue
also showed live Sentinel HP and the localized icon hint in the repeat
cycle. The Blood Pact preview and main pin retained pixel-identical
portrait coordinates. Scripted hover and directed input did not
verify physical icon transfer, release-click or the visible secondary
pin latch. A separate 125% run with the alternative mouse HUD verified
the same six Blood Pact rows, compact Hearth card, and Sentinel stat
values and icon hints in the equipped and statue paths. The tall
Sentinel side card covered part of the enlarged minimap while open
and remained inside the viewport.

A matched Steppe renderer control on Steam 26901076 kept the three
detail ``ItemsControl`` views, the prompts, the card mount and the popup
controllers. It substituted empty item visuals in those views. The
open Blood Pact, Communal Hearth, equipped Sentinel and statue
Sentinel samples were 60, 60, 60 and 52 FPS, respectively. Their
visible-detail baseline was 35, 20, 21 and 20 FPS. The test removes
item rendering only and is diagnostic. In the baseline, a detail
stat's row number can match prompts from many other slots. The stat
presentation template has 89 icon/label cases. This accounts for
work even when an enclosing slot grid hides the generated visuals.

A world-prompt diagnostic verified an XS rule running during popup
preview, pin and close. On that run ``trInInputContext`` reported no
matching custom context with the handler inside or outside the
popup. The ``world`` control query also returned false on the private
desktop. The retail references expose a world-unit hover condition
and a registered dialog condition. No supported query for arbitrary
SerpUI popup openings was verified. An isolated ``Binding Mode=OneTime``
test also displayed Sentinel's mutation from 250 to 1,234 while the
same detail remained open. A loaded-event object keyframe also failed
the rendering check. The cached XS transport was retained.

The slot filter for detail items now also sets ``IsEnabled``. The
existing stat tile template requires that inherited state as well
as the original selected-row flag. Prompts belonging to other
slots still occupy their existing collection view and no longer
instantiate stat images or icon hints for a row-number match.
The stat line separators keep their existing layout path. The stat
icon's hint border and text are instantiated only during hover.

In the matched 1440 × 900 fixture, the installed change sampled 40,
52 and 49–52 FPS with Blood Pact, Communal Hearth and Sentinel details
open from the equipped bar (previously 35, 20 and 21). Both statue
Sentinel openings sampled 20 FPS. All six Blood Pact rows and the
Hearth description rendered. Equipped Sentinel changed from 250 to
1,234 HP while still open. Statue Sentinel displayed 1,234 HP and its
icon hint, then 2,345 HP on reopening. These runs used scripted
hover and restored the profile and guarded replay files on normal
exit. With the alternative mouse HUD at 125%, the same change
sampled 39 FPS for Blood Pact's pinned detail, 53 for Hearth, 56–57 for
equipped Sentinel, and 21 for both statue Sentinel openings. The
card contents, age-row breaks and localized icon hint rendered in
this layout as well.

A subsequent isolated Steppe comparison retested the open Sentinel card
against the installed revision above. The full statue page held 347
prompts in the world view and the research view. It sampled 20 and 21
FPS at the two visible detail opens. A diagnostic retained the full
command page and Sentinel's individual stats, portrait, description and
icon hint while withholding other slots' detail records. It held 201
prompts and sampled 24 FPS at both opens. After closing, it sampled
58–60 FPS. This was an attribution fixture and omitted other cards'
detail content.

Binding a numerical index into the prompt collection returned the
corresponding record. Binding by a known SerpUI string ID fell back.
A hidden multi-selector could select a statue slot and expose its
selected-item collection object, but binding its count or individual
entries fell back. An untemplated ItemsControl given that object as
a source showed zero items, while its full-prompt positive control
showed 347. The CollectionViewSource probes could not resolve the
test resource in this HUD. These results cover the tested AVUI paths
on Steam 26901076.

Two render-preserving comparisons narrowed the stat role work without
removing the equipped or statue values. One selected a row-specific
template at detail mount and used six literal line markers instead of
the 24 checks in the shared template. A separate marker probe verified
that the intended row template was active. It sampled 22 and 21 FPS
at the two statue openings. A transport/layout candidate shared one
distinct coordinate across a card's tiles and used four direct row
checks. It rendered Sentinel's HP, icons, line break and hover hint and
sampled 21 FPS on the first statue detail. Neither test justified
replacing the installed layout or changing its prompt coordinates.
A final control collapsed unmatched item containers before WrapPanel
measurement while leaving the templates and prompt source intact.
Both complete statue opens sampled 22 FPS, with 1,234 then 2,345 HP
and a localized icon hint. Both closes returned to 56–57 FPS, with
347 prompts retained. The other-slot records still had containers
and bindings in the source view. No comparison variant was installed.
The test session ended normally and the runner verified restoration
of the profile and both guarded replay slots.

A separate Steppe test on Steam 26901076 read the known Sentinel prompt
indexes directly. The observed values were consecutive. The health
record was followed by line of sight, armor, the line break and attack
records, then by the portrait and description. Same-ID updates kept
their indexes in this match. The page-data exercise grew the underlying
collection, so a reusable implementation would need a validated
starting record and a fallback for unexpected order rather than fixed
indexes. A headless selector found the starting index and read the first
record. Binding a measured floating-point offset to SelectedIndex did
not produce the following selected records. SelectedValue accepted a
literal text key and an existing prompt's native PositionY value. It did
not accept the same printed coordinate from a border's Width.

The direct-index detail card rendered all the Sentinel content and the
localized icon hint. The exclusive version avoided mounting the normal
detail body and stayed at 23–24 FPS across two openings. With the same
direct indexes and no competing template, assigning each visible tile
its known icon and localized label in markup raised the two samples to
39 and 38 FPS. Two separate compact row panels preserved both rows and
reduced the open width from about 942 to 466 pixels. They sampled 39 FPS
on both openings. In this fixture, the compact data lookup by itself
did not remove most of the cost. The per-icon presentation dispatch had
a larger measured effect than either the collection lookup or side-card
width. These fixed-index fixtures target the tested Sentinel slot and
are not production data paths.

The production optimization keeps the current prompt source and generates
one smaller presentation style per statue button from the union of roles
on all of its catalog pages, including both Valor variants. Build-SerpUILive
regenerates these styles alongside the live data and localized strings.
The equipped tooltip and unmatched statue buttons use the shared
presentation. Sentinel's Grid42Button uses eight role checks per tile
instead of 89. In the 1440 × 900 Steppe test on Steam 26901076, both
Sentinel details sampled 34 FPS with 347 prompts and all the icons,
portrait and description. The synthetic icon hover displayed Hitpoints,
and reopening took the updated 2,345 HP after showing 1,234 HP at the
first opening. The open baseline sampled 20 and 21 FPS. The test
sampled 57–58 FPS after closing and settling. These are samples from the
in-game FPS counter. The alternate HUD at 125% showed the complete
Dwarven Mine card in Grid31Button at 34 and 35 FPS across two openings,
with 6,000 base gold, 18 m line of sight and its localized icon hint.
The equipped Blood Pact, Communal Hearth and Sentinel checks also
rendered their detail layouts. Physical mouse interaction was outside
these runs.

A fresh matched Steppe test on Steam 26901076 sampled 36 FPS at both
Sentinel openings with the per-button presentation optimization alone.
A variant kept all three collection views but used a single slot and
active-record gate in each item. It mounts the inner stat, portrait and
description templates only for prompts from the matching active slot.
It sampled 40–41 FPS at the first Sentinel opening and 40 at the second.
The active card retained the original sizing, localized Hitpoints hint,
portrait, description and 1,234 then 2,345 HP with 347 prompts. Both
cases used the same private-desktop controls and in-game counter.
At 125% with the alternate HUD, the same variant sampled 40–41 FPS
at both settled Dwarven Mine openings in Grid31Button. The card showed
6,000 base gold, 18 m line of sight, the scripted localized hint, the
portrait and description, and its gold frame. The equipped Blood Pact,
Communal Hearth and Sentinel checks also kept their visible content.
These synthetic hover tests did not cover physical pointer transfers.

Selecting a main-row template once per statue slot and testing each
prompt against one literal X coordinate left the complete card at
35–36 FPS in the same fixture. A separate direct-address test used
literal text keys to find field markers. A headless selector read each
marker's native PositionX and selected the value with that PositionY.
This addressed all of Sentinel's stat values, portrait and description
independently of list position. The compact card sampled 43–44 FPS with
the complete content and localized Hitpoints hint at both openings.
That fixture added 24 prompts, for a total of 371, and used a fixed
Sentinel layout with literal icon and label assignments.

A world-projection control detached the native WorldSpacePrompts
renderer from the mouse HUD for a test match. It kept the prompt
collection and the full SerpUI card. Sentinel sampled 43–45 FPS at
the settled opens. The control also removed ordinary world-space
markers and served only to measure that renderer's cost.
A transport trial passed a nonzero screen offset into the XS prompt
call. The source count stayed at 347 while the custom statue popup
and equipped supplemental content failed to appear. That trial's
displayed FPS did not measure complete tooltips.
Two variants kept the original XS coordinates and gated projection
setters on normally hidden entries. A literal list of SerpUI transport
X coordinates sampled 37 FPS at the first Sentinel open with the lazy
detail body enabled. Reusing the renderer's existing visibility
conditions for the same gate sampled 33–35 FPS across both openings.
Both retained Sentinel's rendered content, but neither improved on the
lazy detail body alone.

### Existing-prompt keys and cold-open measurements

A matched 1440 × 900 Steppe test on Steam 26901076 / Retold 19.18883
preserved the profile's 240 FPS cap and disabled VSync setting. The
installed 36.2 build sampled 239 FPS before the first hover. The
complete Sentinel detail at the statue sampled 34–36 FPS at the
first settled open and 36 FPS at the second.

A shared direct-access prototype reused the existing outcome, portrait,
description and stat prompts. The outcome carried a native coordinate
key for the portrait, which supplied the description and first-stat
keys. Every stat supplied the next key. The current catalog has a
maximum of 29 stat positions per card including separators. One panel
handled all statue slots with their existing icon and label styles,
and the observed statue prompt count stayed at 347. Both Sentinel
opens retained the portrait, description, stat rows, icons and
localized Hitpoints hint, with HP changing from 1,234 to 2,345 on
reopening. The first open sampled 31 FPS and the second settled at
30–32 FPS.
A second direct variant attached a selector to the prompt collection
only after the preceding record became available. It kept the same
content and record count and again sampled 31 FPS with the detail
open. Neither direct variant was installed.

The private-desktop PrintWindow response probe recorded a 1,681 ms
first-selection/open sample on the installed build and 1,691 ms on
the complete direct-access variant. A trial whose detail was not
mounted also produced 1,682 ms. These timings overlap first statue
selection and prompt population and measure window response rather
than individual render frames. The complete direct variant recorded
a 39 ms reopen peak compared with 84 ms in the installed run. This
one-pass peak comparison does not isolate a repeatable latency gain.

A batching diagnostic limited each pass to four statue slots and
published the research-mode marker after the page was populated. It
kept all 347 prompts and the complete Sentinel card through two
opens, sampled 36–38 and 37 FPS, and reduced the longest first-selection
window-response sample from 1,681 ms to 450 ms. The frame-only change
was present in both that diagnostic and the later release candidate.
Between populated pages, the bulk pass remains important. The native
button can already show a different page's description while a
delayed write is still changing supplements at the original slot
coordinates. The release candidate batches only the initial fill and
updates later pages in one pass so they do not pass through that
split-publish state.
The exact cold-only variant repeated the standard Sentinel test at
36–41 FPS on the first settled open, while retaining 347 prompts and
the complete card. The longest first-selection and early-open
window-response sample was 210 ms in the same standard fixture
(1,681 ms on the installed 36.2 comparison).

The exact cold-only variant also passed at 125% with the alternate
HUD. It showed both Dwarven Mine opens at 38–41 FPS with 6,000 base
gold, 18 m line of sight, the portrait and description, and the
scripted Line of Sight hint. Its first window-response peak was
224 ms. The real Archaic More navigation tech changed the command
grid to three powers and a back arrow. The return tech restored the
main grid and correct Dwarven Mine details. The retained prompt
count was 366 and the window-response peaks were 32 ms and 38 ms
around the switch and return.

The pin-frame change draws the frame before the card contents in
both popup hosts. A scripted Hitpoints hover on the pinned Sentinel
detail showed the label box covering the frame where they overlap.

### Steady tooltip cost after earlier openings

A fresh 1440 × 900 Steppe test on Steam 26901076 with a 240 FPS cap
sampled each verified render state in the same match. It measured
238–239 FPS before selecting the statue, 100–114 FPS with the statue
selected and no popup, 62–72 FPS with Sentinel's main card alone, and
54–60 FPS with its complete first detail card. Reopening the complete
detail sampled 55–61 FPS. A body-shell control kept the popup and
detail frame, including the side lane width, but omitted detail
content and its three views. It measured 63–68 FPS and 67–70 FPS on
the respective opens. The shell's height was smaller. These comparisons
use in-game FPS samples and do not isolate CPU time from GPU time.

A matched warmed workload opened and closed the equipped Blood Pact,
Communal Hearth and Sentinel details before visiting the statue. With
36.3 its complete first statue detail sampled 38–39 FPS, with the
original mouse HUD and the same cap and resolution. A warmed run
should be compared against another warmed run.

The equipped controller kept its content presenter populated after
the first mount. The statue controller also kept the closed layout
template. Both retained UI subscriptions even when their popups were
closed. The delayed-release variant keeps each controller, existing
close action and prompt collection alive. It releases just the
card layout 300 ms after the popup has closed and cancels that
release if the popup reopens. It does not remove any prompts.

In the matched warmed variant, the first complete statue Sentinel
card sampled 63–67 FPS versus 38–39 with 36.3. The second complete
detail had settled samples of 66 and 67 FPS, versus 38 and 39 in the
warmed comparison. After the equipped Sentinel closed and before
selecting the statue, the corresponding sampled result was 215
versus 102 FPS. The first actual statue deselection sampled 154
versus 51 FPS. Both sets of observations used the same staged
equipped sequence and native game screenshots, including Blood
Pact's six lines and the localized Sentinel icon hint.

The original HUD screenshot crops for the pinned Blood Pact cards,
Hearth, and both complete Sentinel details matched the warmed
comparison within one RGB level. With the alternate HUD at 125%,
Dwarven Mine retained both values, the compact description, portrait
and localized hint through two scripted deselect/reselect cycles
with 170 ms and 150 ms between selection signals. Native
screenshots confirmed the complete reopened card after both cycles.
Physical
pointer transfer and release were outside the scripted coverage.
Two delayed-release runs had one PrintWindow call take 182–217 ms
at the expected second close transition. The warmed control call
took 10 ms at the same wall time with a differently settled popup
state. Calls after the verified close took 7–17 ms during the new
runs and 22 ms in the control. This records a possible transition
cost and does not measure rendered frame duration.

A separate cold fixture used two keyed lookups for the portrait and
description while retaining the normal stat view. It rendered all
Sentinel content and sampled 58–64 FPS at the first open. Its
no-popup and main-only samples were already higher than the cold
control. This comparison did not establish a distinct detail-body
gain from the two lookups, so they were left out of the installation.

### Statue selection and main-popup attribution

A separate 36.4 Steppe comparison on Steam 26901076 observed the
same real statue selection at 1440 × 900 with a 240 FPS cap. With
347 prompts, the native command panel and no tooltip sampled
102–107 FPS. When only SerpUI's statue transport rule was disabled,
the real command panel still appeared, the shared source stayed
at 74 prompts, and the same selected phase sampled 239–240 FPS.

Another control kept the full prompt source and detached only the
native world-prompt projector. With 347 prompts and the real statue
panel, the same phase sampled 238–240 FPS. The complete Sentinel
main card sampled 101–108 FPS against 66–74 in the installed
comparison. This control also suppressed ordinary world-space
markers and served only to attribute the cost.

A main-card control retained the stock title, description, cost and
pin frame with 347 prompts. Removing the supplemental main list
raised this phase to 104–119 FPS, from 66–74 FPS with the list
present. Its absent outcome row prevented a detail open, so the
later samples in this control are not detail measurements.

An attempted numeric projection filter via NumberThreshold rejected
both the wrapped SerpUI position and ordinary on-map X values in
the game. Its performance was measured with native output missing
and was excluded. The exact-position activation variant instead
uses the reserved SerpUI X values to detect whether an ordinary
prompt exists. The mounted world projector has the same subtree,
geometry setters and templates as the original. It stays detached
for SerpUI-only data and releases after a 300 ms delay once the
last ordinary prompt goes away.

In that exact-position comparison, the real statue panel with 347
prompts sampled 216–219 FPS before the main card opened. The complete
main card sampled 83–98 FPS. The full
detail sampled 78–83 FPS on its first opening and 74 FPS on all
three reopen samples. After the first close it sampled 215–219 FPS.
Adding 66 ordinary prompts raised the detector height to one and
activated the old projector. The camera test did not show legible
world labels with either the variant or the original projector.
The initialized projector itself reported 413 items, matching its
source. After retiring those 66 records in place, the source still
held 413 while the inner projector unloaded. The samples in that
unchanged camera view were 91 FPS with the projector loaded and
186 FPS after it was released.

The independent early-container main list drew the full content
but sampled 63–72 FPS. A compact direct main variant using literal
slot keys restored both recast notes, outcome links and the full
detail. It retained 369 prompts because it added directory
markers. Its first main samples were 69–81 FPS. The higher baseline
in that variant's no-popup phase prevented attribution of a clear
main gain from the new list.

### Slot-specific statue main notes

On Steam 26901076, a matched Steppe comparison of 36.5 kept the
same toolbar, statue, source size of 347 prompts and 240 FPS cap.
Sentinel's complete main card sampled 90–97 FPS before the change.
The slot-specific template sampled 172–215 FPS with the title,
two recast notes, favor icons, localized First recast cost hint and
5× Sentinel outcome visible. The selected no-popup phase sampled
227–237 FPS before and 223–228 FPS with the new layout. This is
a layout change with the same prompt transport.

The main renderer selects the physical statue slot once. Each
record tests one slot coordinate before creating its row body.
The generated icon style includes the common live roles and all
static roles that can reach that slot on any catalog page, including
both Valor variants. The tested slot styles have 8–26 roles.
Sentinel's Grid42Button uses 11 instead of the shared 89 roles.
The normal tile and icon-hint templates render those roles.

The complete first detail sampled 121–135 FPS instead of 81–84.
It retained its portrait, description, stat rows, values and
localized icon hint. The second complete detail read 2,345 HP
after the first displayed 1,234. Final deselection returned to
238–240 FPS. In-game FPS readings and synthetic hover events
cover the visible output in these comparisons.

With the alternate HUD at 125%, Dwarven Mine sampled 173–205
FPS in its main card and 138–142 in its complete first detail.
The real navigation tech switched to Archaic More. Returning to
Archaic Main restored the full Dwarven Mine card. The 75/50 favor
notes, 6,000 base gold, 18 m line of sight, description, localized
hints and pin frames were visible after the return. The generator
reproduced the tested presentation XML for 138 powers and 27
languages, with only generation-anchor comments added. The other
generated assets matched the previously installed package hashes.
Physical hover tests were outside this private-desktop comparison.

### Coverage in both mouse HUDs

The equipped layout selects its slot-specific main item template
once for each of the four buttons. Any catalog power can occupy
any of these slots, so their two icon tables are shared across
all powers. The built catalog has 50 main roles and 44 detail
roles. The detail uses exactly the original layout and record
gate with the detail-only icon and hint table. The other statue
details also have slot-specific gates, including the occupied
slot with text-only detail roles. The main and detail exceptions
were checked against all 92 catalog placements on the 20 occupied
statue positions across eight pages. The normal native fallback
is covered by its existing four equipped and 24 statue templates.

A variant also applied the statue's template-level lazy detail
wrapper to the equipped bar. Blood Pact lost its deliberate age
row separation in that game test, and the complete detail sampled
16–17 FPS. The settled candidate keeps the original equipped
detail grids and their width and wrapping bindings. In the matched
Steppe fixture its Blood Pact main sample rose from 91 to 192
FPS, with six complete rows in its detail and the scripted
localized icon hint. Complete detail samples rose from 35–37
to 40–47 FPS. Communal Hearth kept its compact portrait and
complete description and sampled 75–80 instead of 44–49 FPS.
Equipped Sentinel sampled 64–66 instead of 45–50 FPS with the
live HP, armor and attack detail. The warmed statue Sentinel
samples in that pair were 94–104 versus 103–108 FPS. The
Sentinel statue templates and both of its role tables matched
the prior generated XML. The equipped performance changes are
the measured gain for this pass.

The generator built 138 powers and 27 languages with the statue
catalog and 137 powers with the optional catalog absent. The
generated XAML resolved all local SerpUI resources. Runtime,
localized strings and native fallback assets in the combined
build matched the installed package hashes.

At 125% with the alternate HUD, the actual fourth equipped
slot showed Sentinel's main notes with the icon hint and complete
live detail. Blood Pact retained six rows. The real Archaic More
page showed Blood Pact on the statue with both favor notes and the
main icon hint. The return action restored the complete Dwarven
Mine detail and hints. The synthetic events covered view content,
cancel, deselection and reopen. Physical mouse transfer, release
click and the thicker detail frame were outside this fixture.

In an isolated Watering Hole match (seed `29259`), a programmatically
opened instance of the shared tooltip template used the actual HUD
buttons as placement targets and read their `ToolTip` objects. It showed
the native descriptions and updated Bolt and Restoration values while
open. A run with SerpUI alone showed Bolt's native description without
the extra values. A run with a local copy of the active Advanced Tooltips
string file showed its replacement description together with SerpUI's
updated readings. The targeted Win32 pointer message did not open a
tooltip on the separate desktop. Regular physical mouse hover was outside
this test.

On Steam 26901076 / Retold 19.18883, 89 SerpUI XAML overrides were matched
against the installed `game/ui/UI.bar`. Four overrides were rebased onto
the current stock markup to retain the controller idle-banner visibility
rules, the defeated AI diplomacy option, the building placement preview
option, and the badge/title picker layout. A normalized XML comparison
confirmed that these four files differ from stock only in tooltip duration
settings and comments. The mouse Godpower footer and My Mods changes were
preserved. The individual controls were checked statically.

The following notes describe earlier implementations and their probes.

On Steam 23996698 / Retold 19.17020 the four regular god power buttons in both
mouse HUD files bind their tooltip to the button model's `ToolTip`. SerpUI
keeps that binding and marks the four buttons in each mouse layout. Its
`SystemResources/Tooltips.xaml` override retains the stock content presenter
and attaches a base-stats block through the marked button's placement target.
The block covers powers across all playable pantheons. The generated resource
matches a unique stock icon directly and falls back to titles and icon/title
pairs for the current language and English. The `[Live]` matches take
precedence when the model exposes the XS-updated title. When variants share a
title ID and icon, the block identifies the figures as the standard power's
base values. The stock HUD also binds `Cost`, `HasCost` and `PowerCompletion` directly to the
button model. Bindings for live effect stats such as duration or radius were
not confirmed.

Regenerate the production UI resource, labels and XS registration together
using the [SerpUI in-place build](XS_and_Scenarios.md#serpui-live-tooltips-on-standard-random-maps)
with a matching [snapshot](Local_Snapshot.md).

Use the version and Steam build of the refreshed source. The generator reads
the power definitions, referenced actions from `proto.xml`, age IDs and
localization titles. Its output uses mod-specific string IDs for the labels.
German uses translated labels and the other shipped languages use English.
Regeneration updates the numeric values and title matches. After a UI update,
rebase the mouse HUD and shared tooltip overrides against their stock XAML. Other
gameplay mods can change the live game values independently of the snapshot.

The archive bindings, generated files and override wiring were checked
statically. In-game verification needs fresh sessions with SerpUI alone in
both mouse layouts. Check Restoration and Bolt in German and English, move a
Greek power to a different slot, and check a non-Greek power. A temporary
`stringmods.txt` overriding `STR_POWER_RESTORATION_LR` should change the
description in the same tooltip. Check the game log for missing resources
or binding errors, and confirm the hover duration and the button's cast
behavior.

In a 19.17020 skirmish test, Restoration showed the stock tooltip without the
extra values. The user also reported the usual hover duration for that button.
The startup and match logs listed SerpUI as enabled. The local profile's SerpUI
junction pointed to the current workspace package, and the logged startup
followed the last write to the generated dictionary. These observations confirm
mod registration. Whether the mouse HUD used SerpUI's XAML is still open.

In a subsequent 19.17020 skirmish, the user saw the age-button text
`SerpUI HUD Load Test` from a physical profile copy. The log listed both
packages as enabled. The physical copy had priority 65 and the original
junction package had priority 66. Both copied mouse HUD files differed from
the originals only by the age-button marker, and the generated stats
dictionary had the same hash. This confirms that the physical copy supplied
the mouse HUD in that session. Junction behavior, hover duration and the
display of god power stats require separate checks.

With the physical copy loaded, Bolt and Restoration showed no tooltip in the
user's next check. That version replaced the button's tooltip binding with an
explicit `ToolTip` and an enablement filter. The revised version restores the
stock binding and adds the optional block to the shared template. The user
subsequently confirmed that Restoration kept its stock description and showed
the four generated values in the physical copy. A second screenshot of
Restoration confirmed the follow-up layout's left-aligned grid and shared
value column in game.

**Tooltip stall, 19.17020 / Steam 23996698.** A manual Watering Hole
skirmish (seed `29259`) with XSBridge, Fast Mythic Age, Choose Any GodPower
and SerpUI reproduced a stall when opening a god power tooltip. The
window stopped responding for about 20 seconds and then recovered. A
local minidump taken during the stall showed the main thread in the
Retold executable. The retail image provided no function names for the
relevant stack frames. The cause remains open.

A background run on the same map and seed used a temporary copy of
SerpUI with the same three companion mods. After a test rule granted
Bolt and Restoration, a timed XAML storyboard opened a test `Popup`
bound to the first power button's `ToolTip` and to the production
`SerpUIGodPowerDetails` template. A game capture showed Bolt's stock
description and the generated base values. Over 44 seconds of observation,
the game window stayed responsive and the simulation advanced by 43,052 ms.
This verifies rendering of the footer in that popup.

A separate mouse-free test opened the native `ToolTip` with `IsOpen="True"`.
A test-only style trigger forced the stock SerpUI footer into the tooltip.
The explicit test binding did not display the power title or rollover in that
window. Even with this empty content, the original 2,765-trigger footer caused
about 20 seconds of unresponsiveness. The simulation advanced 8,072 ms in a
33-second observation. Two controls used the same map, seed, mods and tooltip
opening. Both stayed responsive: the compact 532-trigger dictionary advanced
28,788 ms in 29 seconds, and the tooltip with no footer advanced 27,989 ms in
29 seconds. An additional render check found that the icon-only lookup missed
Bolt because its button model did not expose a URI in this test.

The updated lookup evaluates 357 shared rules and at most 212 rules in the
selected language template. It retains all 241 content templates and 137 live
title matches without activating every language's title bindings together.
The final background test opened the native tooltip and rendered both Bolt
and Restoration through timed test popups using the same footer dictionary.
The screenshot showed the stock descriptions and both sets of base values.
The window stayed responsive and the simulation advanced 28,526 ms in 29
seconds. The regular mouse-hover event and the other language layouts were
outside this test.

**Internal power identity, 19.17020 / Steam 23996698.** Read-only inspection
of `AoMRT_s.exe` with Cutter's Rizin tools found the HUD model name
`AthensMGSGodAbilityButtonViewModel`. The `GodPowerID` string in the binary
appears next to `GodPowersClicks`, `GodPowersUsed`, and `AgeTime` in the
statistics data. The string alone does not establish a bindable HUD property.
In Watering Hole (seed `29259`), a mouse-free XAML test for Bolt and Restoration
resolved the button's `Title`. The tested identity paths, including `GodPowerID`,
`PowerID`, `Id`, and `InternalName`, fell back to the missing-binding marker.

An XSBridge test module used `trGodPowerRedefine()` before granting Bolt and
after granting Restoration. `ToolTip.Description` exposed each replacement
name with its hotkey and the replacement rollover, as one field. The button's
`Title` retained the stock localized title. Tested tooltip ID fields and string
indexers did not resolve. A hidden `ListBox` with `SelectedValuePath="Tag"`
selected the correct XAML `DataTemplate` for each stock title through
`SelectedItem.Content`, with no per-power `DataTrigger` in the probe. This
confirms declarative template selection given a bindable key. It still used
localized titles, and its performance at catalog size was not measured.

A separate probe sent the internal ID and name for each slot through
`trSetUniqueCounterDisplay()`. XAML read `132 | Bolt` and `135 | Restoration`
via `TimerPanel.Timers[].DisplayText` with XSBridge, Fast Mythic Age, and
Choose Any GodPower active. The counter name passed to XS was unavailable
through the tested timer properties. Selecting by `Name` returned no timer.
This establishes a text channel separate from the stock tooltip. The probe
did not establish a stable slot-to-counter binding in a mixed timer list.

**Stock title collisions, static check on 19.17020.** Grouping the localized
display names of the god powers referenced by `powers.xml` found 24 duplicate
groups in English and 24 in German, counting only records with a translated
display name. Each duplicate group included powers that also shared the same
icon. `Bolt` and `AOTGBolt` share the title ID, rollover ID, and icon. The AoTG
variant targets villagers and has no recast cost configured in its record.
`Restoration` and `RepairPillarSPC` share those same presentation fields for
Restoration. Their configured radius and active time are 25 m and 6 s versus
5 m and 20 s respectively. The fallback footer labels its figures as standard
power values when the visible identity is shared.

**Slot identity via HUD counters, game tested on 19.17020.** An isolated
Watering Hole skirmish (seed `29259`) used XSBridge, a temporary SerpUI
variant, a separate XSBridge consumer that created unrelated counters,
Fast Mythic Age, and Choose Any GodPower. XS published an exact text key
containing a SerpUI namespace, the slot and the runtime ID. A keyed
XAML list displayed distinct templates for `Bolt` (132) and `AOTGBolt`
(206) while a foreign timer was visible. The test left transport counters
visible to the engine and hid only their matching rows in the normal timer
layout. Using `trCounterSetVisibility(false)` cleared the bindable display
text in a separate trial.

`TimerPanel.Timers.Count` stayed at three entries after the test granted
`Restoration` (135) and `RepairPillarSPC` (285) in the two remaining slots.
Neither new counter was available in XAML, and `trCounterSetManualString()`
returned false for both names after attempted creation. The original two
transport counters and the first foreign timer remained in the list. This
confirms ID-based selection where a counter is available and rules out one
counter per slot as a reliable replacement in this tested HUD. The test
packages were removed and the production mods were not modified.

**Invisible title marker, game tested on 19.17020.** A temporary Greek
`.godpowers.XMB` override changed only `Bolt` to use a private `displaynameid`.
Its English test string was the stock title plus U+200B. `AOTGBolt` remained
the control with the original title ID. Both displayed as `Bolt` in the UI.
The marked button stopped matching the plain title in the lookup. It also
failed to select the marked template with an XML character reference, a
literal U+200B, or a key obtained through `core:LocString` from the same
private string ID. The raw title encoding was not verified. These trials
did not establish a reliable XAML key. Attempts with a Unicode name passed
to XS did not complete visual capture. The earlier ASCII XS probe proved
replacement in the tooltip description with the button title unchanged.

## Sound

Trace a ProtoUnit's `soundsetfile` to its action-to-soundset mapping. The
observed `Sound.bar` contains XMB definitions and a sound manifest. FMOD banks
are loose files under `game/sound/banks/Desktop/`. The localized German BAR
contains a separate manifest. Keep loose sound files, event/bank resources
and Scenario Editor sound references distinct. CryBar's sound instructions
include loose-file and custom soundset examples. Verify the actual event or
path, language, and runtime before reusing an older override example.
[CryBar sound examples](https://github.com/CryShana/CryBarEditor/blob/main/Documentation/Modding.md#working-with-sounds)

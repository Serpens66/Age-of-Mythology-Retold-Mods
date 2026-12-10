# XS, maps, AI and scenarios

Start with the shipped `BANG_Documentation/XS documentation` manuals for
syntax, rules, coding standards and debugging. Extract the official VS Code
extension from `vscodeextensionretail.7z` and install its VSIX from the editor's
Extensions menu if using VS Code. Open `doxygen_retail/index.html` to check
types, arguments and available comments. Use the shipped scripts to establish
which runtime and entry point the code belongs to. [Source map](Sources.md#shipped-sources)

## Choose the runtime

| Work | Starting point | API and test setup |
| --- | --- | --- |
| Scenario and trigger code | Scenario Editor and its Trigger guide. Follow the scenario's existing script or trigger entry point. | XS, TR and KB syscalls. Use `debugTriggers`, `enableTriggerEcho` and `generateTRConstants`. Test in editor playtest and the intended scenario launch path. |
| Random map | Installed `game/random_maps/air.xs` and `air.xml` are a paired example. Inspect `game/random_maps/lib/` for shared code. Package custom files under the mod's `game/random_maps/`. | XS, RM and KB syscalls. Use `debugRandomMaps` and `generateRMConstants`. Reproduce a failure with its seed, then test different seeds, player counts and map sizes. |
| Skirmish AI | Installed `game/ai/chairon.xs` and `game/ai/personalities/`. Follow the shipped AI guide for the entry point and personality registration. | XS, AI and KB syscalls. Use the documented `aiDebug` setting for debug tools and `generateAIConstants` where needed. Test as a controlled AI slot and inspect plans and logs. |

[Developer random-map walkthrough](https://liamappelbe.medium.com/aomr-random-map-scripting-fbe62b60f46a) ·
[Community XS examples](https://github.com/CryShana/CryBarEditor/blob/main/Documentation/XSScriptingReference.md)

Keep local debug settings in profile `config/user.cfg` and bindings in
`config/user.con`. The shipped XS debugger guide documents the default
`Alt+Shift+D` binding, runtime switching, breakpoints, call stack and variable
inspection. The RM guide covers same-seed and new-seed reloads. The documented
constant output is under `%USERPROFILE%\Games\Age of Mythology Retold\temp\Logs`.
Regenerate constants when testing the installed build or a modded database.
The workspace `MythTRConstants.txt` is dated 2025-10-15 and is a historical
symbol index.

## Find and validate a syscall

- Read the declaration and function comments in the relevant retail page.
  Shared XS and KB pages supplement the runtime-specific TR, RM and AI pages.
  Keep selection, unit IDs, ProtoUnit IDs and the current player context
  distinct. The local research-all-techs snippet illustrates the relationship
  between `xsSetContextPlayer(int playerID)`, the
  `kbTechTreeGetAllObtainableTechnologies(bool needAliveResearcher)` query, and
  `trTechSetStatus(int playerID, int techID, int status)`. Those signatures
  are present in retail. The broad state-changing snippet remains an example
  to verify in an isolated scenario.
- Use the [older/retail comparison](XS_Reference_Differences.md) for additional
  leads. The old snapshot exposes console and UI pages absent from retail.
  For example, the older page lists `uiTransformSelectedUnit`, while local
  command experiments reported a button that did nothing. A name in an old
  console list does not establish that it can be called from a ProtoUnit
  command, hotkey or XS runtime. Test the exact context separately.
- Check current release notes where an API is absent or ambiguous. For example,
  the current retail Doxygen lists `trBoxFormationSpacing(float minUnitRadius)`,
  and the 19.16313 notes describe its use in the editor's Box Formation trigger.
  [Official 19.16313 notes](https://www.ageofempires.com/?p=136228)

### Trigger editor data selectors

On 19.18883, the Trigger editor and the DataEffect and Trigger parsers
recognize the ProtoAction flag names listed in the official modding notes,
including the conditional transform flags, `WorkOnAbductedUnits` and
`MaintainAllowOverPopCap`. `WorkOnAbductedUnits` resolves to its own flag
when used in a DataEffect or Trigger. The OnHitEffect selector includes
effects such as Throw, Push, Pull, Chaos, SelfModify, ProgShading, ShadingFade,
TreeFlatten, AnimOverride, Shading, Exile, Root, Flee, Infect, SelfStealth,
KillReward, Sleep and InstantKillablePercentChance. The freeze
selector includes Acid and Sand. The Modify Types selector uses the
`FavorDeathReward` spelling. These are documented editor and parser
behaviors. Check the installed data and run the actual trigger when using
one of these values in a scenario.
[Official 19.18883 notes](https://www.ageofempires.com/news/age-of-mythology-retold-update-19-18883/)

## Scenario workflow

Keep the scenario's dependencies with the local package, test its intended
start and save/load paths, and verify player ownership and trigger context.
When the target is multiplayer, check transfer and whether every player needs
the mod's additional files. A scenario transferring successfully establishes
that scenario's behavior only. The 19.16313 notes document improvements to
large map transfer and editable human/AI slot states in custom lobbies.
The local note about very deep terrain deleting projectiles remains open for
the current build. [Official scenario and editor notes](https://www.ageofempires.com/?p=136228)

The Scenario Editor previews walls in the color of their intended owner
and displays the `Immoveable` state in Object Info. When designing an
objective around relic transport, flying units that can garrison use
the current relic-drop handling. The Living Poseidon campaign statue
has Divine Immunity. Use the same Civilization and Major God mods that
were active when creating a dependent scenario or save.
[Official 19.18883 notes](https://www.ageofempires.com/news/age-of-mythology-retold-update-19-18883/)

## Live god power values

The retired SerpUI Live Probe was an isolated two-player skirmish map for
Retold 19.17020 / Steam 23996698. Its Greek power XMB fixture set
Restoration's radius to 37 m and active time to 9 s. The current
[SerpUI acceptance build](#automated-single-player-acceptance) uses the
same fixture on a stock random map. The original probe used the shipped
`rmTriggerAddScriptLine()` pattern to add trigger code. The trigger displays
the radius, reads BoltStrike damage and Restoration costs before and after
player-specific changes, and times Restoration after a cast using
`kbGodPowerCheckActive()`. It sends the measurements to both HUD counters
and chat.

The same session tests three `trGodPowerRedefine()` payloads. Restoration
receives generated text containing the queried radius, Bolt receives fixed
plain text and Pestilence receives a localized string ID. Cease Fire keeps
its stock tooltip as a comparison. The map XML and XMB edits were checked
statically. The game log records the custom map entering single-player
skirmish, and the generated `trigtemp.xs` contains all three payloads.

The 19.17020 skirmish screenshots show Restoration's modified **37 m** in
both the counter and the ordinary hover tooltip. Pestilence stayed at **50 m**
in the radius query. BoltStrike's divine action damage changed from **10,000**
to **4,321** after the trigger changed that action for player 1. The queried
base recast cost was **73** after the change, while the current-cost query
returned **0** before and after it. This setup did not confirm a change in
the current cost of a paid cast.

`trGodPowerRedefine()` displayed both the generated radius text and the
fixed text. It displayed the supplied stock name IDs and the custom rollover
ID literally. Cease Fire retained its original text. This confirms runtime
text replacement in a skirmish whose map supplies the trigger. A supported
entry point independent of the selected map remains unverified. The first
probe set Restoration's charges to zero, which prevented casting in the
user's session. The revised probe keeps the two initial charges and tries a
scripted cast if no manual cast was detected. It reports either the measured
active time or a timeout. The scripted-cast path also reports charges after
the grant, before the tooltip update and at the cast attempt, plus the
cooldown status. The first scripted-cast revision failed XS compilation
at `trigtemp.xs:103` on 19.17020. The timeout condition compared an inline
subtraction inside a compound condition. The next revision computes the
deadline at the cast attempt and compares the two timestamps directly.
In the next skirmish, the corrected rule ran. The screenshot showed
Restoration charges of **2 / 2 / 2** across grant, cost change and tooltip
update, no cooldown at the scripted attempt, and the game's own cast
notification. A subsequent screenshot showed an observed active interval
of **9,100 ms** for the test definition's **9 s** active time. The rule
measures the interval between samples of `kbGodPowerCheckActive()` using
`xsGetTimeMS()`. The result establishes an after-cast measurement in this
setup. The 100 ms difference is consistent with polling granularity, but
the test did not isolate its cause.

### SerpUI live tooltips on standard random maps

The original **SerpUI** package ships the trigger and registration.
The separate [XSBridge mod](../XSBridge/README.md)
supplies the map hook for Retold 19.18883 / Steam 26901076 and calls registered
modules between `generate()` and `postGenerate()`. Registration uses
`rmTriggerAddScriptLine()` so stock scripts can keep their generated trigger
lines. Ghost Lake and 39 other installed map scripts
include the library directly. `land_unknown.xs` includes it indirectly.
See [map coverage](#map-coverage-and-mode-selection) for additional probes.

#### Choose Any GodPower statue

The optional statue preview uses the native research tooltip for each
button and renders player-specific values underneath. XS reads the
statue page marker and publishes the slots on that page once per game
second while the local statue is selected. Pages and grant powers are
generated from the selection technologies in Choose Any GodPower.
That mod can run by itself. Without SerpUI, XSBridge or a recognized
page marker, the statue uses the normal research tooltips.

Retold's documented tech functions can read the rollover and replace
the icon, but expose no way to set arbitrary live rollover text on a
research command. On Steam 26901076, the command button probe did not
expose a tech key or a URI for its image object. The page marker and
grid coordinates give the preview a key independent of language.

In the Watering Hole single-player probe (seed 29259), Bolt remained
unowned while the open research tooltip updated from 10,000 to 4,321
damage. Its cost query returned `-1` before the grant, so the preview
showed the authored first-recast cost as a base value. The same grid
position displayed Deconstruction, Blood Pact and Valor as the test
changed pages and age. Valor showed the non-Atlantean variant's modifiers
for Zeus and the stock Valor record after a Kronos player was initialized.
The test opened the existing tooltip template
programmatically with its own HUD placement target. Physical mouse
hover and multiplayer were outside the probe.
Choose Any GodPower also reached a normal single-player match as the
only active mod in a separate run.

#### Updating the generated tooltip data

Enable **SerpUI** and **XSBridge**. Close Retold and double-click
[`updatefiles.bat`](../SerpUI/updatefiles.bat) in the SerpUI folder to regenerate
the tooltip files from the installed Steam game. The updater discovers the
Steam library, exports the Godpower definitions and all language tables
from `Data.bar`, and updates the working copy. It can download a
checksum-checked copy of CryBar CLI into the local tool cache on first use.
To build a separate installable package, run:

```powershell
./SerpUI/updatefiles.bat -OutputRoot 'D:/path/to/SerpUI-Package'
```

The separate package contains the game payload and metadata. The batch
file and build scripts stay in the source checkout. For **SerpUI Live Test**,
invoke `Build-SerpUILive.ps1` with the matching snapshot and
`-OutputRoot '<new package directory>' -Acceptance`. That build carries the reviewed
37 m / 9 s Restoration fixture. About eight game seconds after player 1
has Bolt and Restoration, its trigger assigns 4,321 divine Bolt damage
and 73 base recast cost for Restoration to player 1. It displays a HUD
counter once those changes are applied. The production package contains
neither the fixture nor the test mutations.

The catalog is generated from the `.godpowers` files included by
`powers.xml`. It includes 137 records with a stock icon, title, and rollover
in the English string table on 19.18883. This covers the seven pantheons
and visible shared, campaign and Arena of the Gods definitions. Internal
records without a stock tooltip, including the Vibrant Land passive, are
outside the display catalog.

#### Unit modifiers and attack targets

The tooltip generator reads supported `unitmodify` fields and operations
from every catalogued power. It groups unconditional effects together and
puts age-specific effects on the same row for each age. On Steam 26901076,
this includes Blood Pact's speed, build rate, model scale, death reward,
and age-specific gather rate, damage and maximum HP. The same mapping
handles Solar Shield's shield and healing effects with their exclusions,
Tailwind, New Moon, and the optional Valor variant. These are authored
power modifiers, so their rows carry the base-value label.

For a power's unambiguous `strikeproto` or `attackproto` `HandAttack`, the
generator reads target multipliers alongside the existing damage fields.
It uses the target names and class icons from `unit_type_data.xml`. More
specific target types retain their scope, including the non-Titan variant
of MythUnit. A static fixture changed Blood Pact's Heroic gather multiplier
and added both myth-unit targets to Bolt's strike. Both changes appeared in
the generated rows. The four damage types use the stock attack icons in
both the live and base-value display paths.

A programmatically opened HUD popup on Watering Hole rendered all five
Blood Pact ages and Bolt's divine damage and Titan marker on Steam 26901076.
An earlier render cut the long Blood Pact text at 1023 UTF-16 code units,
although the save retained the full string. Repeated icons in age tables
now appear once per stat type, with the text labels on every age row.

#### Spawned objects and timing phases

The HUD and statue publish the same outcome groups. Each group has a summary,
a portrait record, stat lines and, when available, the long rollover string used
by the stock unit tooltip. The publisher marks the HUD or statue slot in
the prompt's world X/Z coordinates and packs the outcome index and record
type into Y. Separate X/Z markers identify the active statue research page and
the slots that offer a Godpower. The command panel uses those markers to route
its single research tooltip. The UI matches both keys, so another slot cannot supply
the portrait or stats. Separate stat records keep individual rich-text
strings below the observed 1023 UTF-16 code-unit limit. The preview shows
the local player's current age variant for age-dependent spawns and separate
terrain alternatives where the power provides `waterprotoid`.

Maximum HP, armor, speed, sight, initial lifespan, regular per-hit damage,
attack interval, range, area, and physical projectile count use the
appropriate player-specific XS getters where a field exists. The card marks
target multipliers, authored volley display overrides and other configured
values as base values. Unlimited supplies use the stock `UnlimitedSupply`
flag to replace internal resource quantities with an unlimited-supply label.

A Watering Hole test on 19.18883 rendered both Plague of Serpents variants
and their long rollover strings before casting. Runtime changes to the land
Serpent appeared in the open tooltip without affecting the water variant.
A selected Serpent created from the same player-specific ProtoUnit for the
control had 137 maximum HP, 37/29/57% armor, 4 speed, 17 hack damage, a 1.9 s
attack interval and 1.5 m range. Those figures matched the preview. The
control was created expressly for comparison after the cast attempt, so this
test establishes the stat match and preview, not the cast's spawn placement.

SerpUI reads spawned objects from the installed `.godpowers`, `proto.xml`
and `aotg_proto.xml`, and reads regular attacks with their `.tactics` defaults
on 19.18883. Static generation produced spawn lines for
52 of the 138 catalog entries across 27 language tables, including the
optional Valor variant in the catalog total. The HUD and statue use the
same generated lines, with localized unit names and a base-value label.
The unit tooltip in the shipped `SystemResources/Tooltips.xaml` requires an
`AthensProtoUnitViewModel`. A search of the shipped UI XAML found no binding
that resolves this model from a ProtoUnit ID in either Godpower view. SerpUI
uses the stock `stat_hp.png` and `stat_speed.png` assets for those figures.

Vision creates `VisionRevealer` and the visual effect `VFXVision`. The
revealer has 10 m of initial line of sight and an `AutoLOS` cap of 60 m.
Solar Shield's age modifiers target `MaxShieldPoints`. Eclipse's authored
values are 6 s of buildup, 49 s of active time and 3 s of fade-out. In the
Steam 26901076 single-player Watering Hole test with SerpUI, XSBridge and
Choose Any GodPower, the Minotaur damage bonus ended about 55.1 s after
casting. The `kbGodPowerCheckActive` interval lasted about 58.1 s. The
Eclipse tooltip derives its 55 s bonus duration from buildup plus the
active phase and shows the fade-out separately. A follow-up recorded a
34.05 s active-flag interval for Fimbulwinter, whose three authored phases
are 6 s, 25 s and 3 s.

In the same test, `kbPlayerGetProtoStatFloat` read player-specific ProtoUnit
changes before casting or selecting Sentinel. Sentinel HP changed from 250 to
1234, the Vision revealer's initial line of sight from 10 m to 17 m and the
first Gullinbursti variant's speed from 6.5 to 7. A second player's values were
unchanged. The HUD and statue resolve hit points, ProtoUnit sight, movement
speed, and initial lifespan for the viewing player whenever the catalog has
the corresponding field. The values refresh on the existing one-second
cycle. Counts, Vision's `AutoLOS` cap, other authored fields and unavailable
runtime readings carry an inline base-value label. The original base-only
strings also serve as a fallback if a localized live template is unavailable.
The generator splits localized rows into text prefixes and tails. XS appends
each queried value directly. In the 19.18883 fixture, applying several inserts
through `trFormatString` repeated the final argument and left the double-digit
placeholders unresolved.

A follow-up on the same build and map saved the statue's Sentinel preview
before the player owned the power or any sentinels. The preview contained
five sentinels, 250 HP and 26 m of sight. Switching to the next statue page
cleared the old slot's supplement. A programmatically opened popup using the
actual statue research and HUD button models rendered the vanilla red HP
icon on the Sentinel row in both views. Saved HUD prompts also contained
the four Gullinbursti variants and both Tartarian Gate spawn rows. The
Vision and Solar Shield lines were checked in the generated strings.
Physical hover was outside these tests.

A later Watering Hole test with the live resolver kept both native Sentinel
popups open through changes from 250 to 1234 and then 2345 HP. The first
statue update occurred with zero charges and zero spawned sentinels. The
same save recorded Vision at 17 m initial sight with a 60 m authored cap,
Archaic Gullinbursti at 543 HP and 63 s of initial lifespan, and Tartarian
Spawn at 8.25 movement speed. Player 2's readings stayed at their original
values. The test used the programmatically opened native HUD and statue
tooltips, Steam 26901076, XSBridge, Choose Any GodPower and a test copy of
the SerpUI payload.

#### Runtime notes and prior verification

The 19.18883 build regenerated the same catalog, ProtoUnit carriers and
additional strings across all 27 languages. The Greek power XMB used by
the acceptance fixture retained the same SHA-256. A Watering Hole
single-player smoke test (seed `29259`) on Steam 26901076 showed Bolt
damage of 4,321 and Restoration's 73-favor base recast cost after the
test consumer changed them. The tooltip markup was opened programmatically.
The save contained both HUD prompt values and the independent XSBridge
example's runtime marker.

The live rule examines the four slots of each human player in ascending
player order. It reads first-recast base favor cost, authored effect radius
where an appropriate field exists, and damage per hit on referenced
HandAttack actions with a verified damage type. It samples runtime active
flags every 100 ms for powers with a configured active time above the shared
three-second default. The last observed active interval appears after the
power deactivates. Configured time is a snapshot value and can differ from
the lifetime of a created unit or the duration of a separate effect.

The rule samples the values once per game second and publishes the local
player's four slots as named entries in `WorldSpacePrompts.Prompts`. Each
entry uses an off-map coordinate to identify its slot. Both mouse layouts
append that entry's text to the stock tooltip. The normal world-prompt layout
hides entries at the reserved Z coordinate. This leaves other prompts and
HUD timers available. The source of the stock title and description is the
game's own tooltip model. Unplaceable ProtoUnit records resolve the added
labels and generated base values through `stringmods.txt`. The two tooltip
layouts use the same compact list. Values from installed definitions carry
an inline base-value suffix, including when a live query falls back to
that data. Regenerate base
values after balance updates. Custom labels are German in the German table
and English in the other tables. Without an active map hook there are no
supplemental entries. Use acceptance packages only in isolated tests.

On Watering Hole (seed `29259`, Steam 23996698), the earlier
`trGodPowerRedefine()` implementation saved the updated 4,321 Bolt damage.
A newly opened popup reading the HUD button's `ToolTip.Description` still
showed 10,000. Locking and flashing the slot failed to refresh the text.
Replacing the slot with Pestilence and then putting Bolt back exposed 4,321.
The new approach uses a separate observable collection and leaves the
equipped power and its state alone.

On the same map, a mouse-free fixture opened the production tooltip markup
and left it open across two changes. Bolt displayed 10,000, then 4,321,
then 6,789. Restoration displayed 125 and then 73 favor. Both stock
descriptions, a separate world prompt, and a separate HUD timer were
present in the fixture. The test read all four SerpUI prompt records
before and after loading the quicksave. Two powers changed positions when
the game rebuilt the slots, and their prompt records followed. The
Restoration popup still showed 73 favor after loading. The fixture did not
open the tooltip through physical mouse hover.

In the previous implementation on Steam 23996698, a clean Ghost Lake run with SerpUI and
XSBridge 2.0.0 confirmed the native Bolt rollover in the save. It contained
10,000 live divine damage and a 55-favor base recast cost. No diagnostic
package or test mutations were loaded.

The map library round trip, decoded trigger lines, fixture isolation, and
XAML template references were checked statically against 19.17020. A mock
run of the live rule checked separate player values, repeated updates,
duration sampling, invalid data and slot replacement.

#### Automated single-player acceptance

For new runs, follow the
[in-place mod test procedure](../AutomatisierungTest.md#prepare-a-test-without-moving-installed-mods)
and use [Invoke-AomInGameTest.ps1](../Tools/Invoke-AomInGameTest.ps1)
with the registered paths of the acceptance packages. Build SerpUI Live
Test with `-Acceptance -Automation`, install the separate XSBridge mod,
and install the [example consumer](../XSBridge/Example).
Use `-CaptureQuickSave` and run the save verifier with
`-AutoExample Present`. In a second run with XSBridge and SerpUI Live Test
enabled, use `-AutoExample Absent`. Keep the installed packages in place.

The test uses the standard `ghost_lake.xs` map and seed 12345. The
`-Acceptance -Automation` package grants the test powers and invokes
Restoration at player 1's starting position after capturing the pre-cast
values. The test runner archives `MythLog.txt`, a replay, and a quicksave.
[The save verifier](../Tools/Test-SerpUILiveSave.ps1) checks the XS report,
the text of each persisted SerpUI HUD prompt, and the independent example
module's runtime marker. A capture of the HUD is needed to verify rendering.

The earlier native-rollover catalog coverage run granted each entry in batches of four and
compared the published entries with the snapshot manifest. On Ghost Lake,
all 137 displayable powers passed the ownership, publication, and native
serialized rollover text checks. The focused run exercised casting and
numeric changes for selected powers.

The earlier native-rollover focused run checked persistence and updates after a real reload.
On Ghost Lake, F9 and Enter loaded the exact archived quicksave. The second
capture preserved Restoration's measured time and recorded Bolt damage
changing from 4,321 to 6,789 after the reload.

On Steam 23996698 / Retold 19.17020, Ghost Lake reported player 1's Bolt
damage changing from 10,000 to 4,321 while player 2 retained 10,000.
Restoration reported a 37 m radius, base recast cost of 73 favor, two
charges before the scripted cast, and 9,000–9,100 ms observed active time.
Pestilence reported a 50 m radius. The standalone production package
also ran on standard Oasis (seed 12345). Its save contained the native
Bolt rollover with 10,000 divine damage and a base recast cost of 55 favor.
It loaded with the stock gameplay data CRC `0x8BE2B874`.

The background desktop runs captured the rendered HUD with Retold's own
screenshot command. A targeted pointer message did not open the hover
tooltip. Private multiplayer has no game test for this catalog.

#### Manual acceptance sessions

1. Enable **XSBridge** built for **SerpUI Live Test** and enable
   **SerpUI Live Test**. Start a standard single-player
   **Ghost Lake** skirmish as Zeus. Check Bolt and choose Athena for
   Restoration. Verify the map and registration in `MythLog.txt` and
   `trigtemp.xs`. Verify 37 m, player 1 damage 4,321 and recast base cost 73
   after the acceptance counter appears. The original corresponding basis
   rows should be absent from the live templates. The heal rate and idle
   multiplier remain visible as basis values.
2. Save before the first Restoration cast, cast it and check the measured
   duration. Reload the save during the same game session, hover immediately,
   then cast and check that the measured value updates again. Check a
   different power such as Bronze after a later age-up for the basis template.
3. Use the same build and mod order on two clients in a private Ghost Lake
   game. Both play Zeus and choose Athena. Check player 1's 4,321 Bolt
   damage and 73 recast base cost against player 2's unaffected values,
   then cast on both clients and continue play. Record game logs and any
   synchronization or missing-mod messages. If replay compatibility is
   needed, open that replay with the same build and mod order. Record
   replay playback separately from multiplayer itself.

### Overriding lobby World Twists

**Official and statically checked on Retold 19.18883 / Steam 26901076.**
The 19.16313 release notes document a fixed lobby list and support for changing
the effects of existing Twists. In the installed `UI.bar`,
`Content/Pregame/LobbyResources.xaml` binds the dropdown to
`WorldTwistSelections` and `SelectedWorldTwist`. The menu offers no Twists,
one specific Twist, or a random selection of one to three. A new effect record
or XAML control has no verified route to register another selectable Twist or
pass a custom value such as a slider's building HP multiplier into the match.
The map XML attribute `disableRandomWorldTwistTypes` excludes existing Twists
from random selection on that map. [Official 19.16313 notes](https://www.ageofempires.com/news/age-of-mythology-retold-update-19-16313/)

| What to replace | Capabilities and shipped examples |
| --- | --- |
| **Effects of a technology the Twist already activates** | In `game/data/trigger/aotg/minor_wt.xs`, `aotgMinorHel` activates `AOTGHelMinorWT` for humans and AI, excluding Gaia. The tech in `game/data/gameplay/aotg_techtree.techtree` already modifies myth-unit HP, training time and Favor cost. A building HP preset could replace those effects with a `Hitpoints` effect targeting `Building` and reuse the stock XS rule. |
| **XS behavior of an existing Twist** | In `game/data/gameplay/aotg_effects.xml`, `HelMinorWT` references `aotgMinorHel` through `<xsrule>`. A loaded rule can activate one or more technologies by ID, choose recipients, and set a World Twist HUD counter. Aphrodite's stock rule also starts a countdown and enables `doubleVillagers`, which creates units after 600 seconds. The stock `aotg/seasons.xs` enables a recurring phase loop. These are examples of one-shot, delayed and ongoing behavior. |

**Custom XS entry point.** `<xsrule>` selects a rule by name from the compiled
trigger script. A candidate for starting SerpUI's live tooltip rules without
XSBridge is to override `game/data/trigger/aotg/minor_wt.xs` with a stock-based
copy that includes SerpUI's separate script and enables its refresh rules
when the chosen Twist fires. The current refresh rules are active on load and
would need to start inactive for this use. This route would leave the random-map
core intact and still require a whole-file override in the World Twist script
tree. See the [Arena startup probe](#arena-of-the-gods-story-startup) for the
observed trigger loading behavior.

**Open on 19.18883.** The building HP and SerpUI examples are proposals.
Verify which override the skirmish loader accepts with the same map and seed,
first with World Twists off and then with the repurposed entry selected. Check
the intended effect on host and guest in a private match. A shared definition
or script can also affect Arena of the Gods or a match that rolls the replaced
Twist randomly. Check those paths when the override is shared.

### Sharing a random-map trigger entry point between mods

The original SerpUI Live builder replaced `game/random_maps/lib2/rm_core.xs`.
XSBridge now owns that override. A second full override of
the resource competes with it in the mod
priority order. An independently named map, script library, or additive
gameplay change does not cause this particular path collision. A custom map
participates if it uses the shared library or explicitly calls the same
registration entry point. [Retold mod priority](https://support.ageofempires.com/hc/en-us/articles/29922620916756-What-does-the-mod-Priority-represent-Myth-Retold)

#### Available loading mechanisms

- The retail random-map reference documents `rmTriggerAddScriptLine()` and
  `rmTriggerAddScriptInclude(file)`. Both require running RM code. The latter
  resolves a named file relative to the trigger folder. A June 2026 report
  for build 606137R found that mixing the two calls dropped inline lines.
  The reporter used an include emitted through `rmTriggerAddScriptLine()`
  as a workaround. Keep the existing inline path for the first shared
  implementation and verify the include variant independently. [Original reproduction](https://forums.ageofempires.com/t/rmtriggeraddscriptinclude-is-incompatible-with-using-rmtriggeraddscriptline/287253)
- The stock `data/trigger` archive contains named mode and campaign
  libraries. The readable `trigger_data.xml` defines editor conditions and
  effects. These are explicit trigger consumers. The exported retail
  interfaces and stock files examined for 19.17020 did not establish a
  general start-of-match trigger hook or enumeration of enabled mods and
  their script files from XS.
- Scenario authors can wire in a trigger script explicitly. AI scripts
  belong to the AI execution context and are unsuitable as the general
  entry point for a human player's trigger code. Noesis XAML can display
  data exposed by the engine's view model. The checked stock God Power
  tooltip bindings expose no generic XS loading path. The documented
  `ActivePowerRolloverID` selects a string for an active power. [Retold 19.12998 patch notes](https://www.ageofempires.com/news/age-of-mythology-retold-update-19-12998/)

#### Shared entry point

A single-player probe on Ghost Lake, seed 12345, used Steam build
23996698 / Retold 19.17020. The enabled packages were XS Bridge Probe,
XS Module Alpha Probe, and XS Module Beta Probe. The bridge supplied one
`rm_core.xs` override and an explicit registry. Each other package supplied
only its own RM adapter at a unique path. Both rules wrote a runtime result
at 3,005 ms in the same captured save. The gameplay data CRC matched the
stock value `0x8BE2B874`. This verifies cross-package registration through
one core override. It does not verify automatic discovery, removal of a
registered package, or multiplayer.

The implemented bridge subsequently discovered SerpUI Live Test and XS
Bridge Example from a staged profile and ran both on Ghost Lake with the
same build and seed. The example recorded its marker at 3,000 ms. The
captured quicksaves verified SerpUI's Restoration active time of 9,100 ms
and Bolt damage updating from 4,321 to 6,789 after reload. Static checks
also covered local and subscribed entries, disabled-module removal,
deterministic regeneration, and preservation of a compatible legacy core
edit.

The generated production pair ran on Oasis, seed 12345, with SerpUI Live
and the bridge under its former name. The native Bolt rollover in the
quicksave showed 10,000 damage and 55 base recast favor. The gameplay data
CRC was `0x8BE2B874` and the save contained no acceptance or example rules.

The historical approach used a separate core override with a generated
registry and one RM adapter per consumer. File priority selected a single
registry, so separately generated registries could hide one another.
See the [historical load-order results](#duplicate-bridge-copies).

The [current XSBridge mod](../XSBridge/README.md#add-xsbridge-to-your-mod)
discovers modules through additive technology records instead of an
externally generated registry. During map generation, the shared hook
scans the merged tech names with `cNumberTechs` and `kbTechGetName()`,
sorts the recognized module IDs and emits include lines through
`rmTriggerAddScriptLine()`. Trigger files resolve under
`game/data/trigger/xsbridge/`. The namespace and path are independent of
the containing mod's folder name.

The standalone package owns the two map files. In a Ghost Lake test on
19.17020, it loaded both SerpUI Live Test and XSBridge Auto Example with
neither consumer carrying a map-core override. An XS diagnostic read both
registration techs as active and the example warning latch as unobtainable.
The SerpUI save verifier confirmed its live tooltip updates, including the
9,100 ms observed Restoration interval.
The first warning check displayed the missing-bridge warning twice.
After removing `Reversible`, a new Ghost Lake run with only XSBridge Auto
Example enabled displayed the warning once. A companion run with the
bridge enabled loaded both consumers and left the warning latch unset.

On Steam 23996698 / Retold 19.17020, an initial two-consumer probe on Ghost
Lake found both modules via separate additive tech records. Their trigger
files and an additional inline rule all ran in the same match. No external
registry was present. A follow-up with the real SerpUI Live Test and XSBridge
Auto Example packages used identical copies of the shared hook. Both ran
with the example package at higher priority. Reload preserved the measured
Restoration time and SerpUI subsequently updated Bolt damage from 4,321 to
6,789. A fresh match with the example installed and disabled still ran
SerpUI and contained neither the example rule nor its runtime marker. The
shared hook files were byte-identical across the two packages. The
additive marker changes the gameplay checksum even though it has no
effects. Private multiplayer and the mod portal remain unverified.

#### Map coverage and mode selection

XSBridge currently targets random maps. XSBridge ships the map files.
Consumers supply their own marker tech and trigger file. Players enable
XSBridge and the consumer mods in the Mod Manager. The bridge discovers
the active registrations when the map generates. See the
[consumer example](../XSBridge/README.md#add-xsbridge-to-your-mod).

| Launch path | Script loading |
| --- | --- |
| Random maps that reach the shared hook | Automatically includes active V1 consumer scripts during generation. |
| Arena of the Gods solo story | Watering Hole ran the Arena trigger entry and found the consumer marker. The V1 consumer script did not load. The Arena entry can explicitly include a known script. |
| Authored scenarios and campaigns | The author can include a script in the mission's trigger setup. No common automatic discovery route was verified. |

The plug-and-play hook runs when a map generates triggers through the
shared random-map core. A custom random map with its own entry point
can include `lib2/xsbridge_auto.xs` and call
`xsBridgeAutoRegister()` after generation, before finalizing its
triggers. A different mod that replaces the same map core needs to
preserve the hook for this route to work.

On Steam 23996698 / Retold 19.17020, 40 of the 61 installed top-level
random-map scripts had a readable direct reference to the shared core.
`land_unknown.xs` reached it via `the_unknown.xs`. The remaining 20
scripts were opaque in the installed files and required runtime checks.
The [plug-and-play example](../XSBridge/Example) was the
only enabled mod in each new single-player probe. The runner verified
the map name and seed 12345 in `MythLog.txt`, then read the consumer's
runtime marker and context from the quicksave. The context probe read
`cGameTypeCurrent`, `cGameModeCurrent`, `cVictoryTypesCurrent` and
`cMapSizeCurrent` inside the trigger. Land Unknown, Land Nomad, Bamboo
Grove, Kii and Blood River all ran the consumer. Each reported Random Map,
Supremacy, victory mask 0 and standard size. This samples the
generation paths under one lobby ruleset.

The generated `MythRMConstants.txt` and `MythTRConstants.txt` expose
the ruleset, victory flags and map size. Trigger constants also
distinguish random maps, scenarios, campaigns, saved games and recorded
games. A module can check the settings in its startup rule before
enabling its other rules. The Blood River quicksave contained the
runtime marker of a Supremacy-only rule, while the Deathmatch-only
rule stayed inactive. Use the same match settings across clients
for simulation logic. The victory field is a bit mask, as shown by
the helpers in the stock `rm_util.xs`. Treat the original match
category separately from the format used when opening a save or replay.

An engine ruleset value does not identify a named menu mode or a map.
The random-map constants dump omitted `cFilename` and the trigger
dump reported `trigtemp`. The Land Nomad probe had the same values
as Land Unknown for all four fields read. Use explicit map tags
provided by a cooperating map entry point for exact map or terrain
categories. No generic source of those tags was verified in this build.

Prebuilt scenarios have their own trigger startup. For example, the
shipped `dem01.mythscn` references the mission script
`campaign/mythical_battles/dem01/dem01_achievement_age_of_the_goat.xs`.
All nine loose Arena of the Gods scenarios contain a map code with a
random-map script name, including Arena and Highland. A scan of 207
loose scenario containers found no common external XS path. The scan
looked for text references in the decompressed bytes, so it cannot
detect references added by the engine at runtime. The map codes alone
do not establish that launching from the Arena menu runs the shared
hook or allows gameplay mods.
Campaign and scenario authors can explicitly include a cooperating
module during compilation. The retail trigger reference provides
no equivalent to the random-map functions that add script lines
before that compilation. A universal scenario or campaign loader
would need an engine-provided additive startup hook or adapters
in the affected missions. Gauntlet, Daily Celestial Challenge, private
multiplayer and ranked activation remain unverified.

#### Detecting a missing bridge through gameplay data

The consumer can own an unobtainable readiness tech. The live XS can
mark that tech active once the consumer is running. Keeping the record
in the consumer means its XML prerequisites can always resolve the
tech, even with no bridge installed.

On Steam 23996698 / Retold 19.17020, an isolated Ghost Lake probe
returned `-1` for `kbTechGetID()` on a nonexistent tech name.
An independent data-only probe that referenced a nonexistent tech in
`prereqs/techstatus` did not reach the main menu within 65 seconds.
The log did not identify a specific parser error for that reference.
In the readiness probe, an obtainable timer with `Volatile` and
`DelayedFirstActivation` enabled separate check techs after waiting.
The checks used `techstatus` prerequisites with `active` and
`unobtainable`. The unready branch set its result tech for player 1,
whose readiness tech stayed unobtainable. The ready branch set its
result tech for player 2, whose readiness tech the probe activated.
The save and HUD diagnostic confirmed the two branches. An earlier
probe with directly obtainable normal techs and a `delay` did not
activate any of the test effects.

With the invalid prerequisite removed, the data-only package reached
Ghost Lake without a map-core override or any XS files. Its
`TextOutput` effect displayed the test warning in the match HUD.
The six-second capture showed the same warning twice. A follow-up
on the same build gave three copies of the check different labels
and added a one-unit spawn to each copy as a counter. The copy
restricted to the human player showed its own label twice and
spawned two units. The AI-only check spawned two units for the AI
and showed no message in the human HUD. The duplicate therefore
included real repeated gameplay effects on the same player.

In a second Ghost Lake match on the same build, three copies of the check
were armed by the same timer and restricted to player 1. Each copy had
a different text label and spawned a different unit type. The eight-second
HUD capture showed matching notification and unit counts.

| Flags on the conditional check | Notifications | Units created |
| --- | ---: | ---: |
| `Volatile` and `Reversible` | 2 | 2 |
| `Volatile` alone | 1 | 1 |
| `Reversible` alone | 0 | 0 |

Removing `Reversible` from the check kept automatic execution and avoided
the second effect in this test. The timer kept `Volatile`. The test did
not trace the engine's internal order or verify longer matches and save
loads. The [gameplay data notes](Gameplay_Data.md#automatic-technology-effects)
describe the separate issue of automatic effects also running for Nature.

The current example leaves `Reversible` off the warning check. The
player-type helper uses that flag where subsequent prerequisites
must stop treating the now-active helper tech as obtainable. The
warning checks only the unobtainable status of its separate readiness
and warning-shown techs. Neither prerequisite reads the check's own
status.

Keep the delay on the timer, before it enables the conditional tech.
The local [player-type helper](<../zHelper_Is_Human_AI_Nature/game/data/gameplay/techtree_mods.xml>)
uses the same pattern and documents earlier prerequisite evaluation
when the delay and prerequisite are on the same tech. The readiness
signal indicates that the module started in the current match.
The same missing signal can occur on a map without the hook or
when another mod replaces the map core.

#### Arena of the Gods story startup

`game/data/trigger/aotg/aotg_main.xs` is a separate entry point for
trigger code that can run outside the map-generation hook.
The installed data snapshot's `aotg_effects.xml` names rules such as
`aotgMeteorHit` using `<xsrule>`, and `aotg_main.xs` declares that
rule and includes the World Twist scripts. The same include tree
also defines Skirmish Plus rules such as `skirmishPlusRemnants_d0`.
The exact startup conditions outside the tested story mission remain open.

On Steam 23996698 / Retold 19.17020, a one-mod probe replaced
`aotg_main.xs` with the stock snapshot plus one active marker rule.
It did not replace `rm_core.xs`. A regular Ghost Lake match with
seed 12345 advanced normally and its quicksave had no runtime
marker.

On the same build, the Arena menu's Story Mode → Watering Hole
(Tutorial) → Play Solo loaded `AotG/S0L0P0C2M1.mythscn` via
`ScenarioGame` in both a no-mod control and a run with exactly two
test mods. The log also printed a `watering_hole.xs` map code.
The generated trigger file included `aotg/aotg_main.xs`, and
the trigger constants reported `cGameTypeCurrent = 0` (Scenario).

In the modded run, one package supplied a marked `rm_core.xs` and
`aotg_main.xs`. A separate consumer supplied its marker tech and its
XSBridge trigger. The HUD showed the Arena startup marker and the
marker indicating that the Arena trigger read the consumer's tech via
`kbTechGetName()`. The generated trigger file had no include from
the RM probe or the dynamic loader, and neither of those rules
displayed its marker. Arena could see the consumer registration,
but the consumer's XS file was never added by XSBridge. This
observation comes from the live HUD and the generated trigger file.

A literal include in the Arena entry can load a known trigger file.
Automatic loading needs a supported way to use the discovered names
as includes before compiling the scenario triggers. The RM append
functions require the RM context, and `<xsrule>` selects an already
compiled rule by name. No equivalent scenario loader was found in the
retail trigger reference. The result applies to solo Watering Hole.

#### Duplicate bridge copies

On Steam 23996698 / Retold 19.17020, five Ghost Lake single-player matches
used seed 12345. Both consumer packages stayed enabled throughout. The
providers carried byte-identical copies of `rm_core.xs`. Their
`registry.xs` files varied as shown below. The runner verified the enabled
mod order in `MythLog.txt` and checked each consumer's runtime marker in the
quicksave.

| Enabled bridge copies | Higher priority | Consumer scripts that ran |
| --- | --- | --- |
| Both registries list A and B | A | A and B |
| Both registries list A and B | B | A and B |
| Each registry lists its own consumer | A | A only |
| Each registry lists its own consumer | B | B only |
| Both disabled | — | None. The match started normally. |

With split registries, the quicksave contained only the winning registry's
rule. Retold selected the higher-priority file before compiling the
trigger script. Separate registrations were never combined in that match.
These runs describe the retired registry workflow. The current XSBridge
mod discovers consumers from the merged game data. Players enable the
separate XSBridge mod and the consumer mods. [XSBridge installation](../XSBridge/README.md)

The official Mod Manager guide documents explicit installation and
activation. The tested registry exposed no automatic dependency field.
[Official installation guide](https://support.ageofempires.com/hc/en-us/articles/29922012212244-Scenario-Mods-Download-and-Installation-Instructions-Myth-Retold) ·
[Official mod priority guide](https://support.ageofempires.com/hc/en-us/articles/29922620916756-What-does-the-mod-Priority-represent-Myth-Retold)

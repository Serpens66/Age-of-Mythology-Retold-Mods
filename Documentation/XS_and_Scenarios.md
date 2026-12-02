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

## Scenario workflow

Keep the scenario's dependencies with the local package, test its intended
start and save/load paths, and verify player ownership and trigger context.
When the target is multiplayer, check transfer and whether every player needs
the mod's additional files. A scenario transferring successfully establishes
that scenario's behavior only. The 19.16313 notes document improvements to
large map transfer and editable human/AI slot states in custom lobbies.
The local note about very deep terrain deleting projectiles remains open for
the current build. [Official scenario and editor notes](https://www.ageofempires.com/?p=136228)

## Live god power values

[SerpUI Live Probe](<../WIP test/SerpUI Live Probe/info.txt>) packages an isolated
two-player skirmish map for Retold 19.17020 / Steam 23996698. Its build script
stages a verified Greek power XMB override that sets Restoration's radius to
37 m and active time to 9 s. The map uses the shipped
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

### SerpUI Live on standard random maps

The [SerpUI Live builder](../SerpUI/Build-SerpUILive.ps1) creates a UI package
with an XSBridge module. The separate
[XSBridge](<../XSBridge/README.md>) supplies the
library override for Retold 19.17020 / Steam 23996698. It calls registered
modules between `generate()` and `postGenerate()`. Registration uses
`rmTriggerAddScriptLine()` so stock scripts can keep their generated trigger
lines. Ghost Lake and 39 other installed map scripts
include the library directly. `land_unknown.xs` includes it indirectly.
Coverage of the remaining map scripts has not been established.

From the repository root, build a regular or acceptance package into a new
directory. Both builds use the same live script and UI templates. Generate
the bridge package with the SerpUI Live module before enabling the pair.

```powershell
pwsh -NoProfile -File ./SerpUI/Build-SerpUILive.ps1 -InstallRoot 'E:/ProgrammeE/Steam/steamapps/common/Age of Mythology Retold' -SnapshotPath ../../game_current -OutputRoot '<new package directory>'
```

Add `-Acceptance` for **SerpUI Live Test**. That build carries the reviewed
37 m / 9 s Restoration fixture. About eight game seconds after player 1
has Bolt and Restoration, its trigger assigns 4,321 divine Bolt damage
and 73 base recast cost for Restoration to player 1. It displays a HUD
counter once those changes are applied. The production package contains
neither the fixture nor the test mutations.

The catalog is generated from the `.godpowers` files included by
`powers.xml`. It includes 137 records with a stock icon, title, and rollover
in the English string table on this build. This covers the seven pantheons
and visible shared, campaign and Arena of the Gods definitions. Internal
records without a stock tooltip, including the Vibrant Land passive, are
outside the display catalog.

The live rule examines the four slots of each human player in ascending
player order. It reads first-recast base favor cost, authored effect radius
where an appropriate field exists, and damage per hit on referenced
HandAttack actions with a verified damage type. It samples runtime active
flags every 100 ms for powers with a configured active time above the shared
three-second default. The last observed active interval appears after the
power deactivates. Configured time is a snapshot value and can differ from
the lifetime of a created unit or the duration of a separate effect.

The rule checks the tooltip values once per game second and publishes only
changed text. The English `[Live]` title selects a template that retains the
localized stock rollover and adds the runtime values and remaining basis
rows. Snapshot fallbacks are labeled as basis values. Without an active
hook the package uses the same full basis templates as SerpUI. Definitions
that share a stock title and icon can also share a static template, whose
heading identifies standard values when a standard version can be resolved.
The runtime name appears in cast notifications. Use one SerpUI edition per
profile because the editions replace some of the same UI files.

The map library round trip, decoded trigger lines, fixture isolation, and
XAML template references were checked statically against 19.17020. A mock
run of the live rule checked separate player values, repeated updates,
duration sampling, invalid data and slot replacement.

#### Automated single-player acceptance

For new runs, follow the
[in-place mod test procedure](../AutomatisierungTest.md#prepare-a-test-without-moving-installed-mods)
and use [Invoke-AomInGameTest.ps1](../Tools/Invoke-AomInGameTest.ps1)
with the registered paths of the acceptance packages. The legacy
[SerpUI acceptance runner](../Tools/Invoke-SerpUILiveAcceptance.ps1) wrote
entries before launch for XSBridge, SerpUI Live Test, and XS Bridge Example.
It also swaps the entire `mods` directory, which temporarily breaks the
workspace junctions. Keep it as a reference for the recorded test.

The test uses the standard `ghost_lake.xs` map and seed 12345. The
`-Acceptance -Automation` package grants the test powers and invokes
Restoration at player 1's starting position after capturing the pre-cast
values. The test runner archives `MythLog.txt`, a replay, and a quicksave.
[The save verifier](../Tools/Test-SerpUILiveSave.ps1) checks the XS report
and verifies the updated titles and line breaks in the serialized god
power rollover fields. It also checks the independent example module's
runtime marker in the same save.

The catalog coverage run granted each entry in batches of four and
compared the published entries with the snapshot manifest. On Ghost Lake,
all 137 displayable powers passed the ownership, publication, and native
serialized rollover text checks. The focused run exercised casting and
numeric changes for selected powers.

The focused reload run checked persistence and updates after a real reload.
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

1. A separate bridge package owns the map-library override. Keep the stock
   call order and register modules once between `generate()` and
   `postGenerate()`. The bridge references a generated registry and has no
   module names or gameplay behavior of its own.
2. Each participating mod ships an RM adapter at its own namespaced path
   and declares an API version, unique module ID, relative entry path and
   registration function. The adapter emits the mod's trigger XS. Use
   unique symbols in both XS runtimes. [XStoRM adapter example](https://github.com/CryShana/XStoRM)
3. Before launch, the [bridge builder](<../XSBridge/Build-XSBridge.ps1>)
   reads the selected profile's enabled mods and generates the registry and
   bridge package. It checks
   that the entry files exist and that IDs, paths and exported registration
   names are unique. One explicit order and an ordinal ID tie-break yield
   reproducible output. An empty registry is a no-op. The packager must
   regenerate after activation, priority, module, or game-build changes.
   The manifest is the first-line comment in the module's `entry.xs`.
   Publication through the mod portal still needs a test.
4. For a legacy mod that already owns the same core file, compose the
   bridge hook into that mod's selected core only when a validated anchor
   exists. Otherwise request an adapter from its author or use the base
   tooltip edition. File precedence alone cannot combine two cores.

This design shares the trigger loading path. Independent edits to another
shared resource, duplicate trigger symbols, and runtime writes to the same
player's God Power definition still require coordination. Module order and
effective files should match across multiplayer clients. Test private
multiplayer separately from single-player compilation and save/load.

The [plug-and-play workflow](../XSBridge/README.md#plug-and-play-packages)
discovers modules through additive technology records instead of an
externally generated registry. During map generation, the shared hook
scans the merged tech names with `cNumberTechs` and `kbTechGetName()`,
sorts the recognized module IDs and emits include lines through
`rmTriggerAddScriptLine()`. Trigger files resolve under
`game/data/trigger/xsbridge_v1/`. The namespace and path are independent of
the containing mod's folder name.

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
effects. Both matches used the legacy acceptance runner's `-PlugAndPlay`
switch. Private multiplayer and the mod portal remain unverified.

#### Map coverage and mode selection

XSBridge V1 currently targets random maps. Consumers reuse the same
two shared files and add their own marker tech and trigger file. Players
enable the consumer mods in the Mod Manager. No separate bridge
installation, combined registry or per-consumer build is required.
See [packaging a consumer](../XSBridge/README.md#package-a-consumer).

| Launch path | Script loading |
| --- | --- |
| Random maps that reach the shared hook | Automatically includes active V1 consumer scripts during generation. |
| Arena of the Gods solo story | Watering Hole ran the Arena trigger entry and found the consumer marker. The V1 consumer script did not load. The Arena entry can explicitly include a known script. |
| Authored scenarios and campaigns | The author can include a script in the mission's trigger setup. No common automatic discovery route was verified. |

The plug-and-play hook runs when a map generates triggers through the
shared random-map core. A custom random map with its own entry point
can include `lib2/xsbridge_auto.xs` and call
`xsBridgeAutoRegisterV1()` after generation, before finalizing its
triggers. A different mod that replaces the same map core needs to
preserve the hook for this route to work.

On Steam 23996698 / Retold 19.17020, 40 of the 61 installed top-level
random-map scripts had a readable direct reference to the shared core.
`land_unknown.xs` reached it via `the_unknown.xs`. The remaining 20
scripts were opaque in the installed files and required runtime checks.
The [plug-and-play example](../XSBridge/PlugAndPlay/Example) was the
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
XSBridge V1 trigger. The HUD showed the Arena startup marker and the
marker indicating that the Arena trigger read the consumer's tech via
`kbTechGetName()`. The generated trigger file had no include from
the RM probe or the dynamic loader, and neither of those rules
displayed its marker. Arena could see the consumer registration,
but the consumer's XS file was never added by XSBridge V1. This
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
The [load-order harness](../Tools/Test-XSBridgeLoadOrder.ps1) reproduces
the cases. The shipped consumer example and setup are in the
[XSBridge README](../XSBridge/README.md#try-the-example).

The official Mod Manager guide documents explicit installation and
activation. The tested local registry exposed no dependency field. The
consumer-only match also showed that API 1 declarations do not install
or activate XSBridge. Use a single generated package with all active
consumers listed in the same registry. [Official Retold mod installation guide](https://support.ageofempires.com/hc/en-us/articles/29922012212244-Scenario-Mods-Download-and-Installation-Instructions-Myth-Retold) · [Official mod priority guide](https://support.ageofempires.com/hc/en-us/articles/29922620916756-What-does-the-mod-Priority-represent-Myth-Retold)

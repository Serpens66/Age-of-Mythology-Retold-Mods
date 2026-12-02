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

The [SerpUI Live builder](../SerpUI/Build-SerpUILive.ps1) creates a standalone
package from the UI mod and the installed Retold 19.17020 / Steam 23996698
`lib2/rm_core.xs`. The library override adds a trigger registration between
`generate()` and `postGenerate()`. Registration uses
`rmTriggerAddScriptLine()` so stock scripts using that function keep their
own generated trigger lines. Ghost Lake and 39 other installed map scripts
include the library directly. `land_unknown.xs` includes it indirectly.
Coverage of the remaining map scripts has not been established.

From the repository root, build a regular or acceptance package into a new
directory. Both builds use the same live script and UI templates.

```powershell
pwsh -NoProfile -File ./SerpUI/Build-SerpUILive.ps1 -InstallRoot 'E:/ProgrammeE/Steam/steamapps/common/Age of Mythology Retold' -SnapshotPath ../../game_current -OutputRoot '<new package directory>'
```

Add `-Acceptance` for **SerpUI Live Test**. That build carries the reviewed
37 m / 9 s Restoration fixture. About eight game seconds after player 1
has Bolt and Restoration, its trigger assigns 4,321 divine Bolt damage
and 73 base recast cost for Restoration to player 1. It displays a HUD
counter once those changes are applied. The production package contains
neither the fixture nor the test mutations.

The live rule examines the four slots of each human player in ascending
player order, polls Restoration's active flag with a 100 ms sampler and
checks the displayed values once per game second. It publishes only changed
text. The English `[Live]` titles replace the runtime descriptions and
select reduced UI templates. The other rows remain labeled as basis values.
Without an active hook, the package uses the same full basis templates as
SerpUI. The runtime name also appears in cast notifications. Use only one
SerpUI edition, since both editions replace some of the same UI files.

The map library round trip, decoded trigger lines, fixture isolation, and
XAML template references were checked statically against 19.17020. A mock
run of the live rule checked separate player values, repeated updates,
duration sampling, invalid data and slot replacement. These checks do not
run the retail compiler or UI.

#### Acceptance sessions

1. Enable only **SerpUI Live Test** and start a standard single-player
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

Standard-map, save/load, and private multiplayer results are pending.

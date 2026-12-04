# Automating in-game tests for Age of Mythology: Retold

## What can be automated

The local Steam build was **23996698**, with `AoMRT_s.exe` product version
**100.19.17020.0**, on **2026-12-02**. The installed Data.bar and retail
Doxygen archive matched the hashes in [Local Snapshot](Documentation/Local_Snapshot.md).

| Check | Result on this build |
| --- | --- |
| Change enabled mods before launch | Verified in fresh game logs. `Buildings Hitpoints x2 (compatible)` appeared when enabled and was absent when disabled. |
| Select new test packages for their first launch | The SerpUI acceptance test used entries written before launch to run with the intended packages. |
| Request an exact active set | Retold can change that set during discovery. Verify the actual set in the fresh log. |
| Start Retold without using the input desktop | The game window appeared on a separate Win32 desktop. The windowed run with audio disabled in the user profile reached the main menu. |
| Start a single-player match | Ghost Lake opened with seed `12345` through a temporary `user.con` binding and targeted Win32 window messages. See the run procedure below. |
| Advance the hidden simulation | After the bound resume command, Ghost Lake's `SinglePlayer` log timestamp moved from `2381` to `10080` ms. Retold exited with code 0. |
| Run XS assertions after a match starts | Previously demonstrated in the single-player [SerpUI Live Probe](Documentation/XS_and_Scenarios.md#live-god-power-values). |

Stronghold's useful patterns transfer directly. Keep each fixture in a
separate test mod, set the game state explicitly, identify each run, check
observed results, and restore the profile after the game exits. Retold's
supported scripting entry points are scenario triggers, random-map XS and AI
XS. Use the context that supplies the state and functions your test needs.

## Set active and inactive mods from PowerShell

Use PowerShell 7.3 or later. Find the profile for the intended launch in
`%USERPROFILE%\Games\Age of Mythology Retold`. The current Steam profile is
identified by the `Mod Status File Path:` line in a known-good
`temp\Logs\MythLog.txt`. A launch outside Steam may use the separate `0`
profile. Select the file explicitly when multiple profiles exist.

```powershell
$profileRoot = Join-Path $env:USERPROFILE 'Games/Age of Mythology Retold'
Get-ChildItem "$profileRoot/*/mods/myth-mod-status.json"
$status = Join-Path $profileRoot '<SteamID>/mods/myth-mod-status.json'
./Tools/Set-AomModState.ps1 -StatusPath $status
```

The [mod-state tool](Tools/Set-AomModState.ps1) matches the registered `Mods[].Path`
and edits its boolean `Enabled`. Use the path reported by the listing. Local
and subscribed packages can have the same title or workshop ID. Forward
slashes and a missing trailing slash are accepted in the input. Omitted
entries keep their settings unless `-Only` is used. `Priority`, metadata and
the other JSON fields are carried through.

```powershell
$backup = Join-Path (Get-Location) ('mod-status-' + [guid]::NewGuid().ToString('N') + '.json')
./Tools/Set-AomModState.ps1 -StatusPath $status -BackupPath $backup `
    -Enable 'local/Buildings Hitpoints x2 (compatible)' -Disable 'local/Fast Mythic Age'

# For a test with exactly one requested active mod, use a fresh backup path.
$otherBackup = Join-Path (Get-Location) ('mod-status-' + [guid]::NewGuid().ToString('N') + '.json')
./Tools/Set-AomModState.ps1 -StatusPath $status -BackupPath $otherBackup `
    -Only -Enable 'local/Buildings Hitpoints x2 (compatible)'
```

`-Only` without `-Enable` requests an empty active set. Add `-WhatIf` to
preview a write. The tool edits existing entries only and rejects unknown
or ambiguous mod paths. An edit takes a byte-for-byte backup of the file
as it exists when the tool runs.

### Prepare a test without moving installed mods

1. Keep exclusive access to the profile through cleanup. Confirm Retold
   has exited using the live process list in the interactive Windows
   session before editing the profile. A sandboxed process list can hide
   the game. Keep `mods`, `mods/local`, and all previously installed packages
   in place. Put each new test package in its own uniquely named physical
   directory under `mods/local`. Record the directories created for this run.
2. Before editing the registry, save a byte-for-byte copy of the original
   `myth-mod-status.json` outside the scanned mod directories and record its
   SHA-256 hash. This is the only mod-related file to back up.
3. Check that the registry covers the installed packages so discovery does
   not enable an unlisted package. Add a `Mods` entry for each unregistered
   local test package before launch. The
   [SerpUI acceptance test](Documentation/XS_and_Scenarios.md#automated-single-player-acceptance)
   used entries with `Title`, `Author`, `Description`, `Path`
   (`local\<package>\`), `WorkshopID` (0), `LastUpdate` and `InstallTime`
   (both strings set to `'0'`), `Priority`, and boolean `Enabled`. Use the
   package's title and path, assign unused priorities, and preserve the
   existing entries and `Actions` array. The earlier test verified these
   entries with a prepared registry. Adding them to the live registry is the
   procedure for new runs. If an installed package is missing from the
   registry and cannot be accounted for, resolve that before an exact-set test.
4. With Retold still closed, pass the exact package paths to
   `Set-AomModState.ps1 -Only -Enable ...`, or supply them to
   `Invoke-AomInGameTest.ps1 -Enable ...`, which calls the mod-state tool
   before launching. Use a separate path for the tool's automatic backup,
   which may already contain the new entries. After this single launch,
   compare the full active list in the fresh `MythLog.txt` with the
   requested set. Treat extra or missing packages as a failed setup.
5. After Retold exits, restore the original registry byte for byte and
   verify its SHA-256 hash. Remove only the temporary package directories
   created for this run. Perform this cleanup in `finally` so it also runs
   when a test fails.

At startup Retold logs `Mod Status File Path:`, `Enabled Mods:`, each active
title with priority and CRC, and later the data CRC. Use the fresh log to
confirm which profile and set the game used. Retold registered the new
package automatically and changed the relative priority of the two SerpUI
packages during subsequent scans. Once the registry stabilized, the expected
titles and priorities matched. With `SerpUI Live Test` and `SerpUI` active,
the data CRC was `0x6FC50404` without `Buildings Hitpoints x2 (compatible)`
and `0x7F6D34D3` with it. For additive gameplay changes,
also check the changed record in a fresh merged data dump and in a new
match. Use [Mod workflow](Documentation/Mod_Workflow.md#verify-a-change) for
dump settings and coverage.

### Historical package discovery test

On Steam build **23996698**, two physical test packages were staged under the
Steam profile's temporary replacement `mods/local` directory. Each contained
an `info.txt` and an additive `game/data/gameplay/proto_mods.xml`. The layout
started without `myth-mod-status.json` or a `subscribed` directory. Retold created the
registry on the first launch and enabled both packages. The first
`MythLog.txt` listed only `Serp Automation Layout Probe A` and
`Serp Automation Layout Probe B`, at priorities 1 and 2, respectively.

| Startup | Active packages in `MythLog.txt` | Data CRC |
| --- | --- | --- |
| Fresh folder, registry absent | A and B | `0xB454CBF6` |
| Same layout and files, both entries set to `Enabled: false` | None | `0x8BE2B874` |
| Same disabled registry, only A's `proto_mods.xml` changed | None | `0x8BE2B874` |

For the third launch, package A's House build limit changed from 32 to 33
in its additive XML. The hashes of package B's data file and the disabled
registry were unchanged before launch. Both disabled runs also produced a
fresh merged `proto.xml` with the stock House limit of 16 and Storehouse
maximum HP of 400. A data-only edit to this physical package left it
disabled. Set the desired activation explicitly for later runs with an
existing registry.

All three runs reached the main menu and completed account login. No
subscribed packages appeared in the staged layout during this series.
The third run reached its startup checks, then exceeded the 15-second
window-close deadline and the runner ended its own process. The restored
original inventory matched across 4,111 entries, including file hashes and
junction targets.

### If Retold re-enables an excluded local package

Before the SerpUI migration on 2026-12-02, 37 of the 38 package directories
under `mods/local` were ordinary directories. `SerpUI` was the sole
junction there and pointed into the Git workspace. The 26 package junctions
in the Git workspace pointed in the opposite direction, each to its
same-named ordinary directory under the Steam profile's `mods/local`.
Retold scans the profile side of these paths.

A controlled startup comparison on Steam build **23996698** used the same
disabled registry and byte-identical copies of `SerpUI` and
`Buildings Hitpoints x2 (compatible)`. The registry and package contents
were unchanged between variants. Only the package directory type in the
Steam profile varied.

| Direct entries under the profile's `mods/local` | `MythLog.txt` at startup | Registry after startup |
| --- | --- | --- |
| Two ordinary directories | `Enabled Mods: None` | Both remained `Enabled: false` |
| Two junctions from the profile on C: to the same frozen packages on D: | Both listed under `Enabled Mods`, both with `Crc: 0` | Both changed to `Enabled: true` |

This confirms reactivation for both tested cross-volume junctions, including
the gameplay mod used as a control. The runs stopped after the mod scan, so
the result establishes registration and activation. The original profile's
4,111 mod inventory entries, file hashes and junction targets matched after
restoration.

SerpUI now lives in a physical `mods/local/SerpUI` directory. The workspace
junction points to it, matching the layout of the other local workspace mods.
A scan of that actual profile with SerpUI disabled left its registry entry
at `Enabled: false` and omitted it from the active list in `MythLog.txt`.
The full list differed for other packages, including the newly discovered
`SerpUI Live Test`. The original mod selection was restored after the scan.

The package registry needs to include the installed content before an
`-Only` check can control those entries. On this machine, reusing the
post-scan registry let Retold keep `SerpUI Live Test` disabled, but Retold
still enabled the `mods/local/SerpUI` junction on the next scan.

An earlier vanilla startup check used the discovered registry temporarily and
held just that junction in a unique sibling directory under `mods`, outside
the scanned `local` and `subscribed` folders. The startup runner received no
`-Enable` argument and reached the menu with `Enabled Mods: None` and data
CRC `0x8BE2B874`. The process exited with code 0.

After the trial, the restored junction pointed to the same workspace
folder and all 123 file hashes matched. For new runs, follow the
[in-place procedure](#prepare-a-test-without-moving-installed-mods).

## Run a background startup or match check

Use [Invoke-AomInGameTest.ps1](Tools/Invoke-AomInGameTest.ps1) from the
workspace in the same interactive Windows session as an already running,
signed-in Steam client. Select a new, private run directory. The script
temporarily selects the supplied mod set, sets `optiongrfxwindowmode=0` in
`temp/GraphicalProfile.xml` and turns off sound, music, speech and narration
in `users/UserProfile.xml`. It restores the three files byte for byte and
archives the startup log and mod lists. Profile backups and logs can contain
personal data. Keep the run directory local.

```powershell
$game = 'E:\ProgrammeE\Steam\steamapps\common\Age of Mythology Retold'
$run = Join-Path (Get-Location) ('aom-startup-' + [guid]::NewGuid().ToString('N'))
./Tools/Invoke-AomInGameTest.ps1 -GameDirectory $game -StatusPath $status `
    -RunDirectory $run -Enable 'local/Buildings Hitpoints x2 (compatible)' -TimeoutSeconds 60
```

The startup check requires a fresh `ModeTrack` transition into `Pregame`,
an observed game window on the test desktop, and the full logged mod list
to match the requested titles and priorities. Use `-StopAfterModScan` if
the check only needs to reach the mod discovery phase. An extra mod
causes a failure. Close the game and reconcile the profile and package
registry before starting a test that depends on mod isolation. The early
scan check stopped before `Pregame` and Retold returned exit code `-1` on
close. The full menu and match checks reached their respective phases and
closed with exit code 0.

Add `-MapScript 'ghost_lake.xs' -Seed 12345 -ObserveSeconds 10` to run a
local two-player, two-team match after startup. For a test mod, supply its
registered mod path in `-Enable` and the filename of its map script in
`-MapScript`. `-TimeoutSeconds` limits startup and match load separately.
The runner waits for menu setup and account login, then sends F9 to the
test window to invoke the temporary `startRandomGame2()` binding in
`config/user.con`. It checks `MAP CODE` and entry into `SinglePlayer`.
Use `-MatchStartOnly` when reaching that mode is the entire check.

For a simulation check it sends F8 to invoke the temporary `pause(0, true)`
binding after the mode transition. A run without this resume step entered
`SinglePlayer` but the clock stayed at `921` ms for the 10-second
observation. With resume, the runner observed a 7,699 ms increase and
restored the original hotkey, graphics, user and mod settings. Use a
scenario-specific assertion from the next section for mod acceptance.

F8 can also invoke Retold's standard quicksave action. The runner backs up
the existing saved games during match observation and verifies or restores
them after exit. With `-CaptureQuickSave`, it posts F8 again after the
observation window and archives the resulting `match-quicksave.mythsav` in
the run directory. The [SerpUI Live check](Documentation/XS_and_Scenarios.md#automated-single-player-acceptance)
uses this artifact to read the values stored by Retold.

Add `-ReloadQuickSave` to exercise Retold's standard F9 quickload in
SinglePlayer. The runner confirms with Enter, checks that the log names the
captured quicksave and re-enters SinglePlayer, then archives a second
capture as `match-reloaded.mythsav` after the simulation advances.

Use `-CaptureScreenshot` to invoke Retold's own screenshot command with
the temporary Num 8 binding. This capture path was verified on Steam
build 23996698. Avoid F12 because it also triggers Steam's screenshot
notification and sound. Greenshot is another option when it can capture
the intended test window. Keep only screenshots needed as evidence.
Delete redundant screenshots and failed captures after inspecting them.
The runner preserves screenshots that predate the run and deletes its
backup copies after verifying restoration.

Posting F9 alone did not open a match within 24 seconds. Each key in the
successful run was preceded by `WM_ACTIVATEAPP`, `WM_ACTIVATE` and
`WM_SETFOCUS` to the same test window, followed by `WM_KEYDOWN` and
`WM_KEYUP`. An early send after the main menu transition also timed out.
The runner retries at most three sends while the log shows the current mode
as `Pregame`. The real input desktop remained `Default`
during polling. The menu capture probe failed to attach its capture thread
to the test desktop, so rendered output and general menu automation are
open.

The match runner disables autosave for the test. Retold recorded an
automatic replay in both `optionrecordgame=0` and `optionrecordgame=2`
trials. An early exit during startup also left a four-byte replay stub.
For every run, the runner backs up the active profile's English
`Record Game*.mythrec` and German `Spiel aufzeichnen*.mythrec` slots,
including their numeric suffixes. It archives new or changed files from
those slots and restores the original slots after exit. A German-language
SerpUI run on Steam 26901076 exposed the missing German replay name in
the earlier runner. Custom replay names are outside this rotation scheme.

The [desktop helper](Tools/AomTestDesktop.cs) is adapted from the local
Stronghold test helper. The runner uses `CreateDesktopW` and
`CreateProcessW` with `STARTUPINFO.lpDesktop`, the installed game directory
as working directory, process-local `SteamAppId=1934680` and
`SteamGameId=1934680`, and `+noIntroCinematics` from the shipped Config
guide. The Steam login was reused. No `steam_appid.txt` was needed.
It polls the input desktop and game windows every 250 ms. This sampling
can miss shorter changes and only checks the observed game PID.

The first attempt timed out after 45 seconds with `+NoSound +skipCinematic`.
The windowed `+NoSound +noIntroCinematics` attempt reached `Data CRC` and
timed out after 75 seconds. The windowed attempt with the sound engine intact
and sound disabled through user settings reached `Pregame` in about 21
seconds. `WM_CLOSE` entered `shutdownGame` in that run, but cleanup had not
finished at the eight-second deadline and the runner ended its own PID.
With a 15-second deadline subsequent runs closed with exit code 0.
The runner archives fresh logs, attempts a bounded close and ends only its
own process if needed. If a separate Retold process remains, wait
for it to exit and recover from the backups before another run.

A separate desktop still shares the filesystem, audio devices and Steam
session. Do not switch to the test desktop or use global Windows inputs
such as `SendInput` or `SetCursorPos`. Ask the user explicitly before
global mouse or keyboard control. Start from the user's existing Steam
session and preserve the install. A Steam URL or hidden launcher alone
offers no desktop isolation.

## Structure a simulation test

1. Put the fixture in its own local test mod. Choose a fixed map or scenario,
   seed, player slots and gods, team setup, starting age, resources and AI.
   Record the active mods in priority order, required DLC and exact game build.
   For a match test with a live local profile, also isolate replay and
   autosave settings and preserve existing saves.
2. Use scenario triggers or the random-map `rmTriggerAddScriptLine()` pattern.
   The [SerpUI acceptance script](SerpUI/Live/Automation.xs) queries game values,
   casts a power and measures its active interval using `xsGetTimeMS()`.
   The shipped RM guide
   documents a `user.con` binding for
   `startRandomGame2(script, players, teams, seed, size)` in the `world`
   context. Its documented example assumes an active in-game world.
3. Check fixture prerequisites, then wait for actual simulation time to
   advance. Assert the exact expected values and emit a unique run marker,
   observed values and a final verdict. `trChatSend()` and
   `trSetUniqueCounterDisplay()` have been observed in the live probe.
   The shipped Trigger guide documents `trEcho()` with
   `enableTriggerEcho` for the in-game TR output panel. The shipped AI guide
   documents file output at match end with `aiDebug` for AI echoes. Prove
   the chosen result channel before depending on an external parser.
4. Archive a fresh log with the map code and the `SinglePlayer` transition.
   Require a separate result from inside the match to establish that the rule
   ran and simulation advanced. For a UI assertion, also inspect a fresh
   rendered frame with the expected content. The match runner checks
   the game clock. Rendered pixels and mod assertions need their own evidence.

Local documentation sources include `BANG_Documentation\Config documentation\Config basics.pdf`,
`Hotkey documentation\Hotkey basics.pdf`,
`RM documentation\RM dev environment setup.pdf`,
`Trigger documentation\Trigger dev environment setup.pdf`, and
`AI documentation\AI dev environment setup.pdf`. See
[Sources](Documentation/Sources.md#shipped-sources) and
[XS and scenarios](Documentation/XS_and_Scenarios.md) for the corresponding
retail references and local examples.

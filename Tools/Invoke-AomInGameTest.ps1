#requires -Version 7.3
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $GameDirectory,
    [Parameter(Mandatory)] [string] $StatusPath,
    [Parameter(Mandatory)] [string] $RunDirectory,
    [string[]] $Enable = @(),
    [switch] $StopAfterModScan,
    [ValidatePattern('^[A-Za-z0-9_][A-Za-z0-9_.-]*\.xs$')] [string] $MapScript,
    [switch] $MatchStartOnly,
    [ValidateRange(1, 2147483647)] [int] $Seed = 12345,
    [ValidateRange(3, 60)] [int] $ObserveSeconds = 6,
    [ValidateRange(10, 120)] [int] $TimeoutSeconds = 45
)

$ErrorActionPreference = 'Stop'
$exe = (Get-Item -LiteralPath (Join-Path $GameDirectory 'AoMRT_s.exe')).FullName
$status = Get-Item -LiteralPath $StatusPath
if ($status.Name -ne 'myth-mod-status.json' -or $status.Directory.Name -ne 'mods') {
    throw 'Select the mod status file under the intended live Retold profile.'
}
$profileRoot = $status.Directory.Parent.FullName
$tempRoot = Join-Path $status.Directory.Parent.Parent.FullName 'temp'
$log = Join-Path $tempRoot 'Logs/MythLog.txt'
$graphicsPath = Join-Path $tempRoot 'GraphicalProfile.xml'
$userProfilePath = Join-Path $profileRoot 'users/UserProfile.xml'
$hotkeyPath = Join-Path $profileRoot 'config/user.con'
$replayRoot = Join-Path $profileRoot 'replays'
$replayName = '^Record Game[0-9]*\.mythrec$'
if ($MapScript -and $StopAfterModScan) { throw 'A match requires reaching the main menu.' }
if ($MatchStartOnly -and !$MapScript) { throw 'Pass -MapScript with -MatchStartOnly.' }
$running = Get-Process -Name AoMRT_s,AoMRT -ErrorAction SilentlyContinue
if ($running) { throw 'Retold is already running.' }
$session = (Get-Process -Id $PID).SessionId
if (!(Get-Process steam -ErrorAction SilentlyContinue | Where-Object SessionId -eq $session)) {
    throw 'Steam must already be running in this Windows session.'
}

$run = (New-Item -ItemType Directory -Path $RunDirectory).FullName
$original = Get-FileHash -LiteralPath $status.FullName
$backup = Join-Path $run 'original-mod-status.json'
$editBackup = Join-Path $run 'before-edit-mod-status.json'
$source = Join-Path $PSScriptRoot 'AomTestDesktop.cs'
if (!('AomTestDesktop' -as [type])) { Add-Type -Path $source }
$desktopName = 'AoMTest-' + [guid]::NewGuid().ToString('N')
$inputBefore = [AomTestDesktop]::InputDesktop()
$desktop = [AomTestDesktop]::CreateDesktopW($desktopName, [IntPtr]::Zero, [IntPtr]::Zero, 0, 0x1FF, [IntPtr]::Zero)
if ($desktop -eq [IntPtr]::Zero) { throw [ComponentModel.Win32Exception]::new() }
$oldAppId = $env:SteamAppId
$oldGameId = $env:SteamGameId
$game = $null
$restoreStatus = $false
$testLogFresh = $false
$profileBackups = [ordered]@{}
$replayBackups = @{}
$hotkeyCreated = $false
$matchStartedAt = $null
$matchObserved = $false

function Get-TestWindows {
    if (Get-Process -Name AoMRT_s,AoMRT -ErrorAction SilentlyContinue | Where-Object Id -ne $game.Id) {
        throw 'Unexpected additional Retold process.'
    }
    if ([AomTestDesktop]::InputDesktop() -ne $inputBefore -or [AomTestDesktop]::HasInputWindow($game.Id)) {
        throw 'Unexpected change to the input desktop or Retold window on it.'
    }
    [AomTestDesktop]::Windows($desktop) | Where-Object Pid -eq $game.Id
}

function Get-TestMainWindow {
    $target = Get-TestWindows | Where-Object Title -eq 'Age of Mythology: Retold' |
        Sort-Object { [AomTestDesktop]::ClientArea([IntPtr]$_.Handle) } -Descending | Select-Object -First 1
    if (!$target) { throw 'Retold main window was not found on the test desktop.' }
    return [IntPtr]$target.Handle
}

$simulationStamp = '^\s*(\d+)\s+\d\d:\d\d:\d\d:\s+ModeTrack - '
try {
    if (Test-Path -LiteralPath $log) {
        Copy-Item -LiteralPath $log -Destination (Join-Path $run 'prior-MythLog.txt')
    }
    Copy-Item -LiteralPath $status.FullName -Destination $backup
    & (Join-Path $PSScriptRoot 'Set-AomModState.ps1') -StatusPath $status.FullName -Only -Enable $Enable -BackupPath $editBackup | Out-Null
    $restoreStatus = $true
    $requested = @(& (Join-Path $PSScriptRoot 'Set-AomModState.ps1') -StatusPath $status.FullName | Where-Object Enabled)
    if ($requested.Count) {
        $requested | ConvertTo-Json -AsArray | Set-Content -LiteralPath (Join-Path $run 'requested-mods.json') -Encoding utf8
    } else {
        '[]' | Set-Content -LiteralPath (Join-Path $run 'requested-mods.json') -Encoding utf8
    }
    foreach ($path in @($graphicsPath, $userProfilePath)) {
        $profileBackup = Join-Path $run (Split-Path -Leaf $path)
        Copy-Item -LiteralPath $path -Destination $profileBackup
        $profileBackups[$path] = $profileBackup
        $xml = [Xml.XmlDocument]::new()
        $xml.PreserveWhitespace = $true
        $xml.Load($path)
        if ($path -eq $graphicsPath) {
            $settings = @{ optiongrfxwindowmode = '0' }
        } else {
            $settings = @{
                optionsoundonoff = 'false'
                optionspeechonoff = 'false'
                optionnarratoronoff = 'false'
                optionmusiconoff = 'false'
                optionsoundlevel = '0.000000'
                optionspeechlevel = '0.000000'
                optionnarratorlevel = '0.000000'
                optionmusiclevel = '0.000000'
                optionambientsoundlevel = '0.000000'
                optionsoundchatvolume = '0.000000'
            }
            if ($MapScript) {
                $settings.optionrecordgame = '2'
                $settings.optionenableautosave = 'false'
            }
        }
        foreach ($name in $settings.Keys) {
            $setting = $xml.SelectSingleNode("//*[@name='$name']")
            if (!$setting) { throw "Required test setting '$name' is absent in $path." }
            $setting.InnerText = $settings[$name]
        }
        $xml.Save($path)
    }
    $replayBackupRoot = (New-Item -ItemType Directory -Path (Join-Path $run 'replays-before')).FullName
    if (Test-Path -LiteralPath $replayRoot) {
        foreach ($replay in Get-ChildItem -LiteralPath $replayRoot -File | Where-Object Name -Match $replayName) {
            $saved = Join-Path $replayBackupRoot $replay.Name
            Copy-Item -LiteralPath $replay.FullName -Destination $saved
            $replayBackups[$replay.Name] = Get-FileHash -LiteralPath $saved
        }
    }
    if ($MapScript) {
        if (Test-Path -LiteralPath $hotkeyPath) {
            $hotkeyBackup = Join-Path $run 'user.con'
            Copy-Item -LiteralPath $hotkeyPath -Destination $hotkeyBackup
            $profileBackups[$hotkeyPath] = $hotkeyBackup
        } else {
            $hotkeyCreated = $true
        }
        $binding = 'map("f9", "root", "startRandomGame2(\"{0}\", 2, 2, {1}, 0)")' -f $MapScript, $Seed
        $resume = 'map("f8", "root", "pause(0, true)")'
        Add-Content -LiteralPath $hotkeyPath -Value '',$binding,$resume -Encoding utf8
    }
    $env:SteamAppId = '1934680'
    $env:SteamGameId = '1934680'
    $startedAt = [datetime]::UtcNow
    if (Get-Process -Name AoMRT_s,AoMRT -ErrorAction SilentlyContinue) {
        throw 'Retold started while preparing the test.'
    }
    $game = [AomTestDesktop]::Start($exe, '+noIntroCinematics', (Split-Path -Parent $exe), $desktopName)
    Write-Host "Started PID $($game.Id) on $desktopName. Input desktop: $inputBefore."
    $windowSeen = $false
    $startupConfirmed = $false
    $deadline = (Get-Date).AddSeconds($TimeoutSeconds)
    do {
        $windows = @(Get-TestWindows)
        if (!$windowSeen -and $windows.Count) {
            $windows | Format-Table Pid,Desktop,Title | Out-Host
            $windowSeen = $true
        }
        $file = Get-Item -LiteralPath $log -ErrorAction SilentlyContinue
        if ($file -and $file.LastWriteTimeUtc -ge $startedAt) {
            $testLogFresh = $true
            $lines = @(Get-Content -LiteralPath $log -Encoding utf8)
            $menuReady = $lines -match 'ModeTrack - entering mode: 1 \(Pregame\)'
            # The mode transition precedes completion of menu setup and account login.
            $inputReady = !$MapScript -or (($lines -match 'APregame : EnterMode : End') -and
                ($lines -match 'Account Event - New State: LoggedIn,'))
            # The next startup phase establishes that the entire mod list has been written.
            $modScanReady = ($lines -match 'Enabled Mods:\s*(None)?\s*$') -and
                ($lines -match 'Game locale:|Initialize ImGui')
            if ($windowSeen -and $inputReady -and ($menuReady -or ($StopAfterModScan -and $modScanReady))) {
                $profileLine = @($lines -match 'Mod Status File Path: ' | Select-Object -Last 1)
                if (!$profileLine.Count -or ($profileLine[0] -replace '^.*Mod Status File Path: ', '').Trim() -ne $status.FullName) {
                    throw 'The startup log did not confirm the requested profile.'
                }
                $loaded = @(foreach ($line in $lines) {
                    if ($line -match ':\s+(\d+) "(.*)" Crc: \d+ CrcFromInstall: ') {
                        "$($Matches[1]) $($Matches[2])"
                    }
                })
                $expected = @($requested | ForEach-Object { "$($_.Priority) $($_.Title)" })
                if ((($loaded | Sort-Object) -join "`n") -cne (($expected | Sort-Object) -join "`n")) {
                    throw "Retold used a different mod list. Expected [$($expected -join ', ')], loaded [$($loaded -join ', ')]. See MythLog.txt."
                }
                $lines | Select-String 'Version: 100|Mod Status File|Enabled Mods|CrcFromInstall|Data CRC|Pregame\) from' | ForEach-Object Line
                Write-Host "Verified exact mod list. Main menu reached: $([bool]$menuReady)."
                if (!$MapScript) { return }
                $startupConfirmed = $true
                break
            }
        }
        if ($game.HasExited) { throw "Retold exited during startup with code $($game.ExitCode)." }
        Start-Sleep -Milliseconds 250
    } while ((Get-Date) -lt $deadline)
    if (!$startupConfirmed) { throw "Retold startup was not confirmed within $TimeoutSeconds seconds." }

    $mapCode = "MAP CODE: '[^']*/$([regex]::Escape($MapScript))/$Seed/2/"
    $deadline = (Get-Date).AddSeconds($TimeoutSeconds)
    $nextRequest = (Get-Date).AddSeconds(2)
    $requests = 0
    do {
        $null = Get-TestWindows
        if ($game.HasExited) { throw "Retold exited while opening the match with code $($game.ExitCode)." }
        $lines = @(Get-Content -LiteralPath $log -Encoding utf8)
        $entry = @($lines -match ($simulationStamp + 'entering mode: 13 \(SinglePlayer\)') | Select-Object -Last 1)
        if ($entry.Count -and $lines -match $mapCode) {
            [void]($entry[0] -match $simulationStamp)
            $matchStartedAt = [long]$Matches[1]
            $lines | Select-String $mapCode,'entering mode: 13 \(SinglePlayer\)' | ForEach-Object Line
            break
        }
        # Retry only while the fresh log still shows the main menu as the current mode.
        if ($requests -lt 3 -and (Get-Date) -ge $nextRequest -and
            !($lines -match 'ModeTrack - leaving mode: 1 \(Pregame\)')) {
            [AomTestDesktop]::StartBoundMatch((Get-TestMainWindow), $game.Id)
            $requests++
            Write-Host "Requested $MapScript with seed $Seed (attempt $requests)."
            $nextRequest = (Get-Date).AddSeconds(3)
        }
        Start-Sleep -Milliseconds 250
    } while ((Get-Date) -lt $deadline)
    if ($null -eq $matchStartedAt) { throw "No matching SinglePlayer start for $MapScript and seed $Seed." }

    if ($MatchStartOnly) { return }
    Start-Sleep -Milliseconds 500
    [AomTestDesktop]::ResumeBoundMatch((Get-TestMainWindow), $game.Id)
    Write-Host 'Requested resume in SinglePlayer.'
    $observeUntil = (Get-Date).AddSeconds($ObserveSeconds)
    do {
        $null = Get-TestWindows
        if ($game.HasExited) { throw "Retold exited during match observation with code $($game.ExitCode)." }
        Start-Sleep -Milliseconds 250
    } while ((Get-Date) -lt $observeUntil)
    $matchObserved = $true
} finally {
    try {
        if ($game -and !$game.HasExited) {
            foreach ($window in [AomTestDesktop]::Windows($desktop)) {
                if ($window.Pid -eq $game.Id -and $window.Title -eq 'Age of Mythology: Retold') {
                    if (![AomTestDesktop]::RequestClose([IntPtr]$window.Handle)) {
                        Write-Warning "Could not post WM_CLOSE to test window $($window.Handle)."
                    }
                }
            }
            if (!$game.WaitForExit(15000)) {
                Write-Warning "Window close timed out. Ending owned test PID $($game.Id)."
                $game.Kill()
                [void]$game.WaitForExit(4000)
            } else {
                Write-Host "Window close exit code: $($game.ExitCode)."
            }
        }
        if (Get-Process -Name AoMRT_s,AoMRT -ErrorAction SilentlyContinue) {
            throw "Retold remains active. If present, keep the backup at $backup for recovery after exit."
        }
        $restoreErrors = [Collections.Generic.List[string]]::new()
        if ($restoreStatus) {
            $profileBackups[$status.FullName] = $backup
            try {
                Copy-Item -LiteralPath $status.FullName -Destination (Join-Path $run 'post-test-mod-status.json')
            } catch {
                $restoreErrors.Add("Could not archive post-test mod status. $_")
            }
        }
        foreach ($path in $profileBackups.Keys) {
            $saved = $profileBackups[$path]
            try {
                $expectedHash = if ($path -eq $status.FullName) { $original.Hash } else { (Get-FileHash -LiteralPath $saved).Hash }
                Copy-Item -LiteralPath $saved -Destination $path -Force
                if ((Get-FileHash -LiteralPath $path).Hash -ne $expectedHash) {
                    throw 'Restored bytes do not match the backup.'
                }
                Write-Host "Restored $([IO.Path]::GetFileName($path)) byte for byte."
            } catch {
                $restoreErrors.Add("Could not restore $path. Backup: $saved. $_")
            }
        }
        if ($hotkeyCreated -and (Test-Path -LiteralPath $hotkeyPath)) {
            try { Remove-Item -LiteralPath $hotkeyPath } catch { $restoreErrors.Add("Could not remove temporary user.con. $_") }
        }
        if ($game -and (Test-Path -LiteralPath $replayRoot)) {
            try {
                $activeReplays = @(Get-ChildItem -LiteralPath $replayRoot -File | Where-Object Name -Match $replayName)
                $changedReplays = @(foreach ($replay in $activeReplays) {
                    if (!$replayBackups.ContainsKey($replay.Name) -or
                        (Get-FileHash -LiteralPath $replay.FullName).Hash -ne $replayBackups[$replay.Name].Hash) {
                        $replay
                    }
                })
                if ($changedReplays.Count) {
                    $testReplayRoot = (New-Item -ItemType Directory -Path (Join-Path $run 'replays-after')).FullName
                    foreach ($replay in $changedReplays) {
                        Copy-Item -LiteralPath $replay.FullName -Destination $testReplayRoot
                        if (!$replayBackups.ContainsKey($replay.Name)) { Remove-Item -LiteralPath $replay.FullName }
                    }
                }
                foreach ($name in $replayBackups.Keys) {
                    $saved = $replayBackups[$name]
                    $path = Join-Path $replayRoot $name
                    if (!(Test-Path -LiteralPath $path) -or (Get-FileHash -LiteralPath $path).Hash -ne $saved.Hash) {
                        Copy-Item -LiteralPath $saved.Path -Destination $path -Force
                    }
                    if ((Get-FileHash -LiteralPath $path).Hash -ne $saved.Hash) { throw "Replay restore hash mismatch: $path" }
                }
                Write-Host 'Original automatic replay slots verified.'
            } catch {
                $restoreErrors.Add("Could not verify or restore automatic replays. Backups: $replayBackupRoot. $_")
            }
        }
        if ($testLogFresh) {
            try {
                Copy-Item -LiteralPath $log -Destination (Join-Path $run 'MythLog.txt')
            } catch {
                $restoreErrors.Add("Could not archive MythLog.txt. $_")
            }
        }
        if ($restoreErrors.Count) { throw ($restoreErrors -join [Environment]::NewLine) }
    } finally {
        $env:SteamAppId = $oldAppId
        $env:SteamGameId = $oldGameId
        [void][AomTestDesktop]::CloseDesktop($desktop)
        if ($game) { $game.Dispose() }
    }
}
if ($matchObserved) {
    $end = @(Get-Content -LiteralPath (Join-Path $run 'MythLog.txt') -Encoding utf8 |
        Where-Object { $_ -match ($simulationStamp + 'leaving mode: 13 \(SinglePlayer\)') } |
        Select-Object -First 1)
    if (!$end.Count -or !($end[0] -match $simulationStamp)) {
        throw 'The test log has no timestamped SinglePlayer exit.'
    }
    $advanced = [long]$Matches[1] - $matchStartedAt
    if ($advanced -le 0) { throw 'The game clock did not advance after entering SinglePlayer.' }
    Write-Host "SinglePlayer game clock advanced by $advanced ms. This confirms match startup and simulation progress."
}

#requires -Version 7.3
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $GameDirectory,
    [Parameter(Mandatory)] [string] $SnapshotPath,
    [Parameter(Mandatory)] [string] $StatusPath,
    [Parameter(Mandatory)] [string] $RunDirectory,
    [switch] $CatalogCoverage,
    [switch] $ReloadQuickSave,
    [switch] $CaptureScreenshot,
    [int[]] $HoverClientPoint
)

$ErrorActionPreference = 'Stop'
$status = Get-Item -LiteralPath $StatusPath
$mods = $status.Directory
if ($status.Name -ne 'myth-mod-status.json' -or $mods.Name -ne 'mods' -or $mods.LinkType) {
    throw 'Select the original status file in the physical mods directory of the Steam profile.'
}
if ((Test-Path -LiteralPath $RunDirectory) -or (Get-Process AoMRT_s,AoMRT -ErrorAction SilentlyContinue)) {
    throw 'Close Retold and select a new run directory.'
}

$originalHash = (Get-FileHash -LiteralPath $status.FullName).Hash
$profile = $mods.Parent.FullName
$id = [guid]::NewGuid().ToString('N')
$stage = Join-Path $profile "mods-serpui-stage-$id"
$held = Join-Path $profile "mods-serpui-held-$id"
if ($mods.FullName -ne (Join-Path $profile 'mods') -or
    (Test-Path -LiteralPath $stage) -or (Test-Path -LiteralPath $held)) {
    throw 'Unexpected profile staging paths.'
}

$registry = Get-Content -LiteralPath $status.FullName -Raw | ConvertFrom-Json -AsHashtable -Depth 100
$registry.Actions = @()
$bridgeTitle = 'Random Map XS Bridge'
$moduleTitles = @('SerpUI Live Test', 'XS Bridge Example')
$titles = @($bridgeTitle) + $moduleTitles
$entries = @(for ($i = 0; $i -lt $titles.Count; $i++) {
    @{
        Title = $titles[$i]
        Author = ''
        Description = ''
        Path = "local\$($titles[$i])\"
        WorkshopID = 0
        LastUpdate = '0'
        InstallTime = '0'
        Priority = $i + 1
        Enabled = $true
    }
})
$registry.Mods = @($entries | Select-Object -Skip 1)
$null = New-Item -ItemType Directory -Path (Join-Path $stage 'local')
$buildOptions = @{
    InstallRoot = $GameDirectory
    SnapshotPath = (Resolve-Path -LiteralPath $SnapshotPath).Path
    OutputRoot = Join-Path $stage 'local/SerpUI Live Test'
    Acceptance = $true
    Automation = !$CatalogCoverage
}
if ($CatalogCoverage) { $buildOptions.CatalogCoverage = $true }
& (Join-Path $PSScriptRoot '../SerpUI/Build-SerpUILive.ps1') @buildOptions
$bridgeSource = Join-Path $PSScriptRoot '../Random Map XS Bridge'
Copy-Item -LiteralPath (Join-Path $bridgeSource 'Example') -Destination (Join-Path $stage 'local/XS Bridge Example') -Recurse
$stagedStatus = Join-Path $stage $status.Name
$bridgeOutput = Join-Path $stage "local/$bridgeTitle"
[IO.File]::WriteAllText($stagedStatus, ($registry | ConvertTo-Json -Compress -Depth 100))
& (Join-Path $bridgeSource 'Build-XSBridge.ps1') -InstallRoot $GameDirectory -StatusPath $stagedStatus -OutputRoot $bridgeOutput
$registry.Mods = $entries
[IO.File]::WriteAllText($stagedStatus, ($registry | ConvertTo-Json -Compress -Depth 100))

if ((Get-Process AoMRT_s,AoMRT -ErrorAction SilentlyContinue) -or
    (Get-FileHash -LiteralPath $status.FullName).Hash -ne $originalHash) {
    throw 'The profile changed while preparing the test.'
}
$installed = $false
[IO.Directory]::Move($mods.FullName, $held)
try {
    [IO.Directory]::Move($stage, $mods.FullName)
    $installed = $true
    $runOptions = @{
        GameDirectory = $GameDirectory
        StatusPath = $status.FullName
        RunDirectory = $RunDirectory
        Enable = @($titles | ForEach-Object { "local\$_" })
        MapScript = 'ghost_lake.xs'
        ObserveSeconds = if ($CatalogCoverage) { 55 } else { 27 }
        CaptureQuickSave = $true
    }
    if ($ReloadQuickSave) { $runOptions.ReloadQuickSave = $true }
    if ($CaptureScreenshot) { $runOptions.CaptureScreenshot = $true }
    if ($HoverClientPoint.Count) { $runOptions.HoverClientPoint = $HoverClientPoint }
    & (Join-Path $PSScriptRoot 'Invoke-AomInGameTest.ps1') @runOptions
} finally {
    if ($installed) {
        if (Get-Process AoMRT_s,AoMRT -ErrorAction SilentlyContinue) {
            throw "Retold is still running. The original mods directory is at $held."
        }
        [IO.Directory]::Move($mods.FullName, $stage)
    }
    [IO.Directory]::Move($held, $mods.FullName)
    if ((Get-FileHash -LiteralPath $status.FullName).Hash -ne $originalHash) {
        throw 'Restored mod registry hash mismatch.'
    }
}
$verify = Join-Path $PSScriptRoot 'Test-SerpUILiveSave.ps1'
$snapshot = @{}
if ($CatalogCoverage) { $snapshot.CatalogSnapshot = $buildOptions.SnapshotPath }
& $verify -SavePath (Join-Path $RunDirectory 'match-quicksave.mythsav') -BridgeExample @snapshot
if ($ReloadQuickSave) {
    & $verify -SavePath (Join-Path $RunDirectory 'match-reloaded.mythsav') -Reloaded -BridgeExample @snapshot
}

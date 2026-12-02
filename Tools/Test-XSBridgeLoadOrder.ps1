#requires -Version 7.3
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $GameDirectory,
    [Parameter(Mandatory)] [string] $StatusPath,
    [Parameter(Mandatory)] [string] $RunDirectory
)

$ErrorActionPreference = 'Stop'
$status = Get-Item -LiteralPath $StatusPath
$mods = $status.Directory
if ($status.Name -ne 'myth-mod-status.json' -or $mods.Name -ne 'mods' -or $mods.LinkType) {
    throw 'Select the original registry in the physical mods directory of the Steam profile.'
}
if ((Test-Path -LiteralPath $RunDirectory) -or (Get-Process AoMRT_s,AoMRT -ErrorAction SilentlyContinue)) {
    throw 'Close Retold and select a new run directory.'
}

$originalHash = (Get-FileHash -LiteralPath $status.FullName).Hash
$id = [guid]::NewGuid().ToString('N')
$stage = Join-Path $mods.Parent.FullName "mods-xsbridge-order-stage-$id"
$held = Join-Path $mods.Parent.FullName "mods-xsbridge-order-held-$id"
if ($mods.FullName -ne (Join-Path $mods.Parent.FullName 'mods') -or
    (Test-Path -LiteralPath $stage) -or (Test-Path -LiteralPath $held)) {
    throw 'Unexpected profile staging paths.'
}

$run = (New-Item -ItemType Directory -Path $RunDirectory).FullName
$local = (New-Item -ItemType Directory -Path (Join-Path $stage 'local')).FullName
$source = Join-Path $PSScriptRoot '../XSBridge'
$consumerA = Join-Path $local 'XS Consumer A'
$consumerB = Join-Path $local 'XS Consumer B'
Copy-Item -LiteralPath (Join-Path $source 'Example') -Destination $consumerA -Recurse
Copy-Item -LiteralPath (Join-Path $source 'Example') -Destination $consumerB -Recurse
[IO.File]::WriteAllText((Join-Path $consumerA 'info.txt'), "XS Consumer A$([char]10)")
[IO.File]::WriteAllText((Join-Path $consumerB 'info.txt'), "XS Consumer B$([char]10)")
$moduleRoot = Join-Path $consumerB 'game/random_maps/lib2/rm_xs_modules'
Rename-Item -LiteralPath (Join-Path $moduleRoot 'bridge_example') -NewName 'bridge_second'
$secondEntry = Join-Path $moduleRoot 'bridge_second/entry.xs'
$secondSource = [IO.File]::ReadAllText($secondEntry).
    Replace('xsBridgeExample', 'xsBridgeSecond').
    Replace('bridge_example', 'bridge_second').
    Replace('EXAMPLE_RAN]', 'SECOND_RAN]')
[IO.File]::WriteAllText($secondEntry, $secondSource)

$buildInputs = @{
    InstallRoot = $GameDirectory
}
$bundleA = Join-Path $local 'XS Bundle A'
$bundleB = Join-Path $local 'XS Bundle B'
$builder = Join-Path $source 'Build-XSBridge.ps1'
& $builder @buildInputs -OutputRoot $bundleA -ModulePath $consumerA
& $builder @buildInputs -OutputRoot $bundleB -ModulePath $consumerB
$registryPath = 'game/random_maps/lib2/rm_xs_modules/registry.xs'
$corePath = 'game/random_maps/lib2/rm_core.xs'
$aRegistry = [IO.File]::ReadAllText((Join-Path $bundleA $registryPath))
$bRegistry = [IO.File]::ReadAllText((Join-Path $bundleB $registryPath))
& $builder @buildInputs -OutputRoot $bundleA -ModulePath @($consumerA, $consumerB)
$combined = [IO.File]::ReadAllText((Join-Path $bundleA $registryPath))
if ((Get-FileHash -LiteralPath (Join-Path $bundleA $corePath)).Hash -ne
    (Get-FileHash -LiteralPath (Join-Path $bundleB $corePath)).Hash) {
    throw 'The bundles must contain byte-identical copies of the bridge core.'
}
[IO.File]::WriteAllText((Join-Path $bundleA 'info.txt'), "XS Bundle A$([char]10)")
[IO.File]::WriteAllText((Join-Path $bundleB 'info.txt'), "XS Bundle B$([char]10)")

$registry = Get-Content -LiteralPath $status.FullName -Raw | ConvertFrom-Json -AsHashtable -Depth 100
$registry.Actions = @()
$stagedStatus = Join-Path $stage $status.Name
$cases = @(
    @{ Name = 'combined-a-first'; Bundles = @('XS Bundle A', 'XS Bundle B'); A = $combined; B = $combined; Expected = @('EXAMPLE','SECOND') }
    @{ Name = 'combined-b-first'; Bundles = @('XS Bundle B', 'XS Bundle A'); A = $combined; B = $combined; Expected = @('EXAMPLE','SECOND') }
    @{ Name = 'split-a-first'; Bundles = @('XS Bundle A', 'XS Bundle B'); A = $aRegistry; B = $bRegistry; Expected = @('EXAMPLE') }
    @{ Name = 'split-b-first'; Bundles = @('XS Bundle B', 'XS Bundle A'); A = $aRegistry; B = $bRegistry; Expected = @('SECOND') }
    @{ Name = 'consumers-only'; Bundles = @(); A = $aRegistry; B = $bRegistry; Expected = @() }
)

if ((Get-Process AoMRT_s,AoMRT -ErrorAction SilentlyContinue) -or
    (Get-FileHash -LiteralPath $status.FullName).Hash -ne $originalHash) {
    throw 'The profile changed while preparing the test.'
}
$mounted = $false
[IO.Directory]::Move($mods.FullName, $held)
try {
    [IO.Directory]::Move($stage, $mods.FullName)
    $mounted = $true
    foreach ($case in $cases) {
        $titles = $case.Bundles + @('XS Consumer A', 'XS Consumer B')
        $registry.Mods = @(for ($i = 0; $i -lt $titles.Count; $i++) {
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
        if (!$case.Bundles.Count) {
            # Keep both providers registered but disabled so discovery cannot re-enable a missing entry.
            $registry.Mods += @(
                @{ Title = 'XS Bundle A'; Path = 'local\XS Bundle A\'; Priority = 3; Enabled = $false }
                @{ Title = 'XS Bundle B'; Path = 'local\XS Bundle B\'; Priority = 4; Enabled = $false }
            )
        }
        foreach ($letter in 'A','B') {
            [IO.File]::WriteAllText((Join-Path $mods.FullName "local/XS Bundle $letter/$registryPath"), $case[$letter])
        }
        [IO.File]::WriteAllText((Join-Path $mods.FullName $status.Name), ($registry | ConvertTo-Json -Compress -Depth 100))
        $caseRun = Join-Path $run $case.Name
        $options = @{
            GameDirectory = $GameDirectory
            StatusPath = $status.FullName
            RunDirectory = $caseRun
            MapScript = 'ghost_lake.xs'
            ObserveSeconds = 6
            CaptureQuickSave = $true
            Enable = @($titles | ForEach-Object { "local\$_" })
        }
        & (Join-Path $PSScriptRoot 'Invoke-AomInGameTest.ps1') @options

        $save = [IO.File]::ReadAllBytes((Join-Path $caseRun 'match-quicksave.mythsav'))
        if ($save.Length -le 8 -or [Text.Encoding]::ASCII.GetString($save, 0, 4) -cne 'l33t') {
            throw 'Unexpected Retold save header.'
        }
        $length = [BitConverter]::ToInt32($save, 4)
        if ($length -le 0 -or $length -gt 128MB) { throw 'Unexpected expanded save size.' }
        $payload = [byte[]]::new($length)
        $stream = [IO.MemoryStream]::new($save, 8, $save.Length - 8)
        $compressed = [IO.Compression.ZLibStream]::new($stream, [IO.Compression.CompressionMode]::Decompress)
        try { $compressed.ReadExactly($payload) } finally { $compressed.Dispose(); $stream.Dispose() }
        $results = [regex]::Matches([Text.Encoding]::Latin1.GetString($payload), '\[XS_BRIDGE_(EXAMPLE|SECOND)_RAN\](?<time>\d+)')
        $actual = @($results | Where-Object { [int]$_.Groups['time'].Value -ge 3000 } |
            ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique)
        if (($actual -join ',') -cne ($case.Expected -join ',')) {
            throw "$($case.Name): expected [$($case.Expected -join ', ')], observed [$($actual -join ', ')]."
        }
        Write-Output "$($case.Name) passed. Runtime markers: [$($actual -join ', ')]."
    }
} finally {
    if ($mounted) {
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

#requires -Version 7.3
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $SavePath,
    [string] $CatalogSnapshot,
    [string] $GameSnapshot = (Join-Path $PSScriptRoot '../../../game_current'),
    [switch] $Reloaded,
    [switch] $BridgeExample,
    [ValidateSet('Present', 'Absent')] [string] $AutoExample
)

$ErrorActionPreference = 'Stop'
$file = Get-Item -LiteralPath $SavePath
if ($file.Extension -ne '.mythsav') { throw 'Select the captured .mythsav file.' }

# The verified Retold build prefixes the zlib stream with l33t and its expanded size.
$stream = $file.OpenRead()
try {
    $header = [byte[]]::new(8)
    $stream.ReadExactly($header)
    if ([Text.Encoding]::ASCII.GetString($header, 0, 4) -cne 'l33t') {
        throw 'Unexpected Retold save header.'
    }
    $size = [BitConverter]::ToInt32($header, 4)
    if ($size -le 0 -or $size -gt 128MB) { throw 'Unexpected expanded save size.' }
    $expanded = [byte[]]::new($size)
    $compressed = [IO.Compression.ZLibStream]::new($stream, [IO.Compression.CompressionMode]::Decompress)
    try {
        $compressed.ReadExactly($expanded)
        if ($compressed.ReadByte() -ne -1) { throw 'Expanded save exceeds its header size.' }
    } finally {
        $compressed.Dispose()
    }
} finally {
    $stream.Dispose()
}

# Latin-1 maps one character to each byte, including offsets into UTF-16 fields.
$payload = [Text.Encoding]::Latin1.GetString($expanded)

function Test-NativeTooltip($Power, [string]$Details) {
    $title = [Text.Encoding]::Latin1.GetString([Text.Encoding]::Unicode.GetBytes($Power.Title))
    $prefix = $Power.Description + "`n`n"
    if ($Details) {
        $visible = [Collections.Generic.List[string]]::new()
        $remaining = 255 - $prefix.Length
        foreach ($line in $Details.Split("`n")) {
            if ($line.Length -le $remaining) {
                $visible.Add($line)
                $remaining -= $line.Length + 1
            }
        }
        if (!$visible.Count) { throw "No expected extra line fits the $($Power.Title) tooltip." }
        $Details = $visible -join "`n"
    }
    $index = 0
    while (($index = $payload.IndexOf($title, $index, [StringComparison]::Ordinal)) -ge 0) {
        $lengthOffset = $index + $title.Length
        $index = $lengthOffset
        if ($lengthOffset + 4 -gt $expanded.Length) { break }
        $length = [BitConverter]::ToInt32($expanded, $lengthOffset)
        if ($length -lt $prefix.Length -or $length -gt 255 -or $lengthOffset + 4 + 2 * $length -gt $expanded.Length) { continue }
        $text = [Text.Encoding]::Unicode.GetString($expanded, $lengthOffset + 4, 2 * $length)
        if (!$text.StartsWith($prefix, [StringComparison]::Ordinal)) { continue }
        $extra = $text.Substring($prefix.Length)
        if ($Details) {
            if ($extra -ceq $Details -or $extra.StartsWith($Details + "`n`n", [StringComparison]::Ordinal)) { return $true }
        } elseif ($extra -match '\d' -and !$extra.Contains([char]0)) { return $true }
    }
    return $false
}
if ($BridgeExample) {
    $example = [regex]::Match($payload, '\[XS_BRIDGE_EXAMPLE_RAN\](?<time>\d+)')
    if (!$example.Success -or [int]$example.Groups['time'].Value -lt 3000) {
        throw 'The independent XS Bridge Example module did not write its runtime result.'
    }
    Write-Output "XS Bridge Example ran at $($example.Groups['time'].Value) ms."
}
if ($AutoExample) {
    $example = [regex]::Match($payload, '\[XSBRIDGE_AUTO_EXAMPLE_RAN\](?<time>\d+)')
    if ($AutoExample -eq 'Present' -and (!$example.Success -or [int]$example.Groups['time'].Value -lt 3000)) {
        throw 'The automatically discovered example did not write its runtime result.'
    }
    if ($AutoExample -eq 'Absent' -and ($example.Success -or $payload.Contains('xsBridgeAutoExampleStart'))) {
        throw 'The disabled example was still registered.'
    }
    Write-Output "Automatic example $AutoExample verified."
}
if ($CatalogSnapshot) {
    $source = & (Join-Path $PSScriptRoot '../SerpUI/Update-GodPowerTooltips.ps1') -SnapshotPath $CatalogSnapshot -Language English
    $expected = $source.Powers.Keys

    $catalog = '\[SERPUI_CATALOG\](?<results>(?:[^\[\]|=\x00]+=(?:OK|invalid|slot|empty)\|)+)\[SERPUI_DONE\]'
    $records = @([regex]::Matches($payload, $catalog).Value | Sort-Object -Unique)
    if ($records.Count -ne 1) { throw "Expected one complete catalog report, found $($records.Count)." }
    $results = [regex]::Match($records[0], $catalog).Groups['results'].Value.TrimEnd('|').Split('|')
    $reported = [Collections.Generic.Dictionary[string,string]]::new([StringComparer]::Ordinal)
    foreach ($result in $results) {
        $name, $outcome = $result.Split('=', 2)
        $reported.Add($name, $outcome)
    }
    $failed = @(foreach ($name in $expected) {
        if (!$reported.ContainsKey($name)) { "$name=missing" }
        elseif ($reported[$name] -cne 'OK') { "$name=$($reported[$name])" }
    })
    if ($failed.Count -or $reported.Count -ne $expected.Count) {
        throw "Catalog reported $($reported.Count) of $($expected.Count) expected entries. Failures: $($failed -join ', ')."
    }
    $missingNative = @(foreach ($name in $expected) {
        $description = $source.Translations.English[$name].Description
        # This build's Peach Blossom Spring has only a recast row and generated
        # base rows. Its stock description leaves room for none of them.
        if ($name -eq 'ThePeachBlossomSpring' -and 255 - $description.Length - 2 -lt 'First recast cost (base): 0 favor'.Length) { continue }
        if (!(Test-NativeTooltip $source.Translations.English[$name])) { $name }
    })
    if ($missingNative.Count) { throw "Missing or invalid native rollover: $($missingNative -join ', ')." }
    Write-Output "SerpUI Live catalog passed for all $($expected.Count) powers, with native rollover checks where extra text fits."
    return
}

$reportPattern = '\[SERPUI_ACTUAL\](?<baseline>[^|\x00]*)\|Bolt=(?<bolt>[^|\x00]*)' +
    '\|Restoration=(?<before>[^|\x00]*)\|Charges=(?<charges>\d+)\|Duration=(?<duration>-?\d+)' +
    '\|After=(?<after>[^|\x00]*)\|Remaining=(?<remaining>-?\d+)\|Control=(?<control>[^|\x00]*)' +
    '\|Pestilence=(?<pestilence>[^|\x00]*)(?:\|CurrentBolt=(?<currentBolt>[^|\x00]*))?\[SERPUI_END\]'
$reports = @([regex]::Matches($payload, $reportPattern).Value | Sort-Object -Unique)
if ($reports.Count -ne 1) { throw "Expected one runtime report in the captured save, found $($reports.Count)." }
$report = [regex]::Match($reports[0], $reportPattern)
Write-Host $report.Value

$duration = [int]$report.Groups['duration'].Value
$checks = [ordered]@{
    baseline = 'Live divine damage per hit: 10000\nFirst recast cost (base): 55 favor'
    bolt = 'Live divine damage per hit: 4321\nFirst recast cost (base): 55 favor'
    before = 'Live radius: 37 m\nConfigured duration (base): 9 s\nFirst recast cost (base): 73 favor'
    charges = '2'
    after = 'Live radius: 37 m\nLast observed active time: ' + $duration + ' ms\nFirst recast cost (base): 73 favor'
    control = '10000'
}
foreach ($key in $checks.Keys) {
    if ($report.Groups[$key].Value -cne $checks[$key]) { throw "Unexpected runtime result for $key." }
}
if ($duration -lt 8800 -or $duration -gt 9200) { throw "Unexpected observed duration: $duration ms." }
if (!$report.Groups['pestilence'].Value.StartsWith('Live radius: 50 m\n', [StringComparison]::Ordinal)) {
    throw 'Unexpected Pestilence radius.'
}

# Also require the title and rollover to appear together in the saved player data.
$bolt = if ($Reloaded) { $report.Groups['currentBolt'].Value } else { $report.Groups['bolt'].Value }
if ($Reloaded -and $bolt -cne 'Live divine damage per hit: 6789\nFirst recast cost (base): 55 favor') {
    throw 'The post-reload save is missing the newly updated Bolt damage.'
}
$rollovers = @{ Bolt = $bolt; Restoration = $report.Groups['after'].Value; Pestilence = $report.Groups['pestilence'].Value }
$source = & (Join-Path $PSScriptRoot '../SerpUI/Update-GodPowerTooltips.ps1') -SnapshotPath $GameSnapshot -Language English
foreach ($power in $rollovers.GetEnumerator()) {
    $rollover = $power.Value.Replace('\n', [string][char]10)
    if (!(Test-NativeTooltip $source.Translations.English[$power.Key] $rollover)) {
        throw "The saved player data is missing the live $($power.Key) tooltip."
    }
}
Write-Output "SerpUI Live passed. Restoration active for $duration ms."

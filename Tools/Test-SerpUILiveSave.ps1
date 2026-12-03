#requires -Version 7.3
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $SavePath,
    [string] $CatalogSnapshot,
    [hashtable] $ExpectedSlotText,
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

function Assert-SlotText([int]$Slot, [string]$Expected) {
    if ($Slot -notin 0..3 -or !$Expected) { throw 'Expected a slot from 0 to 3 and a text prefix.' }
    $name = [Text.Encoding]::Latin1.GetString([Text.Encoding]::Unicode.GetBytes("SerpUI.GodPowerSlot.$Slot"))
    $matches = 0
    $index = 0
    while (($index = $payload.IndexOf($name, $index, [StringComparison]::Ordinal)) -ge 0) {
        $position = $index + $name.Length + 13
        $index += $name.Length
        # Retold 19.17020 and 19.18883 save the prompt coordinates and then the UTF-16 text.
        if ($position + 16 -gt $expanded.Length -or
            [BitConverter]::ToSingle($expanded, $position) -ne (-19421 - $Slot) -or
            [BitConverter]::ToSingle($expanded, $position + 8) -ne -19420) { continue }
        $length = [BitConverter]::ToInt32($expanded, $position + 12)
        if ($length -le 0 -or $length -gt 8192 -or $position + 16 + 2 * $length -gt $expanded.Length) { continue }
        $text = [Text.Encoding]::Unicode.GetString($expanded, $position + 16, 2 * $length)
        if (!$text.StartsWith($Expected, [StringComparison]::Ordinal)) { throw "Unexpected text in HUD slot $Slot." }
        $matches++
    }
    if ($matches -ne 1) { throw "Expected one HUD text record for slot $Slot. Found $matches." }
}
if ($ExpectedSlotText) {
    foreach ($entry in $ExpectedSlotText.GetEnumerator()) { Assert-SlotText $entry.Key $entry.Value }
    Write-Output "Verified persisted HUD text for $($ExpectedSlotText.Count) Godpower slots."
    return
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
    Write-Output "SerpUI Live catalog passed for all $($expected.Count) powers."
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

$iconMarkup = '<icon=\\?"\(\d+(?:,\d+)?\)\(resources/[A-Za-z0-9_./-]+\.png\)\\?"> '
$duration = [int]$report.Groups['duration'].Value
$checks = [ordered]@{
    baseline = '- Divine damage per hit: 10000\n- First recast cost: 55 favor'
    bolt = '- Divine damage per hit: 4321\n- First recast cost: 55 favor'
    before = '- Radius: 37 m\n- Configured duration: 9 s (base value)\n- First recast cost: 73 favor'
    charges = '2'
    after = '- Radius: 37 m\n- Last observed active time: ' + $duration + ' ms\n- First recast cost: 73 favor'
    control = '10000'
}
foreach ($key in $checks.Keys) {
    $plain = $report.Groups[$key].Value -replace $iconMarkup, ''
    if ($plain -cne $checks[$key]) { throw "Unexpected runtime result for $key." }
}
if ($duration -lt 8800 -or $duration -gt 9200) { throw "Unexpected observed duration: $duration ms." }
if (!$report.Groups['pestilence'].Value.StartsWith('- Radius: 50 m\n', [StringComparison]::Ordinal)) {
    throw 'Unexpected Pestilence radius.'
}

# Also require each published result in the saved HUD prompt for the fixture's slot.
$bolt = if ($Reloaded) { $report.Groups['currentBolt'].Value } else { $report.Groups['bolt'].Value }
if ($Reloaded -and ($bolt -replace $iconMarkup, '') -cne '- Divine damage per hit: 6789\n- First recast cost: 55 favor') {
    throw 'The post-reload save is missing the newly updated Bolt damage.'
}
$slots = @{ 0 = $report.Groups['after'].Value; 1 = $bolt; 2 = $report.Groups['pestilence'].Value }
foreach ($slot in $slots.GetEnumerator()) {
    Assert-SlotText $slot.Key $slot.Value.Replace('\n', [string][char]10).Replace('\"', '"')
}
Write-Output "SerpUI Live passed. Restoration active for $duration ms."

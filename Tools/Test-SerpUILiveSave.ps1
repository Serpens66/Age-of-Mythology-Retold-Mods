#requires -Version 7.3
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $SavePath,
    [string] $CatalogSnapshot,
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
    $data = Join-Path (Resolve-Path -LiteralPath $CatalogSnapshot).Path 'game/data'
    $gameplay = Join-Path $data 'gameplay'
    $manifest = [xml](Get-Content -LiteralPath (Join-Path $gameplay 'powers.xml') -Raw)
    $strings = Get-Content -LiteralPath (Join-Path $data 'strings/English/string_table.txt') -Raw
    $stringIds = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
    foreach ($entry in [regex]::Matches($strings, '(?m)^\s*ID\s*=\s*"(?<id>[^"]+)"')) {
        $null = $stringIds.Add($entry.Groups['id'].Value)
    }
    $expected = foreach ($include in $manifest.SelectNodes('/powers/include')) {
        if ($include.InnerText -notlike '*.godpowers') { continue }
        $definitions = [xml](Get-Content -LiteralPath (Join-Path $gameplay $include.InnerText) -Raw)
        foreach ($power in $definitions.SelectNodes('/powers/power[@godpower][normalize-space(icon) and normalize-space(displaynameid)]')) {
            if ($stringIds.Contains($power.SelectSingleNode('displaynameid')?.InnerText) -and
                $stringIds.Contains($power.SelectSingleNode('rolloverid')?.InnerText)) {
                $power.GetAttribute('name')
            }
        }
    }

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
        $title = [Text.Encoding]::Latin1.GetString([Text.Encoding]::Unicode.GetBytes($name + ' [Live]'))
        $offset = $payload.IndexOf($title, [StringComparison]::Ordinal)
        if ($offset -lt 0) { $name; continue }
        $lengthOffset = $offset + $title.Length
        if ($lengthOffset + 4 -gt $expanded.Length) { $name; continue }
        $length = [BitConverter]::ToInt32($expanded, $lengthOffset)
        if ($length -le 0 -or $length -gt 4096 -or $lengthOffset + 4 + 2 * $length -gt $expanded.Length) {
            $name
            continue
        }
        $text = [Text.Encoding]::Unicode.GetString($expanded, $lengthOffset + 4, 2 * $length)
        if ($text -notmatch '\d' -or $text -match '[\x00\\]') { $name }
    })
    if ($missingNative.Count) { throw "Missing or invalid native rollover: $($missingNative -join ', ')." }
    Write-Output "SerpUI Live catalog passed for all $($expected.Count) display-ready powers and native rollovers."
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
foreach ($power in $rollovers.GetEnumerator()) {
    $name = $power.Key + ' [Live]'
    $rollover = $power.Value.Replace('\n', [string][char]10)
    $native = [Text.Encoding]::Latin1.GetString([Text.Encoding]::Unicode.GetBytes($name)) +
        [Text.Encoding]::Latin1.GetString([BitConverter]::GetBytes($rollover.Length)) +
        [Text.Encoding]::Latin1.GetString([Text.Encoding]::Unicode.GetBytes($rollover))
    if (!$payload.Contains($native, [StringComparison]::Ordinal)) {
        throw "The saved player data is missing the live $($power.Key) tooltip."
    }
}
Write-Output "SerpUI Live passed. Restoration active for $duration ms."

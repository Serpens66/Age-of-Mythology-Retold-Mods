[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string]$InstallRoot,

    [Parameter(Mandatory)]
    [string]$SnapshotPath,

    [Parameter(Mandatory)]
    [string]$OutputRoot,

    [switch]$Acceptance
)

$ErrorActionPreference = 'Stop'
$encoding = [Text.UTF8Encoding]::new($false)
$install = Get-Item -LiteralPath $InstallRoot
$snapshot = (Resolve-Path -LiteralPath $SnapshotPath).Path
$output = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputRoot)
if (Test-Path -LiteralPath $output) {
    throw "Output folder already exists: $output"
}

$corePath = 'game/random_maps/lib2/rm_core.xs'
$source = Join-Path $install.FullName $corePath
$coreHash = (Get-FileHash -LiteralPath $source).Hash
$manifest = Join-Path $install.Parent.Parent.FullName 'appmanifest_1934680.acf'
$manifestText = Get-Content -LiteralPath $manifest -Raw
if ($manifestText -notmatch '(?m)^\s*"buildid"\s+"23996698"\s*$' -or
    $coreHash -ne '65ABC886982AAFE680BD5E008C1B9A36BAC47043F8329D5A6A77E3D65F0EC784') {
    throw 'SerpUI Live needs the verified Steam 23996698 / Retold 19.17020 map library. Rebase and recheck the hook for this build.'
}

function Quote-Xs([string]$Value) {
    return '"' + $Value.Replace('\', '\\').Replace('"', '\"') + '"'
}

$greek = [xml](Get-Content -LiteralPath (Join-Path $snapshot 'game/data/gameplay/god_powers/greek.godpowers') -Raw)
$runtime = [Collections.Generic.List[string]]::new()
foreach ($power in 'Bolt', 'Restoration', 'Pestilence') {
    $nodes = $greek.SelectNodes("/powers/power[@name='$power']/icon")
    if ($nodes.Count -ne 1 -or [string]::IsNullOrWhiteSpace($nodes[0].InnerText)) {
        throw "Expected one stock icon for $power."
    }
    $runtime.Add("const string cSerpUILive${power}Icon = $(Quote-Xs $nodes[0].InnerText);")
}
$strike = $greek.SelectSingleNode('/powers/power[@name="Bolt"]/strikeproto').InnerText
$proto = [xml](Get-Content -LiteralPath (Join-Path $snapshot 'game/data/gameplay/proto.xml') -Raw)
if ($proto.SelectNodes("/proto/unit[@name='$strike']/protoaction[name='HandAttack']/damage[@type='Divine']").Count -ne 1) {
    throw "The Bolt lookup needs an unambiguous divine HandAttack on '$strike'."
}
$duration = $greek.SelectSingleNode('/powers/power[@name="Restoration"]/activetime').InnerText
if ($duration -notmatch '^\d+(?:\.\d+)?$') {
    throw "Invalid Restoration base duration: $duration"
}
if ($Acceptance) {
    $duration = '9'
}
$runtime.Add("const string cSerpUILiveRestorationSeconds = $(Quote-Xs $duration);")
$runtime.Add("const string cSerpUILiveBoltStrike = $(Quote-Xs $strike);")
$runtime.AddRange([string[]](Get-Content -LiteralPath (Join-Path $PSScriptRoot 'Live/Tooltips.xs')))
if ($Acceptance) {
    $runtime.AddRange([string[]](Get-Content -LiteralPath (Join-Path $PSScriptRoot 'Live/Acceptance.xs')))
}

$core = [IO.File]::ReadAllText($source)
$eol = if ($core.Contains("`r`n")) { "`r`n" } else { "`n" }
$stockMain = "mutable void main()$eol"
$stockGenerate = "   generate();$eol"
foreach ($anchor in $stockMain, $stockGenerate) {
    if ([regex]::Matches($core, [regex]::Escape($anchor)).Count -ne 1) {
        throw "Map library hook is ambiguous: $($anchor.Trim())"
    }
}
$registration = foreach ($line in $runtime) {
    '   rmTriggerAddScriptLine(' + (Quote-Xs $line) + ');'
}
$function = @('void serpUILiveRegister()', '{') + $registration + @('}', '', '')
$generatedCore = $core.Replace($stockGenerate, "$stockGenerate   serpUILiveRegister();$eol")
$generatedCore = $generatedCore.Replace($stockMain, ($function -join $eol) + $stockMain)

# Build in a temporary directory first so a failed generation cannot leave a partial mod.
$stage = Join-Path ([IO.Path]::GetTempPath()) ('SerpUI-Live-' + [guid]::NewGuid().ToString('N'))
$null = New-Item -ItemType Directory -Path $stage
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'game') -Destination $stage -Recurse
& (Join-Path $PSScriptRoot 'Update-GodPowerTooltips.ps1') -SnapshotPath $snapshot -Build '19.17020 / 23996698' -OutputRoot $stage -Live

$coreDestination = Join-Path $stage $corePath
$null = [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($coreDestination))
[IO.File]::WriteAllText($coreDestination, $generatedCore, $encoding)

$name = 'SerpUI Live'
$notes = 'Adds player-specific live god power tooltips on compatible random maps. Use this edition by itself in place of SerpUI.'
if ($Acceptance) {
    $name = 'SerpUI Live Test'
    $notes = 'Acceptance build for Ghost Lake. The test changes Restoration data and applies a player 1 damage and cost override.'
    $fixture = Join-Path $stage 'probe-source'
    $probeBuilder = Join-Path $PSScriptRoot '../WIP test/SerpUI Live Probe/Build-ProbePayload.ps1'
    & $probeBuilder -SnapshotPath $snapshot -StagePath $fixture
    $powerFile = 'game/data/gameplay/god_powers/greek.godpowers.XMB'
    $powerDestination = Join-Path $stage $powerFile
    $null = [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($powerDestination))
    Copy-Item -LiteralPath (Join-Path $fixture $powerFile) -Destination $powerDestination
    $resolvedFixture = (Resolve-Path -LiteralPath $fixture).Path
    if ($resolvedFixture -ne (Join-Path (Resolve-Path -LiteralPath $stage).Path 'probe-source')) {
        throw 'Unexpected probe staging directory.'
    }
    Remove-Item -LiteralPath $resolvedFixture -Recurse
}
[IO.File]::WriteAllLines((Join-Path $stage 'info.txt'), @($name, '', $notes), $encoding)
Copy-Item -LiteralPath $stage -Destination $output -Recurse
Write-Output "Built $name at $output"

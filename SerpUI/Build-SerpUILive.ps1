[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string]$InstallRoot,

    [Parameter(Mandatory)]
    [string]$SnapshotPath,

    [Parameter(Mandatory)]
    [string]$OutputRoot,

    [switch]$Acceptance,

    [switch]$Automation,

    [switch]$CatalogCoverage,

    [switch]$PlugAndPlay
)

$ErrorActionPreference = 'Stop'
if (($Automation -or $CatalogCoverage) -and !$Acceptance) {
    throw 'Automated checks require the acceptance fixture.'
}
if ($Automation -and $CatalogCoverage) {
    throw 'Select the mutation or catalog acceptance check separately.'
}
$encoding = [Text.UTF8Encoding]::new($false)
$install = Get-Item -LiteralPath $InstallRoot
$snapshot = (Resolve-Path -LiteralPath $SnapshotPath).Path
$output = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputRoot)
if (Test-Path -LiteralPath $output) {
    throw "Output folder already exists: $output"
}

$manifest = Join-Path $install.Parent.Parent.FullName 'appmanifest_1934680.acf'
$manifestText = Get-Content -LiteralPath $manifest -Raw
$gameVersion = (Get-Item -LiteralPath (Join-Path $install.FullName 'AoMRT_s.exe')).VersionInfo.ProductVersion
if ($manifestText -notmatch '(?m)^\s*"buildid"\s+"23996698"\s*$' -or $gameVersion -ne '100.19.17020.0') {
    throw 'SerpUI Live needs Steam build 23996698 / Retold 19.17020 and its matching data snapshot.'
}

function Quote-Xs([string]$Value) {
    return '"' + $Value.Replace('"', '\"') + '"'
}

$gameplay = Join-Path $snapshot 'game/data/gameplay'
$powers = [xml](Get-Content -LiteralPath (Join-Path $gameplay 'powers.xml') -Raw)
$proto = [xml](Get-Content -LiteralPath (Join-Path $gameplay 'proto.xml') -Raw)
$stringTable = Join-Path $snapshot 'game/data/strings/English/string_table.txt'
$englishIDs = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
foreach ($match in [regex]::Matches([IO.File]::ReadAllText($stringTable), '(?m)^\s*ID\s*=\s*"(?<id>[^"]+)"')) {
    [void]$englishIDs.Add($match.Groups['id'].Value)
}

$catalog = [ordered]@{}
foreach ($include in $powers.SelectNodes('/powers/include')) {
    if (!$include.InnerText.EndsWith('.godpowers', [StringComparison]::OrdinalIgnoreCase)) { continue }
    $document = [xml](Get-Content -LiteralPath (Join-Path $gameplay $include.InnerText) -Raw)
    foreach ($power in $document.SelectNodes('/powers/power[@godpower][icon][displaynameid]')) {
        if (!$englishIDs.Contains($power.displaynameid) -or !$englishIDs.Contains($power.rolloverid)) {
            continue
        }
        $powerName = $power.GetAttribute('name')
        if ($powerName -notmatch '^[A-Za-z0-9_]+$' -or
            [string]::IsNullOrWhiteSpace($power.icon) -or $catalog.Contains($powerName)) {
            throw "Invalid or duplicate visible god power in $($include.InnerText): '$powerName'."
        }
        $catalog.Add($powerName, $power)
    }
}

$strike = $catalog['Bolt'].SelectSingleNode('strikeproto').InnerText
if ($proto.SelectNodes("/proto/unit[@name='$strike']/protoaction[name='HandAttack']/damage[@type='Divine']").Count -ne 1) {
    throw "The Bolt lookup needs an unambiguous divine HandAttack on '$strike'."
}

function Get-CatalogValue([Xml.XmlNode]$Node) {
    if (!$Node) { return $null }
    $value = $Node.InnerText.Trim()
    if ($value -notmatch '^-?\d+(?:\.\d+)?$') {
        throw "Invalid tooltip number '$value' at $($Node.Name) for '$powerName'."
    }
    return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture)
}

function Format-XsNumber([decimal]$Value) {
    return $Value.ToString('0.0###########################', [Globalization.CultureInfo]::InvariantCulture)
}

$runtime = [Collections.Generic.List[string]]::new()
$runtime.Add("const int cSerpUILivePowerCount = $($catalog.Count);")
$runtime.Add("const string cSerpUILiveBoltStrike = $(Quote-Xs $strike);")
$catalogLines = [Collections.Generic.List[string]]::new()
$liveCoveredRows = @{}
$damageTypes = @('Hack', 'Pierce', 'Crush', 'Divine')
$index = 0
foreach ($powerName in $catalog.Keys) {
    $power = $catalog[$powerName]
    $rows = [Collections.Generic.List[string]]::new()
    $catalogLines.Add("   serpUILivePowerNames[$index] = $(Quote-Xs $powerName);")
    $catalogLines.Add("   serpUILiveIcons[$index] = $(Quote-Xs $power.icon);")

    $radius = Get-CatalogValue ($power.SelectSingleNode('radius'))
    if ($radius -gt 0) {
        if ($Acceptance -and $powerName -eq 'Restoration') { $radius = 37 }
        $catalogLines.Add("   serpUILiveBaseRadius[$index] = $(Format-XsNumber $radius);")
        $rows.Add('STR_SERPUI_GP_RADIUS')
    }

    $duration = Get-CatalogValue ($power.SelectSingleNode('activetime'))
    # Three seconds is the common engine activation window, including instant
    # effects such as Bolt. Display longer authored windows as configured values.
    if ($duration -gt 3) {
        if ($Acceptance -and $powerName -eq 'Restoration') { $duration = 9 }
        $catalogLines.Add("   serpUILiveBaseDuration[$index] = $(Format-XsNumber $duration);")
        $rows.Add('STR_SERPUI_GP_DURATION')
        $rows.Add('STR_SERPUI_GP_ACTIVE_TIME')
    }

    $cost = Get-CatalogValue ($power.SelectSingleNode('cost'))
    if ($null -ne $cost -and $cost -ge 0) {
        $catalogLines.Add("   serpUILiveBaseCost[$index] = $(Format-XsNumber $cost);")
        $rows.Add('STR_SERPUI_GP_COST_BASE')
    }

    $attackProto = $power.SelectSingleNode('strikeproto|attackproto')
    if ($attackProto -and $attackProto.InnerText -match '^[A-Za-z0-9_]+$') {
        $unitName = $attackProto.InnerText
        $actions = $proto.SelectNodes("/proto/unit[@name='$unitName']/protoaction[name='HandAttack']")
        if ($actions.Count -eq 1) {
            $catalogLines.Add("   serpUILiveDamageProto[$index] = kbProtoUnitGetID($(Quote-Xs $unitName));")
            for ($damage = 0; $damage -lt $damageTypes.Count; $damage++) {
                $damageType = $damageTypes[$damage]
                $nodes = $actions[0].SelectNodes("damage[@type='$damageType']")
                if ($nodes.Count -ne 1) { continue }
                $value = Get-CatalogValue $nodes[0]
                $damageCell = $index * $damageTypes.Count + $damage
                $catalogLines.Add("   serpUILiveBaseDamage[$damageCell] = $(Format-XsNumber $value);")
                $rows.Add("STR_SERPUI_GP_$($damageType.ToUpperInvariant())_HIT")
            }
        }
    }

    $liveCoveredRows[$powerName] = $rows.ToArray()
    $index++
}

$template = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'Live/Tooltips.xs') -Raw
$anchor = '   // Catalog initialization is inserted by the builder.'
if ([regex]::Matches($template, [regex]::Escape($anchor)).Count -ne 1) {
    throw 'The XS template needs exactly one catalog initialization anchor.'
}
$runtime.AddRange([string[]]($template.TrimEnd().Replace($anchor, ($catalogLines -join [Environment]::NewLine)) -split '\r?\n'))
if ($Acceptance -and !$CatalogCoverage) {
    $runtime.AddRange([string[]](Get-Content -LiteralPath (Join-Path $PSScriptRoot 'Live/Acceptance.xs')))
}
if ($Automation) {
    $runtime.AddRange([string[]](Get-Content -LiteralPath (Join-Path $PSScriptRoot 'Live/Automation.xs')))
}
if ($CatalogCoverage) {
    $runtime.AddRange([string[]](Get-Content -LiteralPath (Join-Path $PSScriptRoot 'Live/CatalogCoverage.xs')))
}


# Build in a temporary directory first so a failed generation cannot leave a partial mod.
$stage = Join-Path ([IO.Path]::GetTempPath()) ('SerpUI-Live-' + [guid]::NewGuid().ToString('N'))
$null = New-Item -ItemType Directory -Path $stage
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'game') -Destination $stage -Recurse
& (Join-Path $PSScriptRoot 'Update-GodPowerTooltips.ps1') -SnapshotPath $snapshot -Build '19.17020 / 23996698' -OutputRoot $stage -Live -LiveCoveredRows $liveCoveredRows

if ($PlugAndPlay) {
    $moduleID = 'serpui_live'
    $triggerPath = Join-Path $stage "game/data/trigger/xsbridge_v1/$moduleID.xs"
    if (Test-Path -LiteralPath $triggerPath) {
        throw "The generated trigger path already exists: $triggerPath"
    }
    $null = [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($triggerPath))
    [IO.File]::WriteAllText($triggerPath, (($runtime -join [char]10) + [char]10), $encoding)

    $techPath = Join-Path $stage 'game/data/gameplay/techtree_mods.xml'
    $techName = "XSBridgeModuleV1_$moduleID"
    $registration = [xml]"<techtreemods><tech name='$techName'><status>UNOBTAINABLE</status><effects/></tech></techtreemods>"
    if (Test-Path -LiteralPath $techPath) {
        $techtree = [xml]::new()
        $techtree.PreserveWhitespace = $true
        $techtree.Load($techPath)
        if ($techtree.DocumentElement.Name -cne 'techtreemods') {
            throw "Unexpected additive technology root: $techPath"
        }
        foreach ($tech in $techtree.SelectNodes('/techtreemods/tech')) {
            if ($tech.GetAttribute('name') -eq $techName) {
                throw "Technology registration already exists: $techName"
            }
        }
        $record = $techtree.ImportNode($registration.SelectSingleNode('/techtreemods/tech'), $true)
        $null = $techtree.DocumentElement.AppendChild($record)
        $techtree.Save($techPath)
    } else {
        $null = [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($techPath))
        [IO.File]::WriteAllText($techPath, ($registration.OuterXml + [char]10), $encoding)
    }

    & (Join-Path $PSScriptRoot '../XSBridge/New-XSBridgeCore.ps1') -InstallRoot $install.FullName -OutputRoot $stage
} else {
    $registration = foreach ($line in $runtime) {
        '   rmTriggerAddScriptLine(' + (Quote-Xs $line) + ');'
    }
    $module = @('// rm-xs-module: 1 serpui_live serpUILiveRegister', 'void serpUILiveRegister()', '{') +
        $registration + @('}', '')
    $moduleDestination = Join-Path $stage 'game/random_maps/lib2/rm_xs_modules/serpui_live/entry.xs'
    $null = [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($moduleDestination))
    [IO.File]::WriteAllText($moduleDestination, ($module -join [char]10), $encoding)
}

$name = 'SerpUI Live'
$notes = 'Adds player-specific live god power tooltips on compatible random maps. Enable XSBridge and regenerate its registry with this module enabled. Use SerpUI Live in place of the standard SerpUI edition.'
if ($Acceptance) {
    $name = 'SerpUI Live Test'
    $notes = 'Acceptance build for Ghost Lake. Requires XSBridge with this module registered. The test changes Restoration data and can apply a player 1 damage and cost override.'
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
if ($PlugAndPlay) {
    $notes = 'Adds player-specific live god power tooltips on compatible random maps. The bundled XSBridge runtime discovers modules at map generation. Use SerpUI Live in place of the standard SerpUI edition.'
    if ($Acceptance) {
        $notes = 'Acceptance build for Ghost Lake with automatic module discovery. The test changes Restoration data and can apply a player 1 damage and cost override.'
    }
}
[IO.File]::WriteAllLines((Join-Path $stage 'info.txt'), @($name, '', $notes), $encoding)
Copy-Item -LiteralPath $stage -Destination $output -Recurse
Write-Output "Built $name at $output"

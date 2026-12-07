[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string]$InstallRoot,

    [Parameter(Mandatory)]
    [string]$SnapshotPath,

    [string]$OutputRoot,
    [string]$ChooseAnyGodPowerRoot,

    [switch]$InPlace,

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
if ($InPlace) {
    if ($OutputRoot -or $Acceptance) {
        throw 'Use -InPlace by itself for the production package.'
    }
    if (Get-Process AoMRT_s,AoMRT -ErrorAction SilentlyContinue) {
        throw 'Close Retold before updating SerpUI.'
    }
    $output = $PSScriptRoot
} else {
    if (!$OutputRoot) { throw 'Pass -OutputRoot for a separate package or -InPlace for SerpUI.' }
    $output = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputRoot)
    if (Test-Path -LiteralPath $output) {
        throw "Output folder already exists: $output"
    }
}

$manifest = Join-Path $install.Parent.Parent.FullName 'appmanifest_1934680.acf'
$manifestText = Get-Content -LiteralPath $manifest -Raw
$gameVersion = (Get-Item -LiteralPath (Join-Path $install.FullName 'AoMRT_s.exe')).VersionInfo.ProductVersion
$buildId = [regex]::Match($manifestText, '(?m)^\s*"buildid"\s+"([0-9]+)"').Groups[1].Value
if (!$buildId -or !$gameVersion) { throw 'Could not identify the installed Steam build.' }

function Quote-Xs([string]$Value) {
    $escaped = $Value.Replace('\', '\\').Replace('"', '\"').Replace([string][char]13, '').Replace([string][char]10, '\n').Replace([string][char]9, '\t')
    return '"' + $escaped + '"'
}

if (!$ChooseAnyGodPowerRoot) { $ChooseAnyGodPowerRoot = Join-Path $PSScriptRoot '../Choose Any GodPower' }
$choiceTechs = Join-Path $ChooseAnyGodPowerRoot 'game/data/gameplay/techtree_mods.xml'
$choicePowers = Join-Path $ChooseAnyGodPowerRoot 'game/data/gameplay/powers_mods.xml'
$readCatalog = @{ SnapshotPath = $snapshot; AllLanguages = $true }
$choiceTree = $null
if (!$Acceptance -and (Test-Path -LiteralPath $choiceTechs)) {
    $choiceTree = [xml]::new()
    $choiceTree.Load((Resolve-Path -LiteralPath $choiceTechs).Path)
    $readCatalog.ChooseAnyPowers = (Resolve-Path -LiteralPath $choicePowers).Path
}
$source = & (Join-Path $PSScriptRoot 'Update-GodPowerTooltips.ps1') @readCatalog
$catalog = $source.Powers
$proto = $source.Proto

$strike = $catalog['Bolt'].Node.SelectSingleNode('strikeproto').InnerText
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

. (Join-Path $PSScriptRoot 'Live/StatPresentation.ps1')
. (Join-Path $PSScriptRoot 'Live/Build-StatPresentations.ps1')

function Get-SerpUIIconTag([string]$Icon, [int]$Size = 16) {
    $path = Get-SerpUIIconPath $Icon
    if ($path) { return '<icon="({0})({1})"> ' -f $Size, $path }
}

$runtime = [Collections.Generic.List[string]]::new()
$runtime.Add("// Retold $gameVersion, Steam $buildId.")
$runtime.Add("const int cSerpUILivePowerCount = $($catalog.Count);")
$runtime.Add("const string cSerpUILiveBoltStrike = $(Quote-Xs $strike);")
$labels = [ordered]@{
    BaseSuffix = ' (base value)', ' (Basiswert)'
    DecimalSeparator = '.', ','
    Radius = 'Radius', 'Radius'
    Observed = 'Last observed active time', 'Zuletzt gemessene Aktivzeit'
    Configured = 'Configured duration', 'Konfigurierte Aktivzeit'
    Recast = 'First recast cost', 'Erste erneute Nutzung'
    Favor = ' favor', ' Gunst'
    StatueOtherValor = 'Non-Atlantean variant: improves the target''s stats.', 'Nicht-atlantische Variante: Verbessert die Werte des Ziels.'
    DamageHack = 'Hack damage per hit', 'Nahkampfschaden je Treffer'
    DamagePierce = 'Pierce damage per hit', 'Fernkampfschaden je Treffer'
    DamageCrush = 'Crush damage per hit', 'Belagerungsschaden je Treffer'
    DamageDivine = 'Divine damage per hit', 'Göttlicher Schaden je Treffer'
}
$runtimeIcons = @{
    DamageHack = 'hack'; DamagePierce = 'pierce'; DamageCrush = 'crush'; DamageDivine = 'divine'
    Configured = 'time'; Observed = 'time'; Recast = 'favor'; Radius = 'area'
}

$carriers = [ordered]@{}
$spawnCarriers = [ordered]@{}
$stringFiles = [ordered]@{}
foreach ($language in $source.Translations.Keys) {
    $stringFiles[$language] = [ordered]@{}
}
$labelAssignments = [Collections.Generic.List[string]]::new()
$runtimePresentations = [Collections.Generic.HashSet[int]]::new()
foreach ($label in $labels.Keys) {
    $carrierName = "SerpUICarrier_Label_$label"
    $stringId = "STR_SERPUI_RUNTIME_LABEL_$($label.ToUpperInvariant())"
    if ($label -eq 'DecimalSeparator') {
        $spawnCarriers[$carrierName] = @{ RolloverId = $stringId }
    } else {
        $carriers[$carrierName] = @{ RolloverId = $stringId }
    }
    foreach ($language in $stringFiles.Keys) {
        $stringFiles[$language][$stringId] = $labels[$label][[int]($language -eq 'German')]
        if ($runtimeIcons.ContainsKey($label)) {
            $style = Register-SerpUIStatPresentation -Icon $runtimeIcons[$label] -HoverLabel $stringFiles[$language][$stringId] -Language $language -Role $label
        }
    }
    if ($runtimeIcons.ContainsKey($label)) {
        $runtime.Add("const int cSerpUIStat$label = $style;")
        $null = $runtimePresentations.Add($style)
    }
    $runtime.Add("string serpUIText$label = $(Quote-Xs $labels[$label][0]);")
    $labelAssignments.Add("   serpUIText$label = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID($(Quote-Xs $carrierName)));")
}
$runtime.Add('void serpUILiveLoadLabels()')
$runtime.Add('{')
$runtime.AddRange($labelAssignments.ToArray())
$runtime.Add('}')

$catalogStart = $runtime.Count
$catalogLines = [Collections.Generic.List[string]]::new()
$catalogCalls = [Collections.Generic.List[string]]::new()

$damageTypes = @('Hack', 'Pierce', 'Crush', 'Divine')
$baseIcons = @{
    HACK_HIT = 'hack'; PIERCE_HIT = 'pierce'; CRUSH_HIT = 'crush'; DIVINE_HIT = 'divine'
    DAMAGE_RADIUS = 'area'; DAMAGE_WIDTH = 'area'; DAMAGE_DEPTH = 'area'; GATHER_RADIUS = 'area'
    DURATION = 'time'; ACTIVE_TIME = 'time'; PHASES = 'time'; SLEEP_TIME = 'time'; STUN_TIME = 'time'
    FREEZE_HOLD = 'time'; WAVE_DURATION = 'time'; COST_BASE = 'favor'; COST_INCREMENT = 'favor'
    FOOD_INCOME = 'food'; WOOD_INCOME = 'wood'; GOLD_INCOME = 'gold'; FOOD_LIMIT = 'food'
    RADIUS = 'area'; HEALING = 'hp'; NON_IDLE_HEALING = 'hp'; PORTAL_DISTANCE = 'range'
    FARM_GATHER_RATE = 'food'; FISH_GATHER_RATE = 'food'; GOLD_GATHER_RATE = 'gold'; TRADE_RATE = 'gold'
    WITHER_DAMAGE = 'hp'; GATHER_BONUS = 'speed'; TARGET_VALUE_LIMIT = 'gold'
    SOLDIERS_HACK = 'hackArmor'; SOLDIERS_PIERCE = 'pierceArmor'; WARSHIPS_HACK = 'hackArmor'
    WARSHIPS_PIERCE = 'pierceArmor'; WARSHIPS_CRUSH = 'crushArmor'; MYTH_UNITS_HACK = 'hackArmor'
    MYTH_UNITS_PIERCE = 'pierceArmor'; MYTH_UNITS_CRUSH = 'crushArmor'
}
$spawnMarker = '[[SerpUISpawnStat]]'
$spawnStatCount = 0
$spawnCardCount = 0
$maxSpawnCardCount = 0
$spawnLineCount = 0
$maxSpawnLineCount = 0
$detailPresentationsByPower = @{}
$mainPresentationsByPower = @{}

function Format-StatRow($Stat, $EnglishStat, [string]$Language, [string]$BaseSuffix, [switch]$Live, [switch]$Card,
    [switch]$IndividualBaseValues, [Collections.Generic.HashSet[int]]$Presentations) {
    $result = [Text.StringBuilder]::new()
    $numbered = @($Stat.Segments | Where-Object HasBaseNumber)
    $groupBaseValues = $Card -and !$IndividualBaseValues -and $numbered.Count -gt 1 -and
        !($numbered | Where-Object { $_.LiveStat -or $_.LiveKind })
    $groupSuffix = if ($Language -eq 'German') { ' (Basiswerte)' } else { ' (base values)' }
    for ($index = 0; $index -lt $Stat.Segments.Count; $index++) {
        $part = $Stat.Segments[$index]
        $text = $part.Text
        $role = $EnglishStat.Segments[$index].HoverLabel
        $id = Register-SerpUIStatPresentation -Icon $part.Icon -HoverLabel $part.HoverLabel -Language $Language -Role $role
        if ($id -and $null -ne $Presentations) { $null = $Presentations.Add($id) }
        if ($part.Icon -and !$id) { $text = $part.AltText }
        if ($Card) {
            if ($Live -and ($part.LiveStat -or $part.LiveKind)) {
                $text = $text.Replace($part.ValueText, $spawnMarker)
            } elseif ($part.HasBaseNumber) {
                if (!$groupBaseValues) { $text += $BaseSuffix }
                elseif ($part -eq $numbered[-1]) { $text += $groupSuffix }
            }
        }
        $separator = if (!$result.Length) { '' } elseif ($part.NewLineBefore) { "`n" } elseif ($part.Separator) { $part.Separator } else { ' · ' }
        $null = $result.Append((Format-SerpUIStatTile $id $separator $text))
    }
    return $result.ToString()
}

function Get-SpawnLineRanges([hashtable]$LocalizedCards, $Languages) {
    $parts = $LocalizedCards['English'].Segments
    $first = 0
    while ($first -lt $parts.Count) {
        $last = $first
        while ($last + 1 -lt $parts.Count -and !$parts[$last + 1].NewLineBefore) {
            $candidate = $last + 1
            $fits = $true
            foreach ($language in $Languages) {
                $baseSuffix = $labels.BaseSuffix[[int]($language -eq 'German')]
                $row = @{ Segments = $LocalizedCards[$language].Segments[$first..$candidate] }
                $englishRow = @{ Segments = $parts[$first..$candidate] }
                if ((Format-StatRow $row $englishRow $language $baseSuffix -Card).Length -gt 820) {
                    $fits = $false
                    break
                }
            }
            if (!$fits) { break }
            $last = $candidate
        }
        foreach ($language in $Languages) {
            $baseSuffix = $labels.BaseSuffix[[int]($language -eq 'German')]
            $row = @{ Segments = $LocalizedCards[$language].Segments[$first..$last] }
            $englishRow = @{ Segments = $parts[$first..$last] }
            if ((Format-StatRow $row $englishRow $language $baseSuffix -Card).Length -gt 900) {
                throw "A SerpUI detail stat for $powerName exceeds the text limit in $language."
            }
        }
        [pscustomobject]@{ First = $first; Last = $last }
        $first = $last + 1
    }
}

$index = 0
foreach ($powerName in $catalog.Keys) {
    if ($index % 8 -eq 0) {
        if ($index -gt 0) { $runtime.Add('}') }
        $function = "serpUILiveLoadCatalog$index"
        $catalogCalls.Add("   $function();")
        $runtime.Add("void $function()")
        $runtime.Add('{')
    }
    $catalogLines.Clear()
    $definition = $catalog[$powerName]
    $power = $definition.Node
    $rows = [Collections.Generic.List[string]]::new()
    $catalogLines.Add("   serpUILivePowerNames[$index] = $(Quote-Xs $powerName);")
    $radius = Get-CatalogValue ($power.SelectSingleNode('radius'))
    if ($radius -gt 0) {
        if ($Acceptance -and $powerName -eq 'Restoration') { $radius = 37 }
        $catalogLines.Add("   serpUILiveBaseRadius[$index] = $(Format-XsNumber $radius);")
        $rows.Add('STR_SERPUI_GP_RADIUS')
    }

    $duration = Get-CatalogValue ($power.SelectSingleNode('activetime'))
    # Three seconds is the common engine activation window, including instant
    # effects such as Bolt. Display longer authored windows as configured values.
    if ($source.Translations['English'][$powerName].HasPhases) {
        $catalogLines.Add("   serpUILiveHasPhases[$index] = 1;")
    }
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

    $carrierName = "SerpUICarrier_Power_$powerName"
    $stringId = "STR_SERPUI_RUNTIME_POWER_$($powerName.ToUpperInvariant())"
    $carriers[$carrierName] = @{ RolloverId = $stringId }
    $catalogLines.Add("   serpUILiveTextProto[$index] = kbProtoUnitGetID($(Quote-Xs $carrierName));")
    $catalogLines.Add("   serpUILivePowerCardStart[$index] = $spawnCardCount;")
    $detailPresentations = [Collections.Generic.HashSet[int]]::new()
    $detailPresentationsByPower[$powerName] = $detailPresentations
    $englishCards = $source.Translations['English'][$powerName].SpawnCards
    $maxSpawnCardCount = [Math]::Max($maxSpawnCardCount, $englishCards.Count)
    for ($card = 0; $card -lt $englishCards.Count; $card++) {
        $definition = $englishCards[$card]
        $catalogLines.Add("   serpUILiveSpawnLineStart[$spawnCardCount] = $spawnLineCount;")
        if ($definition.AgeIndex -ge 0) {
            $catalogLines.Add("   serpUILiveSpawnAge[$spawnCardCount] = $($definition.AgeIndex);")
        }
        if ($definition.DescriptionProto) {
            $catalogLines.Add("   serpUILiveSpawnDescription[$spawnCardCount] = kbProtoUnitGetID($(Quote-Xs $definition.DescriptionProto));")
        }
        $summaryId = "STR_SERPUI_RUNTIME_SPAWN_SUMMARY_$spawnCardCount"
        $summaryCarrier = "SerpUICarrier_SpawnSummary_$spawnCardCount"
        $spawnCarriers[$summaryCarrier] = @{ RolloverId = $summaryId }
        $catalogLines.Add("   serpUILiveSpawnSummary[$spawnCardCount] = kbProtoUnitGetID($(Quote-Xs $summaryCarrier));")
        $portrait = if ($definition.IconPath) { Get-SerpUIIconPath $definition.IconPath }
        if (!$portrait) {
            $powerIcon = ([string]$power.icon).Replace([string][char]92, '/').TrimStart('/')
            if ($powerIcon -and $powerIcon -notlike 'resources/*') { $powerIcon = 'resources/' + $powerIcon }
            $portrait = Get-SerpUIIconPath $powerIcon
        }
        if ($portrait) {
            $catalogLines.Add("   serpUILiveSpawnPortrait[$spawnCardCount] = $(Quote-Xs ('/' + $portrait));")
        }
        $iconTag = if ($portrait) { Get-SerpUIIconTag $portrait 24 }
        $localizedCards = @{}
        foreach ($language in $stringFiles.Keys) {
            $localizedCard = $source.Translations[$language][$powerName].SpawnCards[$card]
            $stringFiles[$language][$summaryId] = $iconTag + $localizedCard.Summary
            $localizedCards[$language] = $localizedCard
        }

        # Noesis rich text is limited to 1023 UTF-16 code units. Use one
        # transport record per logical line and budget room for live values.
        $lineRanges = @(Get-SpawnLineRanges $localizedCards $stringFiles.Keys)
        $maxSpawnLineCount = [Math]::Max($maxSpawnLineCount, $lineRanges.Count)
        foreach ($line in $lineRanges) {
            $lineId = "STR_SERPUI_RUNTIME_SPAWN_LINE_$spawnLineCount"
            $lineCarrier = "SerpUICarrier_SpawnLine_$spawnLineCount"
            $spawnCarriers[$lineCarrier] = @{ RolloverId = $lineId }
            $catalogLines.Add("   serpUILiveSpawnLineText[$spawnLineCount] = kbProtoUnitGetID($(Quote-Xs $lineCarrier));")
            $catalogLines.Add("   serpUILiveSpawnStart[$spawnLineCount] = $spawnStatCount;")
            $spawnStart = $spawnStatCount
            $lineSegments = $definition.Segments[$line.First..$line.Last]
            $catalogLines.Add("   serpUILiveSpawnLineTileCount[$spawnLineCount] = $($line.Last - $line.First + 1);")
            $englishLine = @{ Segments = $lineSegments }
            foreach ($part in $lineSegments | Where-Object { $_.LiveStat -or $_.LiveKind }) {
                $prefixId = "STR_SERPUI_RUNTIME_SPAWN_PREFIX_$spawnStatCount"
                $prefixCarrier = "SerpUICarrier_SpawnPrefix_$spawnStatCount"
                $spawnCarriers[$prefixCarrier] = @{ RolloverId = $prefixId }
                $catalogLines.Add("   serpUILiveSpawnPrefix[$spawnStatCount] = kbProtoUnitGetID($(Quote-Xs $prefixCarrier));")
                $catalogLines.Add("   serpUILiveSpawnProto[$spawnStatCount] = kbProtoUnitGetID($(Quote-Xs $definition.ProtoName));")
                $nativeType = switch ($part.LiveKind) {
                    'Armor'       { "cProtoStatArmor$($part.DamageType)" }
                    'Damage'      { "cXSDamageType$($part.DamageType)" }
                    'ActionFloat' { "cActionStat$($part.ActionStat)" }
                    'ActionInt'   { "cActionStat$($part.ActionStat)" }
                    'Range'       { '-1' }
                    default       { "cProtoStat$($part.LiveStat)" }
                }
                if ($part.LiveKind) {
                    $catalogLines.Add("   serpUILiveSpawnGetter[$spawnStatCount] = cSerpUISpawn$($part.LiveKind);")
                }
                if ($part.Action -and $part.LiveKind -ne 'Armor') {
                    $catalogLines.Add("   serpUILiveSpawnAction[$spawnStatCount] = $(Quote-Xs $part.Action);")
                }
                $catalogLines.Add("   serpUILiveSpawnType[$spawnStatCount] = $nativeType;")
                $catalogLines.Add("   serpUILiveSpawnBase[$spawnStatCount] = $(Format-XsNumber $part.BaseNumber);")
                if ($part.Unit) {
                    $catalogLines.Add("   serpUILiveSpawnUnit[$spawnStatCount] = $(Quote-Xs $part.Unit);")
                }
                $spawnStatCount++
            }
            $hasLiveStats = $spawnStatCount -gt $spawnStart
            $tailTexts = [ordered]@{}
            foreach ($language in $stringFiles.Keys) {
                $localizedLine = @{ Segments = $localizedCards[$language].Segments[$line.First..$line.Last] }
                $baseSuffix = $labels.BaseSuffix[[int]($language -eq 'German')]
                $stringFiles[$language][$lineId] = Format-StatRow $localizedLine $englishLine $language $baseSuffix -Card -Presentations $detailPresentations
                if (!$hasLiveStats) { continue }
                $liveText = Format-StatRow $localizedLine $englishLine $language $baseSuffix -Card -Live
                $parts = [regex]::Split($liveText, [regex]::Escape($spawnMarker))
                if ($parts.Length -ne ($spawnStatCount - $spawnStart + 1)) {
                    throw "Live placeholders do not match the catalog for $powerName line $spawnLineCount in $language."
                }
                for ($part = 0; $part -lt $parts.Length - 1; $part++) {
                    if (!$parts[$part]) { throw "Empty live prefix for $powerName line $spawnLineCount in $language." }
                    $partId = "STR_SERPUI_RUNTIME_SPAWN_PREFIX_$($spawnStart + $part)"
                    $stringFiles[$language][$partId] = $parts[$part]
                }
                $tailTexts[$language] = $parts[-1]
            }
            if (@($tailTexts.Values | Where-Object { $_ }).Count) {
                $tailId = "STR_SERPUI_RUNTIME_SPAWN_TAIL_$spawnLineCount"
                $tailCarrier = "SerpUICarrier_SpawnTail_$spawnLineCount"
                $spawnCarriers[$tailCarrier] = @{ RolloverId = $tailId }
                $catalogLines.Add("   serpUILiveSpawnTail[$spawnLineCount] = kbProtoUnitGetID($(Quote-Xs $tailCarrier));")
                foreach ($language in $tailTexts.Keys) { $stringFiles[$language][$tailId] = $tailTexts[$language] }
            }
            $spawnLineCount++
        }
        $spawnCardCount++
    }

    $mainPresentations = [Collections.Generic.HashSet[int]]::new()
    $mainPresentationsByPower[$powerName] = $mainPresentations
    $englishStats = @($source.Translations['English'][$powerName].BaseStats | Where-Object Key -notin $rows)
    foreach ($language in $stringFiles.Keys) {
        $text = $source.Translations[$language][$powerName]
        $isGerman = $language -eq 'German'
        $baseSuffix = $labels.BaseSuffix[[int]$isGerman]
        $localizedStats = @($text.BaseStats | Where-Object Key -notin $rows)
        $basis = for ($statIndex = 0; $statIndex -lt $localizedStats.Count; $statIndex++) {
            $stat = $localizedStats[$statIndex]
            $suffix = if ($stat.Plural) { if ($isGerman) { ' (Basiswerte)' } else { ' (base values)' } } else { $baseSuffix }
            if ($stat.Segments) {
                Format-StatRow $stat $englishStats[$statIndex] $language $baseSuffix -Card -IndividualBaseValues -Presentations $mainPresentations
            } else {
                $icon = if ($stat.AgeId) { Get-SerpUIAgeIcon $stat.AgeId } elseif ($stat.Key -like 'STR_SERPUI_GP_*') {
                    $baseIcons[$stat.Key.Substring('STR_SERPUI_GP_'.Length)]
                }
                $label = if (!$stat.AgeId) { $stat.LabelText }
                $id = Register-SerpUIStatPresentation -Icon $icon -HoverLabel $label -Language $language -Role $stat.Key
                if ($id) { $null = $mainPresentations.Add($id) }
                Format-SerpUIStatTile $id "`n- " ($stat.Text + $suffix)
            }
        }
        $stringFiles[$language][$stringId] = $basis -join ''
    }
    $runtime.AddRange($catalogLines.ToArray())
    $index++
}

$runtime.Add("   serpUILiveSpawnStart[$spawnLineCount] = $spawnStatCount;")
$runtime.Add("   serpUILiveSpawnLineStart[$spawnCardCount] = $spawnLineCount;")
$runtime.Add("   serpUILivePowerCardStart[$index] = $spawnCardCount;")
$runtime.Add('}')
$runtime.Add("const int cSerpUIStatPresentationCount = $($statPresentations.Count + 1);")
$runtime.Add('void serpUILiveLoadStatIcons()')
$runtime.Add('{')
foreach ($presentation in $statPresentations) {
    $tag = '<icon="(16)({0})"> ' -f $presentation.Path
    $runtime.Add("   serpUILiveStatIcons[$($presentation.Id)] = $(Quote-Xs $tag);")
}
$runtime.Add('}')
# Append live carriers after the established set so existing carriers keep their order.
foreach ($name in $spawnCarriers.Keys) { $carriers[$name] = $spawnCarriers[$name] }
$template = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'Live/Tooltips.xs') -Raw
$anchor = '   // Catalog initialization is inserted by the builder.'
if ([regex]::Matches($template, [regex]::Escape($anchor)).Count -ne 1) {
    throw 'The XS template needs exactly one catalog initialization anchor.'
}
$templateParts = $template.TrimEnd().Replace($anchor, ($catalogCalls -join [Environment]::NewLine)) -split '(?m)(?=^void serpUILiveInit\(\))', 2
if ($templateParts.Count -ne 2) { throw 'Expected the SerpUI runtime declarations and initialization.' }
$spawnConstants = "const int cSerpUILiveSpawnStatCount = $spawnStatCount;`nconst int cSerpUILiveSpawnCardCount = $spawnCardCount;`nconst int cSerpUILiveMaxSpawnCards = $maxSpawnCardCount;`nconst int cSerpUILiveSpawnLineCount = $spawnLineCount;`nconst int cSerpUILiveMaxSpawnLines = $maxSpawnLineCount;`n"
$runtime.Insert($catalogStart, $spawnConstants + $templateParts[0])
$runtime.Add($templateParts[1])
$pages = @('ArchaicMain','ArchaicMore','ClassicMain','ClassicMore','HeroicMain','HeroicMore','MythicMain','MythicMore')
$statueCatalog = [Collections.Generic.List[string]]::new()
$statuePresentations = @{}
$statueMainPresentations = @{}
foreach ($slot in 0..23) {
    $statueMainPresentations[$slot] = [Collections.Generic.HashSet[int]]::new($runtimePresentations)
}
$statueCatalog.Add("const int cSerpUIStatuePageCount = $([int][bool]$choiceTree * $pages.Count);")
$statueCatalog.Add('void serpUIStatueLoadCatalog()')
$statueCatalog.Add('{')
if ($choiceTree) {
    $mappedChoices = [Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
    for ($page = 0; $page -lt $pages.Count; $page++) {
        $pageName = $pages[$page]
        $pageTech = $choiceTree.SelectSingleNode("/techtreemods/tech[@name='StatueAnyPower_${pageName}_Serp']")
        if (!$pageTech) { throw "Missing Choose Any GodPower page $pageName." }
        $statueCatalog.Add("   serpUIStatuePageIDs[$page] = kbTechGetID(""SerpAnyPowerPage_$pageName"");")
        $usedSlots = @{}
        foreach ($command in $pageTech.SelectNodes('effects/effect[@subtype="CommandAdd"][@tech][target="StatueAnyPower_Archaic_Serp"]')) {
            $techName = $command.GetAttribute('tech')
            $tech = $choiceTree.SelectSingleNode("/techtreemods/tech[@name='$techName'][starts-with(displaynameid,'STR_SERP_ANYPOWER_TITLE_')]")
            if (!$tech) { continue }
            if (!$mappedChoices.Add($techName)) { throw "Duplicate statue choice $techName." }
            $row = [int]$command.GetAttribute('row')
            $column = [int]$command.GetAttribute('column')
            $slot = $row * 6 + $column
            if ($row -notin 0..3 -or $column -notin 0..5 -or $usedSlots.ContainsKey($slot)) {
                throw "Invalid or duplicate slot for $techName on page $pageName."
            }
            $usedSlots[$slot] = $true
            $grant = $tech.SelectSingleNode('effects/effect[@subtype="GodPower"]')
            $powerName = if ($grant) { $grant.GetAttribute('power') } elseif ($techName -eq 'GrantValor_Serp') { 'Valor' }
            if (!$powerName -or !$catalog.Contains($powerName)) { throw "No Godpower mapping for $techName." }
            if (!$statuePresentations.ContainsKey($slot)) {
                $statuePresentations[$slot] = [Collections.Generic.HashSet[int]]::new()
            }
            $statuePresentations[$slot].UnionWith($detailPresentationsByPower[$powerName])
            $statueMainPresentations[$slot].UnionWith($mainPresentationsByPower[$powerName])
            # The runtime uses the alternate Valor for the same statue button.
            if ($powerName -eq 'Valor' -and $detailPresentationsByPower.ContainsKey('Valor_Other_Serp')) {
                $statuePresentations[$slot].UnionWith($detailPresentationsByPower['Valor_Other_Serp'])
                $statueMainPresentations[$slot].UnionWith($mainPresentationsByPower['Valor_Other_Serp'])
            }
            $cell = $page * 24 + $slot
            $statueCatalog.Add("   serpUIStatuePowerIDs[$cell] = kbGodPowerGetID($(Quote-Xs $powerName));")
        }
    }
    $expectedChoices = $choiceTree.SelectNodes('/techtreemods/tech[starts-with(displaynameid,"STR_SERP_ANYPOWER_TITLE_")]').Count
    if ($mappedChoices.Count -ne $expectedChoices) {
        throw "Only $($mappedChoices.Count) of $expectedChoices statue choices were mapped."
    }
}
$statueCatalog.Add('}')
$statueRuntime = (Get-Content -LiteralPath (Join-Path $PSScriptRoot 'Live/StatueTooltips.xs') -Raw).TrimEnd()
$runtime.Add($statueRuntime.Replace('// Generated statue catalog.', ($statueCatalog -join [Environment]::NewLine)))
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
try {
    Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'game') -Destination $stage -Recurse

    $moduleID = 'serpui_live'
    $triggerPath = Join-Path $stage "game/data/trigger/xsbridge/$moduleID.xs"

    $null = [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($triggerPath))
    $compiledSource = (($runtime -join [Environment]::NewLine) + [Environment]::NewLine) -replace '\r?\n', "`r`n"
    if ($compiledSource -match '[^\u0000-\u007f]') { throw 'Generated XS contains Unicode outside the supported ASCII range.' }
    [IO.File]::WriteAllText($triggerPath, $compiledSource, $encoding)

    $techPath = Join-Path $stage 'game/data/gameplay/techtree_mods.xml'
    $carrierName = "XSBridgeModule_$moduleID"
    $registration = [xml]"<techtreemods><tech name='$carrierName'><status>UNOBTAINABLE</status><flag>HideFromDialogs</flag><flag>HideAllNotifications</flag><effects/></tech></techtreemods>"
    if (Test-Path -LiteralPath $techPath) {
        $techtree = [xml]::new()
        $techtree.PreserveWhitespace = $true
        $techtree.Load($techPath)
        if ($techtree.DocumentElement.Name -cne 'techtreemods') {
            throw "Unexpected additive technology root: $techPath"
        }
        $existing = @($techtree.SelectNodes('/techtreemods/tech') | Where-Object { $_.GetAttribute('name') -eq $carrierName })
        if ($existing.Count -eq 0) {
            $record = $techtree.ImportNode($registration.SelectSingleNode('/techtreemods/tech'), $true)
            $null = $techtree.DocumentElement.AppendChild($record)
            $techtree.Save($techPath)
        } elseif ($existing.Count -ne 1 -or $existing[0].GetAttribute('name') -cne $carrierName -or
            $existing[0].status -cne 'UNOBTAINABLE' -or $existing[0].SelectNodes('effects/*').Count -ne 0) {
            throw "Conflicting XSBridge registration: $carrierName"
        }
    } else {
        $null = [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($techPath))
        [IO.File]::WriteAllText($techPath, ($registration.OuterXml + [char]10), $encoding)
    }

    $generatedStrings = @()
    $statPresentationRelative = 'game/ui_myth/Content/InGame/SerpUI_StatPresentations.xaml'
    Write-SerpUIStatPresentations (Join-Path $stage $statPresentationRelative)
    $detailRelative = 'game/ui_myth/Content/InGame/SerpUI_GodPowerDetails.xaml'
    $detailsPath = Join-Path $stage $detailRelative
    Write-SerpUIStatuePresentations $detailsPath $statuePresentations
    Write-SerpUIStatueMainPresentations $detailsPath $statueMainPresentations
    $equippedMainPresentations = [Collections.Generic.HashSet[int]]::new($runtimePresentations)
    foreach ($roles in $mainPresentationsByPower.Values) { $equippedMainPresentations.UnionWith($roles) }
    $equippedDetailPresentations = [Collections.Generic.HashSet[int]]::new()
    foreach ($roles in $detailPresentationsByPower.Values) { $equippedDetailPresentations.UnionWith($roles) }
    Write-SerpUIEquippedPresentations $detailsPath $equippedMainPresentations $equippedDetailPresentations
    foreach ($language in $stringFiles.Keys) {
        $relative = "game/data/strings/$language/stringmods.txt"
        $stringPath = Join-Path $stage $relative
        $null = [IO.Directory]::CreateDirectory((Split-Path -Parent $stringPath))
        $retained = @(if (Test-Path -LiteralPath $stringPath) {
            Get-Content -LiteralPath $stringPath | Where-Object { $_ -notmatch '^\s*ID\s*=\s*"STR_SERPUI_RUNTIME_' }
        })
        $lines = foreach ($key in $stringFiles[$language].Keys) {
            $value = $stringFiles[$language][$key].Replace('\', '\\').Replace('"', '\"').Replace([string][char]13, '').Replace([string][char]10, '\n').Replace([string][char]9, '\t')
            'ID = "{0}" ; Str = "{1}"' -f $key, $value
        }
        [IO.File]::WriteAllLines($stringPath, [string[]]($retained + $lines), [Text.UTF8Encoding]::new($true))
        $generatedStrings += $relative
    }

    # Unreferenced, unplaceable proto units let XS resolve stock and generated
    # strings in the actual game language without embedding Unicode in XS.
    $protoRelative = 'game/data/gameplay/proto_mods.xml'
    $protoPath = Join-Path $stage $protoRelative
    $protoMods = if (Test-Path -LiteralPath $protoPath) {
        [xml](Get-Content -LiteralPath $protoPath -Raw)
    } else {
        [xml]'<protomods/>'
    }
    if ($protoMods.DocumentElement.Name -cne 'protomods') { throw "Unexpected proto root: $protoPath" }
    foreach ($old in @($protoMods.SelectNodes('/protomods/unit[starts-with(@name, "SerpUICarrier_")]'))) {
        $null = $old.ParentNode.RemoveChild($old)
    }
    foreach ($name in $carriers.Keys) {
        $definition = $carriers[$name]
        $unit = $protoMods.CreateElement('unit')
        $unit.SetAttribute('name', $name)
        $nodes = [ordered]@{ rollovertextid = $definition.RolloverId }
        foreach ($field in $nodes.Keys) {
            $node = $protoMods.CreateElement($field)
            $node.InnerText = $nodes[$field]
            $null = $unit.AppendChild($node)
        }
        foreach ($flag in 'HideFromDialogs', 'NotManuallyPlaceable', 'NotPlayerPlaceable', 'NotSelectable') {
            $node = $protoMods.CreateElement('flag')
            $node.InnerText = $flag
            $null = $unit.AppendChild($node)
        }
        $null = $protoMods.DocumentElement.AppendChild($unit)
    }
    $protoMods.Save($protoPath)

    if ($InPlace) {
        $generated = @(
            $protoRelative
            'game/data/gameplay/techtree_mods.xml'
            "game/data/trigger/xsbridge/$moduleID.xs"
            $statPresentationRelative
            $detailRelative
        )
        foreach ($relative in $generatedStrings + $generated) {
            $source = Join-Path $stage $relative
            $destination = Join-Path $output $relative
            $null = [IO.Directory]::CreateDirectory((Split-Path -Parent $destination))
            if (!(Test-Path -LiteralPath $destination) -or
                (Get-FileHash -LiteralPath $source).Hash -ne (Get-FileHash -LiteralPath $destination).Hash) {
                Copy-Item -LiteralPath $source -Destination $destination -Force
            }
        }
        Write-Output "Updated SerpUI from Retold $gameVersion (Steam $buildId) at $output"
        return
    }

    $name = 'SerpUI'
    if ($Acceptance) {
        $name = 'SerpUI Live Test'
        $notes = 'Acceptance build for Ghost Lake. Enable the separate XSBridge mod. The test changes Restoration data and can apply a player 1 damage and cost override.'
        $fixtureBuilder = Join-Path $PSScriptRoot 'Live/Build-AcceptanceFixture.ps1'
        $powerFile = 'game/data/gameplay/god_powers/greek.godpowers.XMB'
        & $fixtureBuilder -SnapshotPath $snapshot -OutputPath (Join-Path $stage $powerFile)

        [IO.File]::WriteAllLines((Join-Path $stage 'info.txt'), @($name, '', $notes), $encoding)
    } else {
        Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'info.txt'), (Join-Path $PSScriptRoot 'changelog.txt') -Destination $stage
    }
    Copy-Item -LiteralPath $stage -Destination $output -Recurse
    Write-Output "Built $name at $output with $($catalog.Count) powers and $($stringFiles.Count) languages."
} finally {
    $stageDirectory = Get-Item -LiteralPath $stage
    $tempDirectory = Get-Item -LiteralPath ([IO.Path]::GetTempPath())
    if ($stageDirectory.Parent.FullName.TrimEnd([char[]]'\/') -ne $tempDirectory.FullName.TrimEnd([char[]]'\/') -or
        $stageDirectory.Name -notmatch '^SerpUI-Live-[0-9a-f]{32}$' -or $stageDirectory.LinkType) {
        throw 'Unexpected SerpUI staging directory.'
    }
    Remove-Item -LiteralPath $stageDirectory.FullName -Recurse -Force
}

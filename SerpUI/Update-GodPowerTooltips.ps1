
param(
    [Parameter(Mandatory)] [string]$SnapshotPath,
    [string]$Language = 'English', [switch]$AllLanguages,
    [string]$ChooseAnyPowers
)

$ErrorActionPreference = 'Stop'
$culture = [Globalization.CultureInfo]::InvariantCulture
$data = Join-Path (Resolve-Path -LiteralPath $SnapshotPath).Path 'game/data'
$gameplay = Join-Path $data 'gameplay'
. (Join-Path $PSScriptRoot 'Live/StatPresentation.ps1')
. (Join-Path $PSScriptRoot 'Live/SpawnTooltipData.ps1')
. (Join-Path $PSScriptRoot 'Live/SpawnCombatData.ps1')
. (Join-Path $PSScriptRoot 'Live/ModifierTooltipData.ps1')

function Read-Xml([string]$Path) {
    $document = [xml]::new()
    $document.Load($Path)
    return ,$document
}

function Get-RequiredNode([Xml.XmlNode]$Node, [string]$Path) {
    $matches = $Node.SelectNodes($Path)
    if ($matches.Count -ne 1) {
        throw "Expected one '$Path' under $($Node.Name) '$($Node.name)' for $powerName, found $($matches.Count)."
    }
    return $matches[0]
}

function Get-Number([Xml.XmlNode]$Node, [string]$Path) {
    $numberNode = Get-RequiredNode $Node $Path
    $value = if ($numberNode -is [Xml.XmlAttribute]) { $numberNode.Value } else { $numberNode.InnerText }
    try {
        return [decimal]::Parse($value, [Globalization.NumberStyles]::Float, $culture)
    } catch {
        throw "Invalid number '$value' at '$Path' for $powerName."
    }
}

function New-Stat([string]$Label, [decimal]$Number, [string]$Unit = '', [string]$AgeId = '') {
    if ($Label -notlike 'STR_*') {
        $Label = "STR_SERPUI_GP_$Label"
    }
    [pscustomobject]@{
        Label = $Label
        Value = $Number.ToString('0.############################', $culture) + $Unit
        AgeId = $AgeId
    }
}

function Get-Action([string]$Reference, [string]$Action) {
    $unitName = (Get-RequiredNode $power $Reference).InnerText
    $unit = Get-RequiredNode $proto.DocumentElement "unit[@name='$unitName']"
    return Get-RequiredNode $unit "protoaction[name='$Action']"
}


$proto = Read-Xml (Join-Path $gameplay 'proto.xml')
$ages = (Read-Xml (Join-Path $gameplay 'ages.xml')).SelectNodes('/ages/age')
$entries = [ordered]@{
    Bolt = {
        $strike = Get-Action 'strikeproto' 'HandAttack'
        New-Stat DIVINE_HIT (Get-Number $strike "damage[@type='Divine']")
    }
    Lure = {
        for ($age = 1; $age -le $ages.Count; $age++) {
            $label = (Get-RequiredNode $ages[$age - 1] 'displaynameid').InnerText
            New-Stat FOOD_LIMIT (Get-Number $power "ageinfo[.='$age']/@maxfood") -AgeId $label
        }
    }
    Restoration = {
        New-Stat DURATION (Get-Number $power 'activetime') ' s'
        New-Stat RADIUS (Get-Number $power 'radius') ' m'
        New-Stat HEALING (Get-Number $power 'healspeed')
        New-Stat NON_IDLE_HEALING (Get-Number $power 'slowhealmultiplier') '×'
    }
    CeaseFire = {
        New-Stat DURATION (Get-Number $power 'activetime') ' s'
    }
    Pestilence = {
        New-Stat DURATION (Get-Number $power 'activetime') ' s'
        New-Stat RADIUS (Get-Number $power 'radius') ' m'
    }
    UnderworldInvasion = {
        New-Stat EIDOLON_BASE (Get-Number $power 'eidolonmin')
        New-Stat EIDOLON_PER_CENTER (Get-Number $power 'eidolonstep')
        New-Stat EIDOLON_LIMIT (Get-Number $power 'maxeidoloncount')
    }
    Bronze = {
        New-Stat DURATION (Get-Number $power 'activetime') ' s'
        New-Stat RADIUS (Get-Number $power 'radius') ' m'
        foreach ($target in @(
            @{ Type = 'HumanSoldier'; Label = 'SOLDIERS'; Damage = 'Hack', 'Pierce' }
            @{ Type = 'AbstractWarship'; Label = 'WARSHIPS'; Damage = 'Hack', 'Pierce', 'Crush' }
            @{ Type = 'LogicalTypeMythUnitNotTitan'; Label = 'MYTH_UNITS'; Damage = 'Hack', 'Pierce' }
        )) {
            $armor = Get-RequiredNode $power "armor[abstracttype='$($target.Type)']"
            foreach ($damageType in $target.Damage) {
                $delta = Get-Number $armor "armortype[.='$damageType']/@vulnerabilitypercentdelta"
                New-Stat "$($target.Label)_$($damageType.ToUpperInvariant())" (100 * $delta) '%'
            }
        }
    }
    Curse = {
        New-Stat RADIUS (Get-Number $power 'radius') ' m'
        New-Stat TARGET_VALUE_LIMIT (Get-Number $power 'maxresources')
    }
    UnderworldPassage = {
        New-Stat PORTAL_DISTANCE (Get-Number $power 'dualpowermindistance') ' m'
    }
    PlentyVault = {
        $income = Get-Action 'createunit' 'AutoGather'
        foreach ($resource in 'Food', 'Wood', 'Gold') {
            New-Stat "$($resource.ToUpperInvariant())_INCOME" (Get-Number $income "rate[@type='$resource']")
        }
    }
    LightningStorm = {
        $strike = Get-Action 'strikeproto' 'HandAttack'
        New-Stat DURATION (Get-Number $power 'activetime') ' s'
        New-Stat RADIUS (Get-Number $power 'radius') ' m'
        New-Stat DIVINE_HIT (Get-Number $strike "damage[@type='Divine']")
    }
    Earthquake = {
        $attack = Get-Action 'attackproto' 'HandAttack'
        New-Stat DURATION (Get-Number $power 'activetime') ' s'
        New-Stat RADIUS (Get-Number $power 'radius') ' m'
        New-Stat CRUSH_HIT (Get-Number $attack "damage[@type='Crush']")
        foreach ($zone in 'epicenter', 'middle', 'outer') {
            New-Stat "$($zone.ToUpperInvariant())_MULTIPLIER" (Get-Number $power "${zone}zonedamageratio") '×'
        }
    }
    Wither = {
        New-Stat WAVE_DURATION (Get-Number $power 'waveduration') ' s'
        New-Stat WITHER_DAMAGE (100 * (Get-Number $power 'damagepercentofmaxhp')) '%'
    }
    ArcadianMeadow = {
        New-Stat DURATION (Get-Number $power 'activetime') ' s'
        New-Stat RADIUS (Get-Number $power 'radius') ' m'
    }
    Rain = {
        New-Stat FARM_GATHER_RATE (Get-Number $power "effect[@type='WorkRate'][@unittype='AbstractFarm']/@amount") '×'
        New-Stat FISH_GATHER_RATE (Get-Number $power "effect[@type='WorkRate'][@unittype='FishResource']/@amount") '×'
    }
    Prosperity = {
        New-Stat GOLD_GATHER_RATE (Get-Number $power "effect[@type='WorkRate'][@unittype='GoldResource']/@amount") '×'
        New-Stat TRADE_RATE (Get-Number $power "effect[@type='WorkRate'][@action='Trade']/@amount") '×'
    }
    GreatHunt = {
        foreach ($age in 1..$ages.Count) {
            $label = (Get-RequiredNode $ages[$age - 1] 'displaynameid').InnerText
            New-Stat FOOD_LIMIT (Get-Number $power "maxfood[@age='$age']") -AgeId $label
        }
    }
    CommunalHearth = {
        $aura = Get-Action 'createunit' 'GatherBonus'
        New-Stat GATHER_BONUS (100 * ((Get-Number $aura 'modifymultiplier') - 1)) '%'
        New-Stat GATHER_RADIUS (Get-Number $aura 'maxrange') ' m'
    }
}

# Labels are localized independently of the values. Other game languages use English labels.
$labels = [ordered]@{
    BASE_VALUES = 'Base values', 'Basiswerte'
    STANDARD_VALUES = 'Standard power base values', 'Basiswerte der Standardmacht'
    DURATION = 'Duration', 'Wirkdauer'
    RADIUS = 'Radius', 'Radius'
    DIVINE_HIT = 'Divine damage per hit', 'Göttlicher Schaden je Treffer'
    FOOD_LIMIT = 'Food limit', 'Nahrungslimit'
    HEALING = 'Hit points healed per second', 'Geheilte Trefferpunkte pro Sekunde'
    NON_IDLE_HEALING = 'Healing on non-idle targets', 'Heilung bei nicht untätigen Zielen'
    EIDOLON_BASE = 'Revived units, base count', 'Wiedererweckte Einheiten, Grundmenge'
    EIDOLON_PER_CENTER = 'Additional units per sacrificed center', 'Zusätzliche Einheiten je geopfertem Zentrum'
    EIDOLON_LIMIT = 'Maximum revived units', 'Maximal wiedererweckte Einheiten'
    SOLDIERS_HACK = 'Soldiers, hack vulnerability', 'Soldaten, Anfälligkeit für Nahkampfschaden'
    SOLDIERS_PIERCE = 'Soldiers, pierce vulnerability', 'Soldaten, Anfälligkeit für Fernkampfschaden'
    WARSHIPS_HACK = 'Warships, hack vulnerability', 'Kriegsschiffe, Anfälligkeit für Nahkampfschaden'
    WARSHIPS_PIERCE = 'Warships, pierce vulnerability', 'Kriegsschiffe, Anfälligkeit für Fernkampfschaden'
    WARSHIPS_CRUSH = 'Warships, crush vulnerability', 'Kriegsschiffe, Anfälligkeit für Belagerungsschaden'
    MYTH_UNITS_HACK = 'Eligible myth units, hack vulnerability', 'Betroffene mythische Einheiten, Nahkampfschaden'
    MYTH_UNITS_PIERCE = 'Eligible myth units, pierce vulnerability', 'Betroffene mythische Einheiten, Fernkampfschaden'
    TARGET_VALUE_LIMIT = 'Total resource value limit', 'Maximaler Gesamtwert der Ziele'
    PORTAL_DISTANCE = 'Minimum portal distance', 'Mindestabstand der Portale'
    FOOD_INCOME = 'Food per second', 'Nahrung pro Sekunde'
    WOOD_INCOME = 'Wood per second', 'Holz pro Sekunde'
    GOLD_INCOME = 'Gold per second', 'Gold pro Sekunde'
    CRUSH_HIT = 'Base crush damage per hit', 'Basis-Belagerungsschaden je Treffer'
    EPICENTER_MULTIPLIER = 'Epicenter damage', 'Schaden im Epizentrum'
    MIDDLE_MULTIPLIER = 'Middle zone damage', 'Schaden in der mittleren Zone'
    OUTER_MULTIPLIER = 'Outer zone damage', 'Schaden in der äußeren Zone'
    WAVE_DURATION = 'Wave duration', 'Wellendauer'
    WITHER_DAMAGE = 'Damage to eligible targets (% of max HP)', 'Schaden an betroffenen Zielen (% der maximalen TP)'
    GATHER_BONUS = 'Gather rate bonus', 'Sammelbonus'
    GATHER_RADIUS = 'Gather bonus radius', 'Radius des Sammelbonus'
    ACTIVE_TIME = 'Configured active time', 'Konfigurierte Aktivzeit'
    COST_BASE = 'First recast cost (favor)', 'Erste erneute Nutzung (Gunst)'
    COST_INCREMENT = 'Cost increase per recast (favor)', 'Mehrkosten je erneuter Nutzung (Gunst)'
    HACK_HIT = 'Hack damage per hit', 'Nahkampfschaden je Treffer'
    PIERCE_HIT = 'Pierce damage per hit', 'Fernkampfschaden je Treffer'
    WAVE_COUNT = 'Wave count', 'Wellenanzahl'
    WAVE_RADIUS = 'Wave radius', 'Wellenradius'
    STRIKE_COUNT = 'Strike count', 'Anzahl der Einschläge'
    FREEZE_HOLD = 'Freeze hold time', 'Dauer der Erstarrung'
    STUN_TIME = 'Stun duration', 'Betäubungsdauer'
    DAMAGE_RADIUS = 'Damage radius', 'Schadensradius'
    DAMAGE_WIDTH = 'Damage area width', 'Breite des Schadensbereichs'
    DAMAGE_DEPTH = 'Damage area length', 'Länge des Schadensbereichs'
    PULL_RADIUS = 'Pull radius', 'Sogradius'
    BLAST_RADIUS = 'Explosion radius', 'Explosionsradius'
    FREE_RESEARCHES = 'Maximum free researches', 'Maximale kostenlose Forschungen'
    DECONSTRUCTION_FACTOR = 'Deconstruction time factor', 'Zeitfaktor der Dekonstruktion'
    FARM_GATHER_RATE = 'Farm gather rate', 'Sammelrate auf Feldern'
    FISH_GATHER_RATE = 'Fishing rate', 'Fischfangrate'
    GOLD_GATHER_RATE = 'Gold gather rate', 'Sammelrate für Gold'
    TRADE_RATE = 'Trade rate', 'Handelsrate'
    SLEEP_TIME = 'Sleep duration', 'Schlafdauer'
}



function Read-StringTable([string]$LanguageName, [string[]]$WantedIds) {
    $strings = [Collections.Generic.Dictionary[string,string]]::new([StringComparer]::OrdinalIgnoreCase)
    $idPattern = '[^"\r\n]+'
    if ($WantedIds) {
        $idPattern = ($WantedIds | ForEach-Object { [regex]::Escape($_) }) -join '|'
    }
    $pattern = [regex]::new('(?im)^[ \t]*ID[ \t]*=[ \t]*"(?<id>' + $idPattern + ')"[ \t]*;[ \t]*Str[ \t]*=[ \t]*"(?<text>(?:[^"\\\r\n]|\\[^\r\n])*)"')
    $table = [IO.File]::ReadAllText((Join-Path $data "strings/$LanguageName/string_table.txt"))
    foreach ($entry in $pattern.Matches($table)) {
        $value = [regex]::Replace($entry.Groups['text'].Value, '\\(["\\nrt])', {
            param($escape)
            switch -CaseSensitive ($escape.Groups[1].Value) {
                'n' { [string][char]10 }
                'r' { [string][char]13 }
                't' { [string][char]9 }
                default { $escape.Groups[1].Value }
            }
        })
        $strings[$entry.Groups['id'].Value] = $value
    }
    return ,$strings
}

$english = Read-StringTable 'English'


function Get-GameString([string]$Id) {
    if ($localized.ContainsKey($Id) -and $localized[$Id]) { return $localized[$Id] }
    if ($english.ContainsKey($Id)) { return $english[$Id] }
    throw "Missing game string '$Id'."
}

$definitions = [ordered]@{}
$powerIndex = Read-Xml (Join-Path $gameplay 'powers.xml')
foreach ($include in $powerIndex.SelectNodes('/powers/include')) {
    $relative = $include.InnerText.Replace('\', '/')
    if ($relative -notlike '*.godpowers') { continue }
    foreach ($power in (Read-Xml (Join-Path $gameplay $relative)).SelectNodes('/powers/power[@godpower][icon][displaynameid][rolloverid]')) {
        if (!$english.ContainsKey($power.displaynameid) -or !$english.ContainsKey($power.rolloverid)) { continue }
        $name = $power.GetAttribute('name')
        if ($name -notmatch '^[A-Za-z0-9_]+$' -or [string]::IsNullOrWhiteSpace($power.icon) -or $definitions.Contains($name)) {
            throw "Invalid or duplicate visible god power in $relative - '$name'."
        }
        $definitions.Add($name, [pscustomobject]@{
            Node = $power
            TitleId = $power.displaynameid
            DescriptionId = $power.rolloverid
        })
    }
}
if ($ChooseAnyPowers) {
    $variant = (Read-Xml $ChooseAnyPowers).SelectSingleNode('/powersmod/power[@name="Valor_Other_Serp"]')
    if (!$variant) { throw 'Choose Any GodPower is missing its non-Atlantean Valor variant.' }
    $definitions.Add('Valor_Other_Serp', [pscustomobject]@{
        Node = $variant
        TitleId = $variant.displaynameid
        DescriptionId = $variant.rolloverid
    })
}

# These fields retain their data meaning across power types. Configured
# active time describes the power object, which can differ from effect
# duration, especially when the power creates a permanent unit.
$commonFields = @(
    @{ Path = 'cost'; Label = 'COST_BASE'; Unit = '' }
    @{ Path = 'repeatcost'; Label = 'COST_INCREMENT'; Unit = '' }
    @{ Path = 'activetime'; Label = 'ACTIVE_TIME'; Unit = ' s' }
    @{ Path = 'radius'; Label = 'RADIUS'; Unit = ' m' }
    @{ Path = 'healspeed'; Label = 'HEALING'; Unit = '' }
    @{ Path = 'slowhealmultiplier'; Label = 'NON_IDLE_HEALING'; Unit = '×' }
    @{ Path = 'dualpowermindistance'; Label = 'PORTAL_DISTANCE'; Unit = ' m'; Type = 'Teleport' }
    @{ Path = 'wavecount'; Label = 'WAVE_COUNT'; Unit = '' }
    @{ Path = 'waveradius'; Label = 'WAVE_RADIUS'; Unit = ' m' }
    @{ Path = 'numberofstrikes'; Label = 'STRIKE_COUNT'; Unit = '' }
    @{ Path = 'freezeholdtime'; Label = 'FREEZE_HOLD'; Unit = ' s' }
    @{ Path = 'stunlength'; Label = 'STUN_TIME'; Unit = ' s' }
    @{ Path = 'damageradius'; Label = 'DAMAGE_RADIUS'; Unit = ' m' }
    @{ Path = 'damagewidth'; Label = 'DAMAGE_WIDTH'; Unit = ' m' }
    @{ Path = 'damagedepth'; Label = 'DAMAGE_DEPTH'; Unit = ' m' }
    @{ Path = 'pullradius'; Label = 'PULL_RADIUS'; Unit = ' m' }
    @{ Path = 'exploderadius'; Label = 'BLAST_RADIUS'; Unit = ' m' }
    @{ Path = 'maxfreeresearches'; Label = 'FREE_RESEARCHES'; Unit = '' }
    @{ Path = 'timefactor'; Label = 'DECONSTRUCTION_FACTOR'; Unit = '×'; Type = 'Deconstruction' }
    @{ Path = "onhiteffect[@type='Sleep']/@duration"; Label = 'SLEEP_TIME'; Unit = ' s' }
)

$stats = [ordered]@{}
$phases = [ordered]@{}
$phaseLabels = [ordered]@{
    builduptime = 'Buildup', 'Aufbau'
    activetime = 'Active phase', 'Aktivphase'
    shutdowntime = 'Fade-out', 'Ausklang'
}
$eclipsePhases = @(
    'Bonus duration: {0} s ({1} s buildup + {2} s active phase) · Fade-out: {3} s'
    'Wirkbonus: {0} s ({1} s Aufbau + {2} s Aktivphase) · Ausklang: {3} s'
)
foreach ($powerName in $definitions.Keys) {
    $power = $definitions[$powerName].Node
    $phases[$powerName] = [ordered]@{}
    if ($power.SelectSingleNode('builduptime | shutdowntime')) {
        foreach ($field in $phaseLabels.Keys) {
            if ($power.SelectSingleNode($field)) {
                $seconds = Get-Number $power $field
                if ($seconds -gt 0) {
                    $phases[$powerName][$field] = $seconds
                }
            }
        }
        if ($phases[$powerName].Count -lt 2) { $phases[$powerName].Clear() }
    }
    $rows = [Collections.Generic.List[object]]::new()
    if ($entries.Contains($powerName)) {
        $rows.AddRange([object[]]@(& $entries[$powerName]))
    }
    foreach ($field in $commonFields) {
        if (($field.Type -and $field.Type -ne $power.GetAttribute('type')) -or
            ($rows.Label -contains "STR_SERPUI_GP_$($field.Label)") -or
            ($field.Label -eq 'ACTIVE_TIME' -and $rows.Label -contains 'STR_SERPUI_GP_DURATION') -or
            $power.SelectNodes($field.Path).Count -ne 1) {
            continue
        }
        $value = Get-Number $power $field.Path
        # Three seconds is the shared activation window. It does not describe the result of an instant cast.
        if ($field.Label -eq 'ACTIVE_TIME' -and $value -eq 3) { continue }
        if ($value -ge 0) {
            $rows.Add((New-Stat $field.Label $value $field.Unit))
        }
    }
    $attackProto = $power.SelectNodes('strikeproto | attackproto')
    if ($attackProto.Count -eq 1) {
        $action = $proto.SelectNodes("/proto/unit[@name='$($attackProto[0].InnerText)']/protoaction[name='HandAttack']")
        if ($action.Count -eq 1) {
            foreach ($damageType in 'Divine', 'Crush', 'Hack', 'Pierce') {
                $label = "$($damageType.ToUpperInvariant())_HIT"
                $field = "damage[@type='$damageType']"
                if ($rows.Label -notcontains "STR_SERPUI_GP_$label" -and $action[0].SelectNodes($field).Count -eq 1) {
                    $rows.Add((New-Stat $label (Get-Number $action[0] $field)))
                }
            }
        }
    }
    $stats[$powerName] = @($rows.ToArray() | Where-Object {
        !$phases[$powerName].Count -or $_.Label -notin 'STR_SERPUI_GP_DURATION', 'STR_SERPUI_GP_ACTIVE_TIME'
    })
}



$languages = if ($AllLanguages) {
    @(Get-ChildItem -LiteralPath (Join-Path $data 'strings') -Directory | Where-Object {
        Test-Path -LiteralPath (Join-Path $_.FullName 'string_table.txt')
    } | Sort-Object Name | ForEach-Object Name)
} else {
    @($Language)
}
$arenaProtoPath = Join-Path $gameplay 'aotg_proto.xml'
$arenaProto = if (Test-Path -LiteralPath $arenaProtoPath) { Read-Xml $arenaProtoPath }
$unitIndex = @{}
foreach ($document in @($arenaProto, $proto)) {
    if ($document) {
        foreach ($unit in $document.SelectNodes('/proto/unit')) { $unitIndex[$unit.GetAttribute('name')] = $unit }
    }
}
$unitTypes = Read-Xml (Join-Path $gameplay 'unit_type_data.xml')
$spawnCatalog = Get-SerpUISpawnCatalog $proto $arenaProto $gameplay $ages $definitions
$effectCatalog = Get-SerpUIEffectRows $unitTypes $ages $definitions $unitIndex
$nestedEffects = @{}
foreach ($name in $effectCatalog.Keys) {
    $rows = $effectCatalog[$name]
    if (!$rows.Count) { continue }

    # Decide layout once so a power has the same card indexes in every locale.
    # Up to three short modifiers that share a single line can stay inline.
    $englishEffects = @(Format-SerpUIEffectRows $rows 0 $culture { param($id) $english[$id] })
    if ($englishEffects.Count -eq 1 -and $englishEffects[0].Segments.Count -le 3 -and $englishEffects[0].Text.Length -le 150) {
        continue
    }
    $nestedEffects[$name] = if ($rows | Where-Object HeadingId) {
        'Effects by age', 'Effekte je Zeitalter'
    } else {
        'Additional effects', 'Weitere Effekte'
    }
}
$wantedIds = @(
    Get-SerpUIStatIconLabelIds
    foreach ($name in $definitions.Keys) {
        $definitions[$name].TitleId
        $definitions[$name].DescriptionId
        $stats[$name] | Where-Object { $_.Label -notlike 'STR_SERPUI_GP_*' } | ForEach-Object Label
        $stats[$name] | Where-Object AgeId | ForEach-Object AgeId
        foreach ($effect in $effectCatalog[$name]) {
            if ($effect.HeadingId) { $effect.HeadingId }
            $effect.Items | ForEach-Object { if ($_.TargetId) { $_.TargetId }; $_.Exclusions | Where-Object { $_ -like 'STR_*' } }
        }
        foreach ($spawn in $spawnCatalog[$name]) {
            if ($spawn.NameId -and !$spawn.NameLabel) { $spawn.NameId }
            if ($spawn.SourceId) { $spawn.SourceId }
            if ($spawn.AgeId) { $spawn.AgeId }
            foreach ($stat in $spawn.Stats) {
                if ($stat.Label -like 'STR_*') { $stat.Label }
                if ($stat.TargetId) { $stat.TargetId }
                if ($stat.ActionNameId) { $stat.ActionNameId }
            }
        }
    }
) | Sort-Object -Unique
$translations = [ordered]@{}
foreach ($selected in $languages) {
    Write-Verbose "Reading $selected Godpower text."
    $localized = if ($selected -eq 'English') { $english } else { Read-StringTable $selected $wantedIds }
    $labelColumn = [int]($selected -eq 'German')
    $numberCulture = if ($labelColumn) { [Globalization.CultureInfo]::GetCultureInfo('de-DE') } else { $culture }
    $languagePowers = [ordered]@{}
    foreach ($powerName in $definitions.Keys) {
        $definition = $definitions[$powerName]
        $description = Get-GameString $definition.DescriptionId
        $title = Get-GameString $definition.TitleId
        if (!$title -or !$description) { throw "Empty required text for $powerName in $selected." }
        $effects = @(Format-SerpUIEffectRows $effectCatalog[$powerName] $labelColumn $numberCulture ${function:Get-GameString})
        $languagePowers[$powerName] = [pscustomobject]@{
            Title = $title
            Description = $description
            HasPhases = $phases[$powerName].Count -gt 0
            BaseStats = @(
                $powerPhases = $phases[$powerName]
                if ($powerPhases.Count) {
                    $phaseText = if ($powerName -eq 'Eclipse' -and $powerPhases.Count -eq 3) {
                        # The Eclipse bonus starts with buildup and ends before fade-out (tested on 19.18883).
                        $phaseValues = @(
                            $powerPhases.builduptime + $powerPhases.activetime
                            $powerPhases.builduptime
                            $powerPhases.activetime
                            $powerPhases.shutdowntime
                        ) | ForEach-Object { $_.ToString('0.############################', $numberCulture) }
                        $eclipsePhases[$labelColumn] -f $phaseValues
                    } else {
                        $parts = foreach ($field in $powerPhases.Keys) {
                            $phaseLabels[$field][$labelColumn] + ': ' + $powerPhases[$field].ToString('0.############################', $numberCulture) + ' s'
                        }
                        $parts -join ' · '
                    }
                    [pscustomobject]@{ Key = 'STR_SERPUI_GP_PHASES'; Text = $phaseText; LabelText = $phaseLabels.activetime[$labelColumn]; Plural = $true }
                }
                foreach ($stat in $stats[$powerName]) {
                    $label = if ($stat.Label.StartsWith('STR_SERPUI_GP_')) {
                        $key = $stat.Label.Substring('STR_SERPUI_GP_'.Length)
                        if (!$labels.Contains($key)) { throw "Missing tooltip label $key." }
                        $labels[$key][$labelColumn]
                    } else {
                        Get-GameString $stat.Label
                    }
                    $statLabel = $label
                    if ($stat.AgeId) { $label += ' (' + (Get-GameString $stat.AgeId) + ')' }
                    [pscustomobject]@{ Key = $stat.Label; Text = $label + ': ' + $stat.Value; LabelText = $statLabel; AgeId = $stat.AgeId }
                }
                if (!$nestedEffects.ContainsKey($powerName)) { $effects }
            )
            SpawnCards = @(
                Format-SerpUISpawnRows $spawnCatalog[$powerName] $labelColumn ${function:Get-GameString}
                if ($nestedEffects.ContainsKey($powerName)) {
                    $effectSegments = @(
                        foreach ($effect in $effects) {
                            $first = $true
                            $afterHeading = $false
                            foreach ($segment in $effect.Segments) {
                                [pscustomobject]@{
                                    Text = $segment.Text
                                    AltText = $segment.AltText
                                    Icon = $segment.Icon
                                    HoverLabel = $segment.HoverLabel
                                    HasBaseNumber = $segment.HasBaseNumber
                                    NewLineBefore = $first
                                    Separator = if ($afterHeading) { ' ' }
                                }
                                $first = $false
                                $afterHeading = $segment.IsHeading
                            }
                        }
                    )
                    [pscustomobject]@{
                        Summary = $nestedEffects[$powerName][$labelColumn]
                        Segments = $effectSegments
                        AgeIndex = -1
                        IconPath = ($effectSegments | Where-Object Icon | Select-Object -First 1).Icon
                    }
                }
            )
        }
    }
    $translations[$selected] = $languagePowers
}

[pscustomobject]@{
    Powers = $definitions
    Proto = $proto
    Translations = $translations
}

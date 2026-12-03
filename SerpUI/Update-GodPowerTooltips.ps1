
param(
    [Parameter(Mandatory)] [string]$SnapshotPath,
    [string]$Language = 'English', [switch]$AllLanguages,
    [string]$ChooseAnyPowers
)

$ErrorActionPreference = 'Stop'
$culture = [Globalization.CultureInfo]::InvariantCulture
$data = Join-Path (Resolve-Path -LiteralPath $SnapshotPath).Path 'game/data'
$gameplay = Join-Path $data 'gameplay'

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

function New-Stat([string]$Label, [decimal]$Number, [string]$Unit = '') {
    if ($Label -notlike 'STR_*') {
        $Label = "STR_SERPUI_GP_$Label"
    }
    [pscustomobject]@{
        Label = $Label
        Value = $Number.ToString('0.############################', $culture) + $Unit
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
        New-Stat TITAN_MULTIPLIER (Get-Number $strike "damagebonus[@type='AbstractTitan']") '×'
    }
    Sentinel = {
        New-Stat GUARDS (Get-Number $power "createunit[.='Sentinel']/@quantity")
    }
    Lure = {
        for ($age = 1; $age -le $ages.Count; $age++) {
            $label = (Get-RequiredNode $ages[$age - 1] 'displaynameid').InnerText
            New-Stat $label (Get-Number $power "ageinfo[.='$age']/@maxfood")
        }
    }
    Restoration = {
        New-Stat DURATION (Get-Number $power 'activetime') ' s'
        New-Stat RADIUS (Get-Number $power 'radius') ' m'
        New-Stat HEALING (Get-Number $power 'healspeed')
        New-Stat NON_IDLE_HEALING (Get-Number $power 'slowhealmultiplier') '×'
    }
    Valor_Other_Serp = {
        New-Stat VALOR_HP (Get-Number $power "unitmodify[.='MaxHP'][@apply='multiply']/@amount") '×'
        New-Stat VALOR_DAMAGE (Get-Number $power "unitmodify[.='Damage'][@apply='multiply']/@amount") '×'
        New-Stat VALOR_GATHER (Get-Number $power "unitmodify[.='GatherRate'][@apply='multiply']/@amount") '×'
        New-Stat BUILD_MULTIPLIER (Get-Number $power "unitmodify[.='BuildRate'][@apply='multiply']/@amount") '×'
        New-Stat VALOR_RANGE (Get-Number $power "unitmodify[.='RangeAbsolute'][@apply='add']/@amount") ' m'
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
        New-Stat BUILDING_MULTIPLIER (Get-Number $attack "damagebonus[@type='Building']") '×'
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
    SolarShield = {
        foreach ($age in $ages) {
            $ageName = (Get-RequiredNode $age 'name').InnerText
            $label = (Get-RequiredNode $age 'displaynameid').InnerText
            New-Stat $label (Get-Number $power "unitmodify[.='MaxShieldPoints'][@age='$ageName'][@apply='Add']/@amount")
        }
        New-Stat SHIELD_REGEN (Get-Number $power "unitmodify[.='ShieldRegenRate'][@apply='Add']/@amount")
    }
    GreatHunt = {
        foreach ($age in 1..$ages.Count) {
            $label = (Get-RequiredNode $ages[$age - 1] 'displaynameid').InnerText
            New-Stat $label (Get-Number $power "maxfood[@age='$age']")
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
    TITAN_MULTIPLIER = 'Damage against Titans', 'Schaden gegen Titanen'
    GUARDS = 'Guards created', 'Erschaffene Wächter'
    FOOD_LIMIT_HEADER = 'Food limit by age', 'Nahrungslimit je Zeitalter'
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
    BUILDING_MULTIPLIER = 'Damage against buildings', 'Schaden gegen Gebäude'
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
    SPAWN_COUNT = 'Configured spawn count', 'Konfigurierte Spawn-Anzahl'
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
    WALL_SEGMENTS = 'Wall segments', 'Mauersegmente'
    FREE_RESEARCHES = 'Maximum free researches', 'Maximale kostenlose Forschungen'
    RECRUIT_COUNT = 'Cocoons created', 'Erschaffene Kokons'
    TREE_COUNT = 'Trees created', 'Erschaffene Bäume'
    DECONSTRUCTION_FACTOR = 'Deconstruction time factor', 'Zeitfaktor der Dekonstruktion'
    FARM_GATHER_RATE = 'Farm gather rate', 'Sammelrate auf Feldern'
    FISH_GATHER_RATE = 'Fishing rate', 'Fischfangrate'
    GOLD_GATHER_RATE = 'Gold gather rate', 'Sammelrate für Gold'
    TRADE_RATE = 'Trade rate', 'Handelsrate'
    SHIELD_BY_AGE = 'Shield points by age', 'Schildpunkte je Zeitalter'
    SHIELD_REGEN = 'Added shield regeneration', 'Zusätzliche Schildregeneration'
    SPEED_MULTIPLIER = 'Movement speed', 'Bewegungsgeschwindigkeit'
    BUILD_MULTIPLIER = 'Build rate', 'Baurate'
    VALOR_HP = 'Maximum hit points', 'Maximale Trefferpunkte'
    VALOR_DAMAGE = 'Damage', 'Schaden'
    VALOR_GATHER = 'Gather rate', 'Sammelrate'
    VALOR_RANGE = 'Added range', 'Zusätzliche Reichweite'
    SLEEP_TIME = 'Sleep duration', 'Schlafdauer'
    FAVOR_ON_DEATH = 'Favor on death', 'Gunst beim Tod'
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
    @{ Path = 'createunit[not(starts-with(., "VFX"))]/@quantity'; Label = 'SPAWN_COUNT'; Unit = '' }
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
    @{ Path = 'wallsegmentcount'; Label = 'WALL_SEGMENTS'; Unit = '' }
    @{ Path = 'maxfreeresearches'; Label = 'FREE_RESEARCHES'; Unit = '' }
    @{ Path = 'numbertocreate'; Label = 'RECRUIT_COUNT'; Unit = ''; Type = 'Spiders' }
    @{ Path = 'totalnumberoftrees'; Label = 'TREE_COUNT'; Unit = '' }
    @{ Path = 'timefactor'; Label = 'DECONSTRUCTION_FACTOR'; Unit = '×'; Type = 'Deconstruction' }
    @{ Path = "unitmodify[.='Speed'][@apply='Multiply'][not(@age)]/@amount"; Label = 'SPEED_MULTIPLIER'; Unit = '×' }
    @{ Path = "unitmodify[.='BuildRate'][@apply='Multiply'][not(@age)]/@amount"; Label = 'BUILD_MULTIPLIER'; Unit = '×' }
    @{ Path = "unitmodify[.='FavorDeathReward'][@apply='Set'][not(@age)]/@amount"; Label = 'FAVOR_ON_DEATH'; Unit = '' }
    @{ Path = "onhiteffect[@type='Sleep']/@duration"; Label = 'SLEEP_TIME'; Unit = ' s' }
)

$stats = [ordered]@{}
foreach ($powerName in $definitions.Keys) {
    $power = $definitions[$powerName].Node
    $rows = [Collections.Generic.List[object]]::new()
    if ($entries.Contains($powerName)) {
        $rows.AddRange([object[]]@(& $entries[$powerName]))
    }
    foreach ($field in $commonFields) {
        if (($field.Type -and $field.Type -ne $power.GetAttribute('type')) -or
            ($rows.Label -contains "STR_SERPUI_GP_$($field.Label)") -or
            ($field.Label -eq 'ACTIVE_TIME' -and $rows.Label -contains 'STR_SERPUI_GP_DURATION') -or
            ($field.Label -eq 'SPAWN_COUNT' -and $rows.Label -contains 'STR_SERPUI_GP_GUARDS') -or
            $power.SelectNodes($field.Path).Count -ne 1) {
            continue
        }
        $value = Get-Number $power $field.Path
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
    $stats[$powerName] = $rows.ToArray()
}



$languages = if ($AllLanguages) {
    @(Get-ChildItem -LiteralPath (Join-Path $data 'strings') -Directory | Where-Object {
        Test-Path -LiteralPath (Join-Path $_.FullName 'string_table.txt')
    } | Sort-Object Name | ForEach-Object Name)
} else {
    @($Language)
}
$wantedIds = @(
    foreach ($name in $definitions.Keys) {
        $definitions[$name].TitleId
        $definitions[$name].DescriptionId
        $stats[$name] | Where-Object { $_.Label -notlike 'STR_SERPUI_GP_*' } | ForEach-Object Label
    }
) | Sort-Object -Unique
$translations = [ordered]@{}
foreach ($selected in $languages) {
    Write-Verbose "Reading $selected Godpower text."
    $localized = if ($selected -eq 'English') { $english } else { Read-StringTable $selected $wantedIds }
    $labelColumn = [int]($selected -eq 'German')
    $languagePowers = [ordered]@{}
    foreach ($powerName in $definitions.Keys) {
        $definition = $definitions[$powerName]
        $description = Get-GameString $definition.DescriptionId
        $title = Get-GameString $definition.TitleId
        if (!$title -or !$description) { throw "Empty required text for $powerName in $selected." }
        $languagePowers[$powerName] = [pscustomobject]@{
            Title = $title
            Description = $description
            BaseStats = @(
                foreach ($stat in $stats[$powerName]) {
                    $label = if ($stat.Label.StartsWith('STR_SERPUI_GP_')) {
                        $key = $stat.Label.Substring('STR_SERPUI_GP_'.Length)
                        if (!$labels.Contains($key)) { throw "Missing tooltip label $key." }
                        $labels[$key][$labelColumn]
                    } else {
                        Get-GameString $stat.Label
                    }
                    [pscustomobject]@{ Key = $stat.Label; Text = $label + ': ' + $stat.Value }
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

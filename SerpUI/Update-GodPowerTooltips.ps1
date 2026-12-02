[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string]$SnapshotPath,

    [Parameter(Mandatory)]
    [ValidatePattern('^[0-9]+(?:\.[0-9]+)*(?: / [0-9]+)?$')]
    [string]$Build,

    [string]$OutputRoot = $PSScriptRoot,

    [switch]$Live,

    [System.Collections.IDictionary]$LiveCoveredRows
)

$ErrorActionPreference = 'Stop'
$culture = [Globalization.CultureInfo]::InvariantCulture
$utf8 = [Text.UTF8Encoding]::new($true)
$OutputRoot = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputRoot)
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

function Get-IconPath([string]$Path) {
    $path = $Path.Replace('\', '/').Replace('//', '/')
    if ($path -notmatch '^/?resources/') {
        $path = '/resources/' + $path.TrimStart('/')
    }
    return '/' + $path.TrimStart('/')
}

function Add-Identity($Owners, [string]$Key, [string]$Owner) {
    if (!$Owners.ContainsKey($Key)) {
        $Owners[$Key] = [Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
    }
    $null = $Owners[$Key].Add($Owner)
}

function Sort-Ordinal([string[]]$Values) {
    [Array]::Sort($Values, [StringComparer]::Ordinal)
    return $Values
}

function ConvertTo-XamlAttribute([string]$Value) {
    if ($Value.StartsWith('{')) {
        $Value = '{}' + $Value
    }
    return [Security.SecurityElement]::Escape($Value)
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
    SLEEP_TIME = 'Sleep duration', 'Schlafdauer'
    FAVOR_ON_DEATH = 'Favor on death', 'Gunst beim Tod'
}

$englishIds = [Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
foreach ($line in [IO.File]::ReadLines((Join-Path $data 'strings/English/string_table.txt'))) {
    if ($line -match '^\s*ID\s*=\s*"([^"]+)"') {
        $null = $englishIds.Add($Matches[1])
    }
}
$definitions = [ordered]@{}
$byPresentation = @{}
$iconOwners = @{}
$titleIds = @{}
$powerIndex = Read-Xml (Join-Path $gameplay 'powers.xml')
foreach ($include in $powerIndex.SelectNodes('/powers/include')) {
    $relative = $include.InnerText.Replace('\', '/').Replace('//', '/')
    if ($relative -notlike '*.godpowers') {
        continue
    }
    $isPantheon = $relative -notmatch '/(aotg|shared|spc)\.godpowers$'
    foreach ($power in (Read-Xml (Join-Path $gameplay $relative)).SelectNodes('/powers/power[@godpower]')) {
        $name = $power.GetAttribute('name')
        $icon = $power.SelectSingleNode('icon')
        $title = $power.SelectSingleNode('displaynameid')
        $rollover = $power.SelectSingleNode('rolloverid')
        if (!$icon.InnerText -or !$englishIds.Contains($title.InnerText) -or !$englishIds.Contains($rollover.InnerText)) {
            # Hidden records can still reuse a visible power's icon. Keep them
            # out of its standalone icon matcher.
            if ($icon.InnerText) {
                Add-Identity $iconOwners (Get-IconPath $icon.InnerText) $name
            }
            if ($title.InnerText) {
                Add-Identity $titleIds $title.InnerText $name
            }
            continue
        }
        $definition = [pscustomobject]@{
            Name = $name
            Node = $power
            Icon = Get-IconPath $icon.InnerText
            Title = $title.InnerText
            Rollover = $rollover.InnerText
            IsStandard = $isPantheon -and $name -notmatch '(?:SPC|HIDDEN)$'
        }
        $definitions.Add($name, $definition)
        $key = "$($definition.Title)|$($definition.Icon)"
        if (!$byPresentation.ContainsKey($key)) {
            $byPresentation[$key] = [Collections.Generic.List[object]]::new()
        }
        $byPresentation[$key].Add($definition)
    }
}

# Identical title and icon cannot distinguish mode variants in the stock UI.
# Prefer the standard definition in such a group and label that footer.
$hasVariants = @{}
$staticPowers = [Collections.Generic.List[string]]::new()
foreach ($group in $byPresentation.Values) {
    $definition = $group | Where-Object IsStandard | Select-Object -First 1
    if (!$definition -and $group.Count -eq 1) {
        $definition = $group[0]
    }
    if ($definition) {
        $owner = $definition.Name
        $staticPowers.Add($owner)
        $hasVariants[$owner] = $group.Count -gt 1
    } else {
        $owner = $group[0].Name + ':ambiguous'
    }
    Add-Identity $iconOwners $group[0].Icon $owner
    Add-Identity $titleIds $group[0].Title $owner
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

$titleOwners = @{}
$titlePairs = @{}
$titlesByLanguage = @{}
$files = [ordered]@{}
$languages = Get-ChildItem (Join-Path $data 'strings') -Directory | Sort-Object Name
if ('English' -notin $languages.Name -or 'German' -notin $languages.Name) {
    throw 'The snapshot needs the English and German string tables.'
}
foreach ($language in $languages) {
    $titlesByLanguage[$language.Name] = [Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
    $table = Join-Path $language.FullName 'string_table.txt'
    foreach ($line in [IO.File]::ReadLines($table)) {
        if ($line -match '^\s*ID\s*=\s*"([^"]+)"\s*;\s*Str\s*=\s*"((?:[^"\\]|\\.)*)"') {
            $id = $Matches[1]
            $title = $Matches[2].Replace('\"', '"').Replace('\\', '\')
            if ($titleIds.ContainsKey($id) -and $title) {
                $null = $titlesByLanguage[$language.Name].Add($title)
                foreach ($owner in $titleIds[$id]) {
                    Add-Identity $titleOwners $title $owner
                    if ($definitions.Contains($owner)) {
                        Add-Identity $titlePairs "$title|$($definitions[$owner].Icon)" $owner
                    }
                }
            }
        }
    }
    $column = [int]($language.Name -eq 'German')
    $strings = @('ID = "STR_SERPUI_GP_LOCALE" ; Str = "{0}"' -f $language.Name) + @(foreach ($key in $labels.Keys) {
        'ID = "STR_SERPUI_GP_{0}" ; Str = "{1}"' -f $key, $labels[$key][$column]
    })
    $files["game/data/strings/$($language.Name)/stringmods.txt"] = ($strings -join "`r`n") + "`r`n"
}

$xaml = [Collections.Generic.List[string]]::new()
$xaml.Add(@"
<!-- Generated by Update-GodPowerTooltips.ps1 from build $Build. -->
<ResourceDictionary
    xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
    xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
    xmlns:core="clr-namespace:CoreUI">

    <Style x:Key="SerpUIGodPowerStatLabel" TargetType="TextBlock">
        <Setter Property="Margin" Value="0,1,18,1" />
        <Setter Property="MaxWidth" Value="320" />
        <Setter Property="HorizontalAlignment" Value="Left" />
        <Setter Property="TextAlignment" Value="Left" />
        <Setter Property="TextWrapping" Value="Wrap" />
    </Style>

    <Style x:Key="SerpUIGodPowerStatValue" TargetType="TextBlock">
        <Setter Property="Margin" Value="0,1" />
        <Setter Property="FontWeight" Value="SemiBold" />
        <Setter Property="HorizontalAlignment" Value="Right" />
        <Setter Property="VerticalAlignment" Value="Top" />
        <Setter Property="TextAlignment" Value="Right" />
    </Style>
"@)

$staticPowerNames = Sort-Ordinal $staticPowers.ToArray()
$templates = [ordered]@{}
foreach ($powerName in $staticPowerNames) {
    $templates[$powerName] = $stats[$powerName]
}

if ($null -eq $LiveCoveredRows) {
    $LiveCoveredRows = [ordered]@{
        Bolt = @('STR_SERPUI_GP_DIVINE_HIT')
        Restoration = @('STR_SERPUI_GP_RADIUS', 'STR_SERPUI_GP_DURATION')
        Pestilence = @('STR_SERPUI_GP_RADIUS')
    }
}
$livePowerNames = Sort-Ordinal @($LiveCoveredRows.Keys)
$liveTemplates = @{}
if ($Live) {
    foreach ($powerName in $livePowerNames) {
        if (!$definitions.Contains($powerName)) {
            throw "No display definition for live power '$powerName'."
        }
        $templateName = "${powerName}Live"
        $templates[$templateName] = @($stats[$powerName] | Where-Object Label -notin $LiveCoveredRows[$powerName])
        $liveTemplates[$templateName] = $definitions[$powerName]
    }
}

foreach ($templateName in $templates.Keys) {
    $rows = $templates[$templateName]
    $heading = if ($hasVariants[$templateName]) { 'STANDARD_VALUES' } else { 'BASE_VALUES' }
    $xaml.Add(@"

    <DataTemplate x:Key="SerpUIGodPower$templateName">
        <StackPanel Margin="12,0,12,10">
"@)
    if ($liveTemplates.ContainsKey($templateName)) {
        $rollover = $liveTemplates[$templateName].Rollover
        $xaml.Add("            <TextBlock Margin=`"0,0,0,6`" TextWrapping=`"Wrap`" Text=`"{core:LocString $rollover}`" />")
    }
    if (!$rows.Count) {
        $xaml.Add("        </StackPanel>`r`n    </DataTemplate>")
        continue
    }
    $xaml.Add("            <TextBlock Margin=`"0,0,0,3`" FontWeight=`"SemiBold`" Text=`"{core:LocString STR_SERPUI_GP_$heading}`" />")
    $ageHeading = switch -CaseSensitive ($templateName) {
        { $_ -in 'Lure', 'GreatHunt', 'LureLive', 'GreatHuntLive' } { 'FOOD_LIMIT_HEADER' }
        { $_ -in 'SolarShield', 'SolarShieldLive' } { 'SHIELD_BY_AGE' }
    }
    if ($ageHeading) {
        $xaml.Add("            <TextBlock Text=`"{core:LocString STR_SERPUI_GP_$ageHeading}`" />")
    }
    $xaml.Add(@'
            <Grid HorizontalAlignment="Left">
                <Grid.ColumnDefinitions>
                    <ColumnDefinition Width="Auto" />
                    <ColumnDefinition Width="Auto" />
                </Grid.ColumnDefinitions>
                <Grid.RowDefinitions>
'@)
    foreach ($stat in $rows) {
        $xaml.Add('                    <RowDefinition Height="Auto" />')
    }
    $xaml.Add('                </Grid.RowDefinitions>')
    $row = 0
    foreach ($stat in $rows) {
        if ($stat.Label -like 'STR_SERPUI_GP_*' -and !$labels.Contains($stat.Label.Substring('STR_SERPUI_GP_'.Length))) {
            throw "Missing localization for $($stat.Label)."
        }
        $xaml.Add(@"
                <TextBlock Grid.Row="$row" Style="{StaticResource SerpUIGodPowerStatLabel}" Text="{core:LocString $($stat.Label)}" />
                <TextBlock Grid.Row="$row" Grid.Column="1" Style="{StaticResource SerpUIGodPowerStatValue}" Text="$($stat.Value)" />
"@)
        $row++
    }
    $xaml.Add("            </Grid>`r`n        </StackPanel>`r`n    </DataTemplate>")
}


function Add-LookupTrigger([string]$Path, [string]$Value, [string]$Template, [switch]$Show) {
    $literal = ConvertTo-XamlAttribute $Value
    $xaml.Add(@"
                        <DataTrigger Binding="{Binding $Path}" Value="$literal">
                            <Setter Property="ContentTemplate" Value="{StaticResource $Template}" />
"@)
    if ($Show) {
        $xaml.Add('                            <Setter Property="Visibility" Value="Visible" />')
    }
    $xaml.Add('                        </DataTrigger>')
}

$staticLookup = foreach ($powerName in $staticPowerNames) {
    if (!$stats[$powerName].Count) {
        continue
    }
    $icon = $definitions[$powerName].Icon
    $titles = Sort-Ordinal @($titleOwners.Keys | Where-Object {
        $titleOwners[$_].Count -eq 1 -and $titleOwners[$_].Contains($powerName)
    })
    $uniqueIcon = $iconOwners[$icon].Count -eq 1 -and $iconOwners[$icon].Contains($powerName)
    $pairs = @()
    if (!$uniqueIcon -and $titles.Count -eq 0) {
        $pairs = Sort-Ordinal @($titlePairs.Keys | Where-Object {
            $titlePairs[$_].Count -eq 1 -and $titlePairs[$_].Contains($powerName)
        })
    }
    [pscustomobject]@{
        Name = $powerName
        Icon = $icon
        UniqueIcon = $uniqueIcon
        Titles = $titles
        Pairs = $pairs
    }
}

# The native tooltip instantiates all bindings in an applied style. Only
# evaluate the localized aliases for the current locale and English fallback.
foreach ($language in $languages.Name) {
    $xaml.Add(@"

    <DataTemplate x:Key="SerpUIGodPowerTitles$language">
        <ContentControl Content="{Binding}" Focusable="False">
            <ContentControl.Style>
                <Style TargetType="ContentControl">
                    <Setter Property="Visibility" Value="Collapsed" />
                    <Style.Triggers>
"@)
    foreach ($power in $staticLookup) {
        foreach ($title in $power.Titles) {
            if ($titlesByLanguage[$language].Contains($title) -or $titlesByLanguage.English.Contains($title)) {
                Add-LookupTrigger 'Title' $title "SerpUIGodPower$($power.Name)" -Show
            }
        }
        foreach ($pair in $power.Pairs) {
            $title = $pair.Substring(0, $pair.Length - $power.Icon.Length - 1)
            if (!$titlesByLanguage[$language].Contains($title) -and !$titlesByLanguage.English.Contains($title)) {
                continue
            }
            $title = ConvertTo-XamlAttribute $title
            foreach ($uri in $power.Icon, $power.Icon.TrimStart('/')) {
                $literal = ConvertTo-XamlAttribute $uri
                $xaml.Add(@"
                        <MultiDataTrigger>
                            <MultiDataTrigger.Conditions>
                                <Condition Binding="{Binding Title}" Value="$title" />
                                <Condition Binding="{Binding GodAbilityIcon.UriSource}" Value="$literal" />
                            </MultiDataTrigger.Conditions>
                            <Setter Property="ContentTemplate" Value="{StaticResource SerpUIGodPower$($power.Name)}" />
                            <Setter Property="Visibility" Value="Visible" />
                        </MultiDataTrigger>
"@)
            }
        }
    }
    $xaml.Add(@'
                    </Style.Triggers>
                </Style>
            </ContentControl.Style>
        </ContentControl>
    </DataTemplate>
'@)
}

$xaml.Add(@'

    <DataTemplate x:Key="SerpUIGodPowerDetails">
        <Grid>
            <TextBlock x:Name="SerpUIGodPowerLocale" Text="{core:LocString STR_SERPUI_GP_LOCALE}" Visibility="Collapsed" />
            <ContentControl Content="{Binding}" Focusable="False">
                <ContentControl.Style>
                    <Style TargetType="ContentControl">
                        <Setter Property="ContentTemplate" Value="{StaticResource SerpUIGodPowerTitlesEnglish}" />
                        <Style.Triggers>
'@)
foreach ($language in $languages.Name | Where-Object { $_ -ne 'English' }) {
    Add-LookupTrigger 'Text, ElementName=SerpUIGodPowerLocale' $language "SerpUIGodPowerTitles$language"
}
foreach ($power in $staticLookup | Where-Object UniqueIcon) {
    foreach ($uri in $power.Icon, $power.Icon.TrimStart('/')) {
        Add-LookupTrigger 'GodAbilityIcon.UriSource' $uri "SerpUIGodPower$($power.Name)"
    }
}
if ($Live) {
    foreach ($powerName in $livePowerNames) {
        Add-LookupTrigger 'Title' "$powerName [Live]" "SerpUIGodPower$($powerName)Live"
    }
}

$xaml.Add(@'
                        </Style.Triggers>
                    </Style>
                </ContentControl.Style>
            </ContentControl>
        </Grid>
    </DataTemplate>
</ResourceDictionary>
'@)

$resourcePath = 'game/ui_myth/Content/InGame/SerpUI_GodPowerDetails.xaml'
$files[$resourcePath] = (($xaml -join "`n") -replace '\r?\n', "`r`n") + "`r`n"
$null = [xml]$files[$resourcePath]

# Validate all source references and the generated XML before touching the previous output.
foreach ($relative in $files.Keys) {
    $path = [IO.Path]::GetFullPath((Join-Path $OutputRoot $relative))
    $null = [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($path))
    if ([IO.File]::Exists($path) -and [IO.File]::ReadAllText($path) -ceq $files[$relative]) {
        continue
    }
    $temporary = "$path.$([Guid]::NewGuid().ToString('N')).tmp"
    try {
        [IO.File]::WriteAllText($temporary, $files[$relative], $utf8)
        if ([IO.File]::Exists($path)) {
            $backup = "$temporary.bak"
            [IO.File]::Replace($temporary, $path, $backup)
            [IO.File]::Delete($backup)
        } else {
            [IO.File]::Move($temporary, $path)
        }
    } finally {
        [IO.File]::Delete($temporary)
    }
}

Write-Output "Generated $($stats.Count) god power tooltips and labels for $($languages.Count) languages from build $Build."

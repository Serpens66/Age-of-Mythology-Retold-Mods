[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string]$SnapshotPath,

    [Parameter(Mandatory)]
    [ValidatePattern('^[0-9]+(?:\.[0-9]+)*(?: / [0-9]+)?$')]
    [string]$Build,

    [string]$OutputRoot = $PSScriptRoot,

    [switch]$Live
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

function ConvertTo-XamlAttribute([string]$Value) {
    if ($Value.StartsWith('{')) {
        $Value = '{}' + $Value
    }
    return [Security.SecurityElement]::Escape($Value)
}

$powerFile = 'god_powers/greek.godpowers'
$greek = (Read-Xml (Join-Path $gameplay $powerFile)).DocumentElement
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
}

$stats = [ordered]@{}
foreach ($powerName in $entries.Keys) {
    $power = Get-RequiredNode $greek "power[@name='$powerName']"
    $stats[$powerName] = @(& $entries[$powerName])
}
foreach ($power in $greek.SelectNodes('power')) {
    if (!$stats.Contains($power.GetAttribute('name'))) {
        throw "No field mapping for Greek power '$($power.GetAttribute('name'))'."
    }
}

# A mode-specific version can share both the stock icon and title. Treat it as
# the same display identity and label the values as those of the standard power.
$greekByDisplay = @{}
$hasVariants = @{}
foreach ($power in $greek.SelectNodes('power')) {
    $icon = Get-IconPath (Get-RequiredNode $power 'icon').InnerText
    $displayId = (Get-RequiredNode $power 'displaynameid').InnerText
    $greekByDisplay.Add("$displayId|$icon", $power.GetAttribute('name'))
}
$iconOwners = @{}
$titleIds = @{}
$powerIndex = Read-Xml (Join-Path $gameplay 'powers.xml')
foreach ($include in $powerIndex.SelectNodes('/powers/include')) {
    $relative = $include.InnerText.Replace('\', '/').Replace('//', '/')
    if ($relative -notlike '*.godpowers') {
        continue
    }
    foreach ($definition in (Read-Xml (Join-Path $gameplay $relative)).SelectNodes('/powers/power')) {
        $name = $definition.GetAttribute('name')
        $owner = if ($relative -eq $powerFile) { $name } else { "$relative/$name" }
        $icon = $definition.SelectSingleNode('icon')
        $title = $definition.SelectSingleNode('displaynameid')
        if ($icon -and $icon.InnerText) {
            $uri = Get-IconPath $icon.InnerText
            $displayKey = "$($title.InnerText)|$uri"
            if ($relative -ne $powerFile -and $greekByDisplay.ContainsKey($displayKey)) {
                $owner = $greekByDisplay[$displayKey]
                $hasVariants[$owner] = $true
            }
            Add-Identity $iconOwners $uri $owner
        }
        if ($title -and $title.InnerText) {
            Add-Identity $titleIds $title.InnerText $owner
        }
    }
}

$titleOwners = @{}
$files = [ordered]@{}
$languages = Get-ChildItem (Join-Path $data 'strings') -Directory | Sort-Object Name
if ('English' -notin $languages.Name -or 'German' -notin $languages.Name) {
    throw 'The snapshot needs the English and German string tables.'
}
foreach ($language in $languages) {
    $table = Join-Path $language.FullName 'string_table.txt'
    foreach ($line in [IO.File]::ReadLines($table)) {
        if ($line -match '^\s*ID\s*=\s*"([^"]+)"\s*;\s*Str\s*=\s*"((?:[^"\\]|\\.)*)"') {
            $id = $Matches[1]
            $title = $Matches[2].Replace('\"', '"').Replace('\\', '\')
            if ($titleIds.ContainsKey($id) -and $title) {
                foreach ($owner in $titleIds[$id]) {
                    Add-Identity $titleOwners $title $owner
                }
            }
        }
    }
    $column = [int]($language.Name -eq 'German')
    $strings = foreach ($key in $labels.Keys) {
        'ID = "STR_SERPUI_GP_{0}" ; Str = "{1}"' -f $key, $labels[$key][$column]
    }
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

$templates = [ordered]@{}
foreach ($powerName in $stats.Keys) {
    $templates[$powerName] = $stats[$powerName]
}
$liveRows = [ordered]@{
    Bolt = @('STR_SERPUI_GP_DIVINE_HIT')
    Restoration = @('STR_SERPUI_GP_RADIUS', 'STR_SERPUI_GP_DURATION')
    Pestilence = @('STR_SERPUI_GP_RADIUS')
}
if ($Live) {
    foreach ($powerName in $liveRows.Keys) {
        $templates["${powerName}Live"] = @($stats[$powerName] | Where-Object Label -notin $liveRows[$powerName])
    }
}

foreach ($templateName in $templates.Keys) {
    $rows = $templates[$templateName]
    $heading = if ($hasVariants[$templateName]) { 'STANDARD_VALUES' } else { 'BASE_VALUES' }
    $xaml.Add(@"

    <DataTemplate x:Key="SerpUIGodPower$templateName">
        <StackPanel Margin="12,0,12,10">
            <TextBlock Margin="0,0,0,3" FontWeight="SemiBold" Text="{core:LocString STR_SERPUI_GP_$heading}" />
"@)
    if ($templateName -eq 'Lure') {
        $xaml.Add('            <TextBlock Text="{core:LocString STR_SERPUI_GP_FOOD_LIMIT_HEADER}" />')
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

$xaml.Add(@'

    <DataTemplate x:Key="SerpUIGodPowerDetails">
        <ContentControl Content="{Binding}" Focusable="False">
            <ContentControl.Style>
                <Style TargetType="ContentControl">
                    <Setter Property="Visibility" Value="Collapsed" />
                    <Style.Triggers>
'@)

foreach ($powerName in $stats.Keys) {
    $identityCount = 0
    foreach ($source in @(
        @{ Path = 'Title'; Owners = $titleOwners }
        @{ Path = 'GodAbilityIcon.UriSource'; Owners = $iconOwners }
    )) {
        $keys = $source.Owners.Keys | Where-Object {
            $source.Owners[$_].Count -eq 1 -and $source.Owners[$_].Contains($powerName)
        } | Sort-Object -CaseSensitive
        foreach ($key in $keys) {
            $identityCount++
            $matchValues = if ($source.Path -eq 'Title') { @($key) } else { @($key, $key.TrimStart('/')) }
            foreach ($matchValue in $matchValues) {
                $literal = ConvertTo-XamlAttribute $matchValue
                $xaml.Add(@"
                        <DataTrigger Binding="{Binding $($source.Path)}" Value="$literal">
                            <Setter Property="ContentTemplate" Value="{StaticResource SerpUIGodPower$powerName}" />
                            <Setter Property="Visibility" Value="Visible" />
                        </DataTrigger>
"@)
            }
        }
    }
    if ($identityCount -eq 0) {
        throw "No unique title or icon found for '$powerName'."
    }
}

if ($Live) {
    foreach ($powerName in $liveRows.Keys) {
        $xaml.Add(@"
                        <DataTrigger Binding="{Binding Title}" Value="$powerName [Live]">
                            <Setter Property="ContentTemplate" Value="{StaticResource SerpUIGodPower${powerName}Live}" />
                            <Setter Property="Visibility" Value="Visible" />
                        </DataTrigger>
"@)
    }
}

$xaml.Add(@'
                    </Style.Triggers>
                </Style>
            </ContentControl.Style>
        </ContentControl>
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

Write-Output "Generated $($stats.Count) Greek power tooltips and labels for $($languages.Count) languages from build $Build."

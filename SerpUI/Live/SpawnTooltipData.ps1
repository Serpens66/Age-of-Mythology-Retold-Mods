# Read authored spawn records once, then format the same descriptions for each language.
$serpUISpawnLabels = @{
    Transforms = 'Transforms into: {0}', 'Wandelt um in: {0}'
    Resurrects = 'Resurrects: {0}', 'Erweckt wieder: {0}'
    Maximum = 'up to {0}', 'bis zu {0}'
    PerAge = '{0}, depending on age', '{0}, je nach Zeitalter'
    IfNoWildlife = 'if no wild animals are in range', 'wenn keine Wildtiere in Reichweite sind'
    FromGate = 'from the gate', 'aus dem Tor'
    OnLand = 'on land', 'an Land'
    OnWater = 'on water', 'im Wasser'
    UnlimitedSupply = 'Unlimited supply', 'Unbegrenzter Vorrat'
    GatherRate = 'Gather rate', 'Sammelrate'
    Attack = 'Attack', 'Angriff'
    MeleeAttack = 'Melee attack', 'Nahkampfangriff'
    RangedAttack = 'Ranged attack', 'Fernkampfangriff'
    StatMinRange = 'Minimum range', 'Mindestreichweite'
    StatMeleeAttack = 'Melee attack', 'Nahkampfangriff'
    StatRangedAttack = 'Ranged attack', 'Fernkampfangriff'
    StatAntiAirAttack = 'Anti-air attack', 'Flugabwehr'
    Hatches = 'when an egg hatches', 'wenn ein Ei schlüpft'
    OnDeath = 'when {0} is destroyed', 'wenn {0} zerstört wird'
    FromNest = 'periodically from {0}', 'regelmäßig aus {0}'
    FromNestAndDeath = 'periodically from {0}, plus {1} when destroyed', 'regelmäßig aus {0}, bei Zerstörung zusätzlich {1}'
    Fallen = 'fallen units', 'gefallene Einheiten'
    StatHP = 'Hit points', 'Lebenspunkte'
    StatSpeed = 'Speed', 'Tempo'
    StatLOS = 'Line of sight', 'Sichtweite'
    StatStartLOS = 'Starting sight', 'Startsicht'
    StatMaxLOS = 'Maximum sight', 'Maximale Sichtweite'
    StatLifespan = 'Lifespan', 'Lebensdauer'
    StatRange = 'Attack range', 'Angriffsreichweite'
    AgainstTarget = 'Against {0}', 'Gegen {0}'
    StatDivine = 'Divine damage per hit', 'Göttlicher Schaden je Treffer'
    StatRecharge = 'Recharge time', 'Aufladezeit'
    StatFood = 'Food', 'Nahrung'
    StatWood = 'Wood', 'Holz'
    StatGold = 'Gold', 'Gold'
    StatFavor = 'Favor', 'Gunst'
    SightSource = 'Sight source', 'Sichtquelle'
    SpySight = 'Spy vision', 'Spionagesicht'
    Fenrir = 'Fenrir', 'Fenrir'
    Kusanagi = 'Kusanagi', 'Kusanagi'
    Tornado = 'Tornado', 'Tornado'
    Typhoon = 'Typhoon', 'Taifun'
    TyphoonDragon = 'Watatsumi', 'Watatsumi'
    LocustSwarm = 'Locust swarm', 'Heuschreckenschwarm'
    EarthMonster = 'Earth Monster', 'Erdmonster'
    ImplodeSphere = 'Implosion sphere', 'Implosionssphäre'
}

# Add icons without changing the existing text layout of these stats.
$serpUISpawnExtraIcons = @{
    StatLOS = 'sight'
    StatStartLOS = 'sight'
    StatMaxLOS = 'sight'
    StatLifespan = 'lifespan'
    StatRange = 'range'
    StatMinRange = 'range'
    GatherRate = 'gather'
    StatFood = 'food'
    StatWood = 'wood'
    StatGold = 'gold'
    StatFavor = 'favor'
}

# Gameplay objects without a usable stock display name.
$serpUISpawnNameLabels = @{
    VisionRevealer = 'SightSource'
    SpyEye = 'SpySight'
    Fenrir = 'Fenrir'
    KusanagiSword = 'Kusanagi'
    Tornado = 'Tornado'
    GauntletChaosTornado = 'Tornado'
    Typhoon = 'Typhoon'
    TyphoonDragon = 'TyphoonDragon'
    LocustSwarm = 'LocustSwarm'
    EarthMonster = 'EarthMonster'
    ImplodeSphere = 'ImplodeSphere'
}

function Get-SerpUISpawnNumber([Xml.XmlNode]$Node, [string]$Path) {
    $valueNode = $Node.SelectSingleNode($Path)
    if (!$valueNode) { return }
    $value = if ($valueNode -is [Xml.XmlAttribute]) { $valueNode.Value } else { $valueNode.InnerText }
    $number = [decimal]::Parse($value, [Globalization.NumberStyles]::Float, [Globalization.CultureInfo]::InvariantCulture)
    if ($number -gt 0) { return $number }
}

function New-SerpUISpawnEntry([string]$Unit, [string]$Age = '', [decimal]$Quantity = 0, [string]$Condition = '',
    [string]$Source = '', [string]$Amount = '', [switch]$Transform, [switch]$Maximum, [decimal]$AttackRange = 0) {
    [pscustomobject]@{
        Unit = $Unit
        Age = $Age
        Quantity = $Quantity
        Condition = $Condition
        Source = $Source
        Amount = $Amount
        Transform = $Transform.IsPresent
        Maximum = $Maximum.IsPresent
        AttackRange = $AttackRange
    }
}

function Get-SerpUISpawnEntries([Xml.XmlElement]$Power, [hashtable]$Units) {
    $entryGroups = [ordered]@{}
    foreach ($node in $Power.SelectNodes('createunit | createagespecificunit')) {
        $unitName = $node.InnerText.Trim()
        $age = $node.GetAttribute('age')
        $water = $node.GetAttribute('waterprotoid')
        $number = Get-SerpUISpawnNumber $node '@quantity'
        $variants = [ordered]@{}
        if ($water -and $water -ne $unitName) {
            $variants[$unitName] = 'OnLand'
            $variants[$water] = 'OnWater'
        } else {
            $variants[$unitName] = ''
        }
        foreach ($variant in $variants.Keys) {
            $condition = $variants[$variant]
            $key = "$variant/$age/$condition"
            if (!$entryGroups.Contains($key)) {
                $entryGroups[$key] = New-SerpUISpawnEntry $variant -Age $age -Quantity $number -Condition $condition -Maximum:([bool]$condition)
            } elseif ($entryGroups[$key].Quantity -gt 0 -and $number -gt 0) {
                $entryGroups[$key].Quantity += $number
            } else {
                $entryGroups[$key].Quantity = 0
            }
        }
    }

    # Fields tied to specific power types. Do not treat arbitrary ProtoUnit
    # references, damage proxies, particles, selection previews or swaps as spawns.
    $specialFields = @('treeproto', 'wolfproto', 'lureproto', 'tartariangateproto', 'wallproto', 'farmproto',
        'spidereggproto', 'spiderproto', 'spyprotounit', 'swarmprotounit', 'earthmonsterprotounit',
        'tornadoprotounit', 'dragonprotounit', 'typhoonprotounit', 'sphereproto', 'stampede', 'inportal', 'outportal', 'spawnproto')
    $references = foreach ($field in $specialFields) { $Power.SelectNodes($field) }
    :Reference foreach ($node in $references) {
        $unitName = $node.InnerText.Trim()
        $entry = New-SerpUISpawnEntry $unitName
        switch ($node.LocalName) {
            'spawnproto' {
                switch ($Power.GetAttribute('type')) {
                    'GreatHunt' { $entry.Condition = 'IfNoWildlife' }
                    'TartarianGate' {
                        $entry.Condition = 'FromGate'
                        $entry.Quantity = Get-SerpUISpawnNumber $Power 'maxnumspawns'
                        $entry.Maximum = $true
                    }
                    'Lure' {
                        $counts = @($Power.SelectNodes('ageinfo/@numspawns') | ForEach-Object { [int]$_.Value } | Sort-Object -Unique)
                        if ($counts.Count -eq 1) {
                            $entry.Quantity = $counts[0]
                        } elseif ($counts.Count -gt 1) {
                            $entry.Amount = "$($counts[0])–$($counts[-1])"
                        }
                    }
                    default { continue Reference }
                }
            }
            'treeproto' {
                if ($Power.SelectNodes('treeproto').Count -eq 1) {
                    $entry.Quantity = Get-SerpUISpawnNumber $Power 'totalnumberoftrees'
                }
            }
            'wallproto' { $entry.Quantity = Get-SerpUISpawnNumber $Power 'wallsegmentcount' }
            'farmproto' {
                $entry.Transform = $true
                $entry.Quantity = Get-SerpUISpawnNumber $Power 'numbertotransform'
            }
            'spidereggproto' { $entry.Quantity = Get-SerpUISpawnNumber $Power 'numbertocreate' }
            'spiderproto' {
                $entry.Condition = 'Hatches'
                $entry.AttackRange = Get-SerpUISpawnNumber $Power 'spiderattackrange'
            }
            'inportal' {
                $entry.Quantity = 1
                if ($Power.SelectSingleNode('outportal').InnerText -eq $unitName) {
                    $entry.Quantity = 2
                }
            }
            'outportal' {
                if ($Power.SelectSingleNode('inportal').InnerText -eq $unitName) { continue Reference }
                $entry.Quantity = 1
            }
        }
        $entryGroups["$unitName/$($node.LocalName)"] = $entry
    }

    if ($Power.GetAttribute('type') -eq 'UnderworldInvasion') {
        $entryGroups.Add('Fallen', (New-SerpUISpawnEntry '' -Condition 'Fallen'))
    }

    foreach ($entry in $entryGroups.Values) {
        $entry
        if (!$entry.Unit -or !$Units.ContainsKey($entry.Unit)) { continue }
        $unit = $Units[$entry.Unit]
        # Infestation's tactic trains automatically. Player-queued units at
        # buildings such as the Hesperides Tree do not count as cast spawns.
        $continuous = @{}
        foreach ($training in $unit.SelectNodes("protoaction[name='ScorpionSpawn']/rate[@type]")) {
            $trainedUnit = $training.GetAttribute('type')
            $continuous[$trainedUnit] = $true
            $deathSpawns = @($unit.SelectNodes("spawn[@type='dead'][.='$trainedUnit']"))
            $extra = ($deathSpawns | ForEach-Object { Get-SerpUISpawnNumber $_ '@count' } | Measure-Object -Sum).Sum
            if ($extra -gt 0) {
                New-SerpUISpawnEntry $trainedUnit -Condition FromNestAndDeath -Source $entry.Unit -Amount $extra
            } else {
                New-SerpUISpawnEntry $trainedUnit -Condition FromNest -Source $entry.Unit
            }
        }
        # The catalog filters decorations and only follows this explicit first step.
        foreach ($spawn in $unit.SelectNodes("spawn[@type='dead']")) {
            if ($continuous.ContainsKey($spawn.InnerText.Trim())) { continue }
            New-SerpUISpawnEntry $spawn.InnerText.Trim() -Quantity (Get-SerpUISpawnNumber $spawn '@count') -Condition OnDeath -Source $entry.Unit
        }
    }
}

function Get-SerpUISpawnStats([Xml.XmlElement]$Unit, $Entry) {
    $fields = @(
        @{ Path = 'maxhitpoints'; Label = 'StatHP'; Unit = ''; Icon = 'hp'; LiveStat = 'MaxHP' }
        @{ Path = 'los'; Label = 'StatLOS'; Unit = ' m'; Icon = ''; LiveStat = 'LOS' }
        @{ Path = 'lifespan'; Label = 'StatLifespan'; Unit = ' s'; Icon = ''; LiveStat = 'InitialLifespan' }
        @{ Path = 'maxvelocity'; Label = 'StatSpeed'; Unit = ''; Icon = 'speed'; LiveStat = 'MaxVelocity' }
    )
    if ($Entry.Unit -eq 'VisionRevealer') {
        $fields = @(
            @{ Path = 'los'; Label = 'StatStartLOS'; Unit = ' m'; Icon = ''; LiveStat = 'LOS' }
            @{ Path = "protoaction[name='AutoLOS' and modifytype='LOS']/modifyratecap"; Label = 'StatMaxLOS'; Unit = ' m'; Icon = '' }
        )
    }
    if ($Entry.Unit -in 'TyphoonDragon', 'Typhoon') {
        $fields = @(@{ Path = "protoaction[name='HandAttack']/damage[@type='Divine']"; Label = 'StatDivine'; Unit = ''; Icon = 'divine' }) + $fields
    }
    if ($Entry.Unit -eq 'KappaSwampland') {
        $fields = @(
            @{ Path = "protoaction[name='Throw']/maxrange"; Label = 'StatRange'; Unit = ' m'; Icon = '' }
            @{ Path = 'rechargetime'; Label = 'StatRecharge'; Unit = ' s'; Icon = 'time' }
        ) + $fields
    }
    if ($Entry.AttackRange -gt 0) {
        [pscustomobject]@{ Number = $Entry.AttackRange; Unit = ' m'; Label = 'StatRange'; Icon = 'range' }
    }
    $unlimited = $null -ne $Unit.SelectSingleNode("flag[.='UnlimitedSupply']")
    if ($unlimited) {
        [pscustomobject]@{ Label = 'UnlimitedSupply' }
    }
    $gatherRate = Get-SerpUISpawnNumber $Unit 'gatherratemultiplier'
    if ($gatherRate -gt 0 -and $gatherRate -ne 1) {
        [pscustomobject]@{ Number = $gatherRate; Label = 'GatherRate'; Multiplier = $true }
    }
    foreach ($resource in $Unit.SelectNodes('initialresource[@resourcetype]')) {
        if ($unlimited) { continue }
        $name = $resource.GetAttribute('resourcetype')
        if ($name -notin 'Food', 'Wood', 'Gold', 'Favor') { continue }
        $number = Get-SerpUISpawnNumber $resource '.'
        if ($number -gt 0) {
            [pscustomobject]@{ Number = $number; Unit = ''; Label = "Stat$name"; Icon = '' }
        }
    }
    foreach ($field in $fields) {
        $number = Get-SerpUISpawnNumber $Unit $field.Path
        if ($number -gt 0) {
            [pscustomobject]@{ Number = $number; Unit = $field.Unit; Label = $field.Label; Icon = $field.Icon; LiveStat = $field.LiveStat }
        }
    }
}

function Get-SerpUISpawnCatalog([xml]$Proto, [xml]$ArenaProto, [string]$Gameplay, $Ages, $Definitions) {
    $units = @{}
    foreach ($unit in $Proto.SelectNodes('/proto/unit')) {
        $units[$unit.GetAttribute('name')] = $unit
    }
    if ($ArenaProto) {
        foreach ($unit in $ArenaProto.SelectNodes('/proto/unit')) {
            $name = $unit.GetAttribute('name')
            if (!$units.ContainsKey($name)) { $units[$name] = $unit }
        }
    }
    $ageIds = @{}
    for ($i = 0; $i -lt $Ages.Count; $i++) {
        $ageIds[$Ages[$i].name] = @{ Id = $Ages[$i].displaynameid; Index = $i }
    }

    $catalog = @{}
    foreach ($name in $Definitions.Keys) {
        $descriptions = [Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
        $rows = foreach ($entry in Get-SerpUISpawnEntries $Definitions[$name].Node $units) {
            if (!$entry.Unit) {
                [pscustomobject]@{ Entry = $entry; NameLabel = 'Fallen'; Stats = @() }
                continue
            }
            if (!$units.ContainsKey($entry.Unit)) { continue }
            $unit = $units[$entry.Unit]
            $nameLabel = $serpUISpawnNameLabels[$entry.Unit]
            $typeNames = @($unit.SelectNodes('unittype') | ForEach-Object InnerText)
            $nameId = [string]$unit.displaynameid
            # Protos in the VFX namespace and embellishments are usually
            # visual aids. Gameplay exceptions are listed explicitly above.
            if (!$nameLabel -and (!$nameId -or $nameId -like 'STR_VFX_*' -or
                'EmbellishmentClass' -in $typeNames -or $entry.Unit -like 'PathBlock*' -or $entry.Unit -like 'VFX*')) {
                continue
            }
            $stats = @(Get-SerpUISpawnStats $unit $entry)
            if (!$unit.SelectSingleNode("flag[.='NotSelectable']")) {
                $stats += @(Get-SerpUISpawnCombatStats $unit $Gameplay)
            }
            if (!$stats.Count -and $entry.Quantity -le 0 -and !$entry.Amount) { continue }
            $sourceId = if ($entry.Source) { [string]$units[$entry.Source].displaynameid }
            $ageId = if ($entry.Age) { $ageIds[$entry.Age] }
            [pscustomobject]@{
                Entry = $entry
                NameId = $nameId
                NameLabel = $nameLabel
                SourceId = $sourceId
                AgeId = if ($ageId) { $ageId.Id }
                AgeIndex = if ($ageId) { $ageId.Index } else { -1 }
                IconPath = ([string]$unit.icon).Replace('\', '/').TrimStart('/')
                DescriptionProto = if ($unit.rollovertextid -and $descriptions.Add("$($unit.rollovertextid)/$($entry.Age)")) { $entry.Unit }
                Stats = $stats
            }
        }
        $catalog[$name] = @($rows)
    }
    return $catalog
}

function Format-SerpUISpawnRows($Rows, [int]$LabelColumn, [scriptblock]$ResolveString) {
    $label = @{}
    foreach ($key in $serpUISpawnLabels.Keys) { $label[$key] = $serpUISpawnLabels[$key][$LabelColumn] }
    $numberCulture = if ($LabelColumn -eq 1) { [Globalization.CultureInfo]::GetCultureInfo('de-DE') } else {
        [Globalization.CultureInfo]::InvariantCulture
    }
    foreach ($row in $Rows) {
        $entry = $row.Entry
        $name = if ($row.NameLabel) { $label[$row.NameLabel] } else { & $ResolveString $row.NameId }
        if ($row.AgeId) { $name = "$name ($(& $ResolveString $row.AgeId))" }
        if ($entry.Quantity -gt 1 -or ($entry.Quantity -gt 0 -and $entry.Maximum)) {
            $amount = $entry.Quantity.ToString('0.############################', $numberCulture)
            $name = "$amount × $name"
            if ($entry.Maximum) { $name = $label.Maximum -f $name }
        } elseif ($entry.Amount -and !$entry.Condition) {
            $name = $label.PerAge -f "$($entry.Amount) × $name"
        }
        if ($entry.Condition -and $entry.Condition -ne 'Fallen') {
            $condition = $label[$entry.Condition]
            if ($row.SourceId) { $condition = $condition -f (& $ResolveString $row.SourceId), $entry.Amount }
            $name = "$name ($condition)"
        }
        $heading = if ($entry.Transform) { $label.Transforms -f $name } elseif ($entry.Condition -eq 'Fallen') {
            $label.Resurrects -f $name
        } else { $name }

        $groups = [ordered]@{ Attributes = [Collections.Generic.List[object]]::new() }
        foreach ($stat in $row.Stats) {
            $groupName = if ($stat.Action -and $stat.LiveKind -ne 'Armor') { $stat.Action } else { 'Attributes' }
            if (!$groups.Contains($groupName)) { $groups[$groupName] = [Collections.Generic.List[object]]::new() }
            $groups[$groupName].Add($stat)
        }
        $segments = @(
            foreach ($groupName in $groups.Keys) {
                $attributes = $groupName -eq 'Attributes'
                $group = $groups[$groupName]
                if (!$attributes) {
                    $groupTitle = if ($group[0].ActionLabel -and $label[$group[0].ActionLabel]) { $label[$group[0].ActionLabel] }
                                  elseif ($group[0].ActionNameId) { & $ResolveString $group[0].ActionNameId }
                                  elseif ($groupName -eq 'HandAttack') { $label.MeleeAttack }
                                  elseif ($groupName -eq 'RangedAttack') { $label.RangedAttack }
                                  else { $label.Attack }
                    [pscustomobject]@{ Text = $groupTitle + ':'; AltText = $groupTitle + ':'; NewLineBefore = $true }
                }
                $first = $true
                foreach ($stat in $group) {
                    $statLabel = if ($stat.Label -like 'STR_*') { & $ResolveString $stat.Label } else { $label[$stat.Label] }
                    $markBase = $null -ne $stat.Number
                    $value = ''
                    $fullText = $statLabel
                    $icon = if ($stat.IconPath) { $stat.IconPath } else { $stat.Icon }
                    if ($markBase) {
                        $number = $stat.Number.ToString('0.############################', $numberCulture)
                        $unit = $stat.Unit
                        if ($stat.Target -or $stat.Multiplier) {
                            $unit = ''
                            $number = '×' + $number
                        }
                        $value = $number + $unit
                        if ($stat.Target) {
                            $target = if ($stat.TargetId) { & $ResolveString $stat.TargetId } else { $stat.Target }
                            $statLabel = $label.AgainstTarget -f $target
                        }
                        $fullText = "$($statLabel): $value"
                    }
                    $keepLabel = !$icon -or $stat.Target -or $stat.Icon -in 'rof', 'area', 'projectile'
                    if (!$icon) {
                        $icon = if ($stat.Target) { 'multiplier' } else { $serpUISpawnExtraIcons[$stat.Label] }
                    }
                    $hoverLabel = $statLabel
                    if ($stat.Target) {
                        $hoverLabel = Get-SerpUIDamageMultiplierLabel $LabelColumn
                    } elseif ($stat.Label -in 'StatHP', 'StatSpeed', 'StatRange', 'StatLOS', 'GatherRate', 'StatFood', 'StatWood', 'StatGold', 'StatFavor') {
                        $stockLabel = & $ResolveString (Get-SerpUIStatIconLabelId $icon)
                        $hoverLabel = $stockLabel.Trim().TrimEnd([char[]]':：').TrimEnd()
                    }
                    [pscustomobject]@{
                        Text = if ($keepLabel) { $fullText } else { $value }
                        AltText = $fullText
                        Icon = $icon
                        HoverLabel = $hoverLabel
                        LiveStat = $stat.LiveStat
                        LiveKind = $stat.LiveKind
                        Action = $stat.Action
                        ActionStat = $stat.ActionStat
                        DamageType = $stat.DamageType
                        BaseNumber = $stat.Number
                        ValueText = $value
                        Unit = $stat.Unit
                        HasBaseNumber = $markBase
                        Separator = if ((!$attributes -and $first) -or ($icon -and !$keepLabel)) { '  ' }
                    }
                    $first = $false
                }
            }
        )
        [pscustomobject]@{
            Summary = $heading
            Segments = $segments
            ProtoName = $entry.Unit
            AgeIndex = if ($null -ne $row.AgeIndex) { $row.AgeIndex } else { -1 }
            IconPath = $row.IconPath
            DescriptionProto = $row.DescriptionProto
        }
    }
}

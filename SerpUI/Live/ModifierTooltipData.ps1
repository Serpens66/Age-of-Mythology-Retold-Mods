# Labels and arithmetic for the unit modifiers used by shipped Godpowers.
$serpUIUnitModifiers = @{
    'Speed/Multiply'                = @{ Labels = 'Speed', 'Tempo'; Icon = 'speed'; StockHover = $true; Style = 'multiplier' }
    'BuildRate/Multiply'            = @{ Labels = 'Build rate', 'Baurate'; Icon = 'build'; Style = 'multiplier' }
    'VisualScale/Add'               = @{ Labels = 'Model scale', 'Modellskalierung'; Icon = 'modelScale'; Style = 'addition' }
    'FavorDeathReward/Set'           = @{ Labels = 'Favor on death', 'Gunst beim Tod'; Icon = 'favor' }
    'GatherRate/Multiply'           = @{ Labels = 'Gather rate', 'Sammelrate'; Icon = 'gather'; StockHover = $true; Style = 'multiplier' }
    'Damage/Multiply'               = @{ Labels = 'Damage', 'Schaden'; Icon = 'damage'; StockHover = $true; Style = 'multiplier' }
    'MaxHP/Multiply'                = @{ Labels = 'Max HP', 'Max. LP'; Icon = 'hp'; Style = 'multiplier' }
    'RangeAbsolute/Add'             = @{ Labels = 'Attack range', 'Angriffsreichweite'; Icon = 'rangeBonus'; StockHover = $true; Style = 'addition'; Unit = ' m' }
    'MaxShieldPoints/Add'           = @{ Labels = 'Shield points', 'Schildpunkte'; Icon = 'shield'; StockHover = $true; Style = 'addition' }
    'ShieldRegenRate/Add'            = @{ Labels = 'Shield regeneration', 'Schildregeneration'; Icon = 'shield'; Style = 'addition' }
    'HealRate/Add'                  = @{ Labels = 'Healing rate', 'Heilrate'; Icon = 'healing'; Style = 'addition' }
    'MilitaryTrainingRate/Multiply' = @{ Labels = 'Military training rate', 'Militärische Ausbildungsrate'; Icon = 'train'; Style = 'multiplier' }
}

function Get-SerpUIEffectRows([xml]$UnitTypes, $Ages, $Definitions, [hashtable]$Units) {
    $targetTypes = @{}
    foreach ($entry in $UnitTypes.DocumentElement.SelectNodes('unittypeentry[displaynameid]')) {
        $targetTypes[$entry.unittype] = $entry
    }
    # Keep target icons tied to their vanilla class, even for these narrower aliases.
    $iconAliases = @{
        LogicalTypeMythUnitNotTitan = 'MythUnit'
        Farm = 'Building'
        AbstractFarm = 'Building'
        AbstractTownCenter = 'Building'
        AbstractSocketedTownCenter = 'Building'
        AbstractFortress = 'Building'
        House = 'Building'
    }
    $nameAliases = @{
        Farm = 'AbstractFarm'
        AbstractSocketedTownCenter = 'AbstractTownCenter'
    }
    $qualifiedTargets = @{
        LogicalTypeMythUnitNotTitan = 'Against {0} (excluding Titans)', 'Gegen {0} (außer Titanen)'
        LogicalTypeBuildingNotWonderOrTitan = 'Against {0} (excluding Wonders and Titans)', 'Gegen {0} (außer Weltwundern und Titanen)'
    }
    $catalog = @{}
    foreach ($powerName in $Definitions.Keys) {
        $power = $Definitions[$powerName].Node
        $fixed = [Collections.Generic.List[object]]::new()
        $byAge = @{}
        foreach ($modifier in $power.SelectNodes('unitmodify[@apply and @amount]')) {
            $kind = $serpUIUnitModifiers[$modifier.InnerText.Trim() + '/' + $modifier.GetAttribute('apply')]
            if (!$kind) { continue }
            $exclusions = foreach ($target in ($modifier.GetAttribute('excludetypes') -split '\|')) {
                if ($target) {
                    if ($targetTypes[$target]) { $targetTypes[$target].displaynameid }
                    elseif ($Units[$target].displaynameid) { $Units[$target].displaynameid }
                    else { $target }
                }
            }
            $item = [pscustomobject]@{
                Labels = $kind.Labels
                Number = Get-Number $modifier '@amount'
                Icon = $kind.Icon
                StockHover = $kind.StockHover
                Style = $kind.Style
                Unit = $kind.Unit
                Exclusions = @($exclusions)
            }
            $age = $modifier.GetAttribute('age')
            if ($age) {
                if (!$byAge.ContainsKey($age)) { $byAge[$age] = [Collections.Generic.List[object]]::new() }
                $byAge[$age].Add($item)
            } else {
                $fixed.Add($item)
            }
        }

        $rows = [Collections.Generic.List[object]]::new()
        if ($fixed.Count) { $rows.Add([pscustomobject]@{ Items = $fixed; GroupSize = 4 }) }
        foreach ($age in $Ages) {
            if ($byAge.ContainsKey($age.name)) {
                $rows.Add([pscustomobject]@{ HeadingId = $age.displaynameid; Items = $byAge[$age.name] })
            }
        }

        $actionRef = $power.SelectNodes('strikeproto | attackproto')
        if ($actionRef.Count -eq 1) {
            $unit = $Units[$actionRef[0].InnerText.Trim()]
            if ($unit) {
                $action = $unit.SelectNodes("protoaction[name='HandAttack']")
                if ($action.Count -eq 1) {
                    $bonuses = @(foreach ($bonus in $action[0].SelectNodes('damagebonus[@type]')) {
                        $target = $bonus.GetAttribute('type')
                        $nameType = if ($nameAliases.ContainsKey($target)) { $nameAliases[$target] } else { $target }
                        $type = $targetTypes[$nameType]
                        $unitNameId = if ($Units[$target]) { $Units[$target].displaynameid }
                        if (!$type -and !$unitNameId) { continue }
                        $icon = if ($type) { $type.icon }
                        if (!$icon -and $iconAliases.ContainsKey($target)) {
                            $icon = $targetTypes[$iconAliases[$target]].icon
                        }
                        [pscustomobject]@{
                            Labels = if ($qualifiedTargets.ContainsKey($target)) { $qualifiedTargets[$target] }
                                     else { 'Against {0}', 'Gegen {0}' }
                            TargetId = if ($type) { $type.displaynameid } else { $unitNameId }
                            Number = Get-Number $bonus '.'
                            Icon = $icon
                            Style = 'multiplier'
                        }
                    })
                    if ($bonuses.Count) { $rows.Add([pscustomobject]@{ Items = $bonuses }) }
                }
            }
        }
        $catalog[$powerName] = $rows
    }
    return $catalog
}

function Format-SerpUIEffectRows($Rows, [int]$LabelColumn, $NumberCulture, [scriptblock]$ResolveString) {
    foreach ($row in $Rows) {
        $groupSize = if ($row.GroupSize) { $row.GroupSize } else { 3 }
        for ($offset = 0; $offset -lt $row.Items.Count; $offset += $groupSize) {
            $end = [Math]::Min($offset + $groupSize, $row.Items.Count)
            $segments = @(
                if ($offset -eq 0 -and $row.HeadingId) {
                    $heading = & $ResolveString $row.HeadingId
                    [pscustomobject]@{
                        Text = $heading + ':'
                        AltText = $heading + ':'
                        Icon = Get-SerpUIAgeIcon $row.HeadingId
                        HoverLabel = $heading
                        IsHeading = $true
                    }
                }
                for ($i = $offset; $i -lt $end; $i++) {
                    $item = $row.Items[$i]
                    $label = $item.Labels[$LabelColumn]
                    if ($item.TargetId) { $label = $label -f (& $ResolveString $item.TargetId) }
                    $number = $item.Number.ToString('0.############################', $NumberCulture)
                    if ($item.Style -eq 'addition' -and $item.Number -gt 0) { $number = '+' + $number }
                    if ($item.Style -eq 'multiplier') { $number = '×' + $number }
                    $valueText = "$number$($item.Unit)"
                    if ($item.Exclusions) {
                        $except = ('except', 'außer')[$LabelColumn]
                        $names = foreach ($id in $item.Exclusions) {
                            if ($id -like 'STR_*') { & $ResolveString $id } else { $id }
                        }
                        $valueText += " ($except $($names -join ', '))"
                    }
                    $text = "$($label): $valueText"
                    $icon = if ($item.Icon) { $item.Icon } elseif ($item.TargetId) { 'multiplier' }
                    $hoverLabel = $label
                    if ($item.TargetId) {
                        $hoverLabel = Get-SerpUIDamageMultiplierLabel $LabelColumn
                    } elseif ($item.StockHover) {
                        $hoverLabel = & $ResolveString (Get-SerpUIStatIconLabelId $icon)
                    }
                    [pscustomobject]@{
                        Text = $text
                        AltText = $text
                        Icon = $icon
                        HoverLabel = $hoverLabel
                        HasBaseNumber = $true
                    }
                }
            )
            [pscustomobject]@{ Text = $segments.Text -join ' · '; Segments = $segments; Plural = ($end - $offset -gt 1) }
        }
    }
}

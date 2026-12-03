# Selected-panel combat data for actual units and structures. The stock
# tactics select an action, then ProtoAction fields override its defaults.
$script:serpUISpawnTacticsCache = @{}
$script:serpUISpawnTargetCache = @{}

function Read-SerpUISpawnCombatXml([string]$Path) {
    $document = [xml]::new()
    $document.Load($Path)
    return ,$document
}

function Get-SerpUISpawnAttackActions([Xml.XmlElement]$Unit, [string]$Gameplay) {
    $tacticName = [string]$Unit.tactics
    $tactics = $null
    if ($tacticName) {
        $path = Join-Path $Gameplay ('tactics/' + $tacticName.Replace('\', '/'))
        if (!$script:serpUISpawnTacticsCache.ContainsKey($path)) {
            $script:serpUISpawnTacticsCache[$path] = if (Test-Path -LiteralPath $path) {
                Read-SerpUISpawnCombatXml $path
            }
        }
        $tactics = $script:serpUISpawnTacticsCache[$path]
    }
    $default = if ($tactics) { $tactics.SelectSingleNode("/tactics/tactic[normalize-space(text()[1])='Default']") }
    $names = if ($default) {
        $default.SelectNodes('action') | ForEach-Object InnerText
    } else {
        $Unit.SelectNodes("protoaction[name='RangedAttack' or name='HandAttack']/name") | ForEach-Object InnerText
    }

    $found = foreach ($name in $names) {
        $protoAction = $Unit.SelectSingleNode("protoaction[name='$name']")
        $tacticAction = if ($tactics) { $tactics.SelectSingleNode("/tactics/action[name='$name']") }
        if ($tacticAction) {
            # Skip charge, birth, harvest and other situational actions. They
            # are separate from the unit's regular attack stats in the HUD.
            if ($tacticAction.type -ne 'Attack' -or
                $tacticAction.attackaction -ne '1' -or
                ($tacticAction.chargeaction -and $tacticAction.chargeaction -ne '0')) { continue }
        } elseif ($name -notin 'RangedAttack', 'HandAttack') { continue }
        if (!$protoAction -and !$tacticAction) { continue }

        $signature = foreach ($field in 'damage', 'damagebonus', 'rof', 'minrange', 'maxrange', 'damagearea',
            'displayednumberprojectiles', 'numberprojectiles') {
            (Get-SerpUISpawnAttackField $protoAction $tacticAction $field) | ForEach-Object OuterXml
        }
        [pscustomobject]@{
            Name = $name
            NameId = if ($tacticAction) { $tacticAction.SelectSingleNode('name/@stringid').Value }
            Title = switch ($name) {
                'HandAttack' { 'StatMeleeAttack' }
                'RangedAttack' { 'StatRangedAttack' }
                'FlyingUnitAttack' { 'StatAntiAirAttack' }
            }
            Proto = $protoAction
            Tactic = $tacticAction
            Signature = $signature -join ''
        }
    }

    # Specialized flying-target alternatives often have the same attack
    # numbers. Keep the general action so the same figures appear only once.
    $seen = @{}
    foreach ($action in ($found | Sort-Object -Stable { [int]($_.Name -eq 'FlyingUnitAttack') })) {
        if (!$seen.ContainsKey($action.Signature)) {
            $seen[$action.Signature] = $true
            $action
        }
    }
}

function Get-SerpUISpawnAttackField([Xml.XmlElement]$Proto, [Xml.XmlElement]$Tactic, [string]$Path) {
    if ($Proto) {
        $matches = $Proto.SelectNodes($Path)
        if ($matches.Count) { $matches; return }
    }
    if ($Tactic) { $Tactic.SelectNodes($Path) }
}

function Get-SerpUISpawnAttackNumber($Attack, [string]$Path) {
    $node = Get-SerpUISpawnAttackField $Attack.Proto $Attack.Tactic $Path | Select-Object -First 1
    if ($node) {
        return [decimal]::Parse($node.InnerText, [Globalization.NumberStyles]::Float, [Globalization.CultureInfo]::InvariantCulture)
    }
}

function Get-SerpUISpawnTargetData([string]$Gameplay) {
    if (!$script:serpUISpawnTargetCache.ContainsKey($Gameplay)) {
        $targets = @{}
        $path = Join-Path $Gameplay 'unit_type_data.xml'
        if (Test-Path -LiteralPath $path) {
            foreach ($target in (Read-SerpUISpawnCombatXml $path).SelectNodes('/unittypedata/unittypeentry')) {
                $targets[[string]$target.unittype] = [pscustomobject]@{
                    NameId = [string]$target.displaynameid
                    IconPath = [string]$target.icon
                }
            }
        }

        # Some bonuses target concrete unit prototypes (e.g. the Ox Cart).
        # Unit-type data wins where the same name is also an abstract type.
        $path = Join-Path $Gameplay 'proto.xml'
        if (Test-Path -LiteralPath $path) {
            foreach ($target in (Read-SerpUISpawnCombatXml $path).SelectNodes('/proto/unit[displaynameid]')) {
                $name = $target.GetAttribute('name')
                if (!$targets.ContainsKey($name)) {
                    $targets[$name] = [pscustomobject]@{ NameId = [string]$target.displaynameid; IconPath = '' }
                }
            }
        }
        $script:serpUISpawnTargetCache[$Gameplay] = $targets
    }
    return $script:serpUISpawnTargetCache[$Gameplay]
}

function Get-SerpUISpawnCombatStats([Xml.XmlElement]$Unit, [string]$Gameplay) {
    if ($Unit.SelectSingleNode("flag[.='NotSelectable' or .='NotAlive'] | unittype[.='EmbellishmentClass']")) { return }

    # The stock proto stores armor as a fraction of damage prevented. Preserve
    # explicit zero and negative values. Unspecified armor is omitted.
    foreach ($kind in 'Hack', 'Pierce', 'Crush') {
        $armor = $Unit.SelectSingleNode("armor[@type='$kind']/@value")
        if (!$armor) { continue }
        $number = [decimal]::Parse($armor.Value, [Globalization.NumberStyles]::Float, [Globalization.CultureInfo]::InvariantCulture)
        $key = $kind.ToLowerInvariant()
        [pscustomobject]@{
            Number = $number * 100
            Unit = '%'
            Label = "STR_INGAME_HELP_$($kind.ToUpperInvariant())_ARMOR"
            Icon = "${key}_armor"
            LiveKind = 'Armor'
            DamageType = $kind
        }
    }

    $attacks = @(Get-SerpUISpawnAttackActions $Unit $Gameplay)
    if (!$attacks.Count) { return }
    $targets = Get-SerpUISpawnTargetData $Gameplay
    foreach ($attack in $attacks) {
        $attackNameId = if ($attacks.Count -gt 1) { $attack.NameId }
        $attackLabel = if ($attacks.Count -gt 1) { $attack.Title }
        foreach ($kind in 'Hack', 'Pierce', 'Crush', 'Divine') {
            $number = Get-SerpUISpawnAttackNumber $attack "damage[@type='$kind']"
            if ($number -le 0) { continue }
            $key = $kind.ToLowerInvariant()
            [pscustomobject]@{
                Number = $number
                Unit = ''
                Label = "STR_INGAME_HELP_$($kind.ToUpperInvariant())_DAMAGE"
                Icon = "${key}_dmg"
                LiveKind = 'Damage'
                DamageType = $kind
                Action = $attack.Name
                ActionNameId = $attackNameId
                ActionLabel = $attackLabel
            }
        }

        # A ProtoAction may only override one target's base tactic bonus.
        $bonuses = [ordered]@{}
        foreach ($node in @($attack.Tactic, $attack.Proto)) {
            if (!$node) { continue }
            foreach ($bonus in $node.SelectNodes('damagebonus[@type]')) {
                $bonuses[$bonus.GetAttribute('type')] = $bonus.InnerText
            }
        }
        foreach ($targetType in $bonuses.Keys) {
            $number = [decimal]::Parse($bonuses[$targetType], [Globalization.NumberStyles]::Float, [Globalization.CultureInfo]::InvariantCulture)
            if ($number -eq 1) { continue }
            $target = $targets[$targetType]
            [pscustomobject]@{
                Number = $number
                Unit = '×'
                Label = 'STR_INGAME_HELP_DAMAGE_BONUS'
                Icon = ''
                IconPath = if ($target) { $target.IconPath }
                Target = $targetType -creplace '(?<=[a-z])(?=[A-Z])', ' '
                TargetId = if ($target) { $target.NameId }
                Action = $attack.Name
                ActionNameId = $attackNameId
                ActionLabel = $attackLabel
            }
        }

        $fields = @(
            @{ Path = 'rof'; Label = 'STR_INGAME_HELP_FIRE_RATE'; Unit = ' s'; Icon = 'rof'; LiveKind = 'ActionFloat'; ActionStat = 'ROF' }
            @{ Path = 'minrange[not(@type)]'; Label = 'StatMinRange'; Unit = ' m'; Icon = ''; LiveKind = 'ActionFloat'; ActionStat = 'MinimumRange' }
            @{ Path = 'maxrange[not(@type)]'; Label = 'STR_INGAME_HELP_MAX_RANGE'; Unit = ' m'; Icon = 'range'; LiveKind = 'Range' }
            @{ Path = 'damagearea'; Label = 'STR_INGAME_HELP_DAMAGE_AREA'; Unit = ' m'; Icon = 'area'; LiveKind = 'ActionFloat'; ActionStat = 'DamageArea' }
            @{ Path = 'displayednumberprojectiles'; Label = 'STR_INGAME_HELP_VOLLEY'; Unit = ''; Icon = 'projectile' }
            @{ Path = 'numberprojectiles'; Label = 'STR_INGAME_HELP_VOLLEY'; Unit = ''; Icon = 'projectile'; LiveKind = 'ActionInt'; ActionStat = 'NumberProjectiles' }
        )
        $volley = Get-SerpUISpawnAttackNumber $attack 'displayednumberprojectiles'
        foreach ($field in $fields) {
            if ($field.Path -eq 'numberprojectiles' -and $null -ne $volley) { continue }
            $number = Get-SerpUISpawnAttackNumber $attack $field.Path
            if ($number -le 0) { continue }
            [pscustomobject]@{
                Number = $number
                Unit = $field.Unit
                Label = $field.Label
                Icon = $field.Icon
                LiveKind = $field.LiveKind
                ActionStat = $field.ActionStat
                Action = $attack.Name
                ActionNameId = $attackNameId
                ActionLabel = $attackLabel
            }
        }
    }
}

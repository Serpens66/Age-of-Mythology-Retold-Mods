# Paths are the PNG resource names used by AVUI. Stock assets are backed by
# the textures in UITextureCache.bar on Steam build 26901076.
$serpUIStatPresentation = @{
    hp         = @{ Image = 'stat_hp'; Label = 'STR_INGAME_HELP_HITPOINTS' }
    speed      = @{ Image = 'stat_speed'; Label = 'STR_INGAME_HELP_SPEED' }
    time       = @{ Image = 'stat_time'; Label = 'STR_DURATION' }
    lifespan   = @{ Image = 'stat_time' }
    range      = @{ Image = 'stat_range'; Label = 'STR_INGAME_HELP_MAX_RANGE' }
    rangeBonus = @{ Image = 'stat_attack_range_bonus'; Label = 'STR_INGAME_HELP_MAX_RANGE' }
    area       = @{ Image = 'stat_area'; Label = 'STR_INGAME_HELP_DAMAGE_AREA' }
    shield     = @{ Image = 'stat_shield'; Label = 'STR_INGAME_HELP_SHIELD_POINTS' }
    healing    = @{ Image = 'stat_hp_regen' }
    favor      = @{ Image = 'res_favor'; Label = 'STR_RESOURCE_FAVOR_NAME' }
    food       = @{ Image = 'res_food'; Label = 'STR_RESOURCE_FOOD_NAME' }
    wood       = @{ Image = 'res_wood'; Label = 'STR_RESOURCE_WOOD_NAME' }
    gold       = @{ Image = 'res_gold'; Label = 'STR_RESOURCE_GOLD_NAME' }
    hack       = @{ Image = 'stat_hack_dmg'; Label = 'STR_INGAME_HELP_HACK_DAMAGE' }
    pierce     = @{ Image = 'stat_pierce_dmg'; Label = 'STR_INGAME_HELP_PIERCE_DAMAGE' }
    crush      = @{ Image = 'stat_crush_dmg'; Label = 'STR_INGAME_HELP_CRUSH_DAMAGE' }
    divine     = @{ Image = 'stat_divine_dmg'; Label = 'STR_INGAME_HELP_DIVINE_DAMAGE' }
    hackArmor   = @{ Image = 'stat_hack_armor'; Label = 'STR_INGAME_HELP_HACK_ARMOR' }
    pierceArmor = @{ Image = 'stat_pierce_armor'; Label = 'STR_INGAME_HELP_PIERCE_ARMOR' }
    crushArmor  = @{ Image = 'stat_crush_armor'; Label = 'STR_INGAME_HELP_CRUSH_ARMOR' }
    rof        = @{ Image = 'stat_rof'; Label = 'STR_INGAME_HELP_FIRE_RATE' }
    projectile = @{ Image = 'stat_projectile'; Label = 'STR_INGAME_HELP_VOLLEY' }
    damage     = @{ Image = 'res_military'; Label = 'STR_MODIFYTYPE_DAMAGE' }
    train      = @{ Image = 'cmd_auto_train' }
    build      = @{ Image = 'gamepad_quick_select/Icon_HammerNavy' }
    gather     = @{ Path = 'resources/front_end/Arena_of_the_Gods/blessings/gather_boost_icon.png'; Label = 'STR_INGAME_HELP_GATHER_RATE' }
    sight      = @{ Image = 'serpui_stat_sight'; Label = 'STR_EDT_OIP_LOS_C' }
    multiplier = @{ Image = 'serpui_stat_multiplier' }
    modelScale = @{ Image = 'serpui_stat_model_scale' }
    ageArchaic   = @{ Image = 'score_age_1'; Label = 'STR_AGE_ARCHAIC' }
    ageClassical = @{ Image = 'score_age_2'; Label = 'STR_AGE_CLASSICAL' }
    ageHeroic    = @{ Image = 'score_age_3'; Label = 'STR_AGE_HEROIC' }
    ageMythic    = @{ Image = 'score_age_4'; Label = 'STR_AGE_MYTHIC' }
    ageWonder    = @{ Image = 'score_age_5'; Label = 'STR_AGE_WONDER' }
}
foreach ($kind in 'hack', 'pierce', 'crush') {
    $serpUIStatPresentation["${kind}_armor"] = $serpUIStatPresentation["${kind}Armor"]
}
foreach ($kind in 'hack', 'pierce', 'crush', 'divine') {
    $serpUIStatPresentation["${kind}_dmg"] = $serpUIStatPresentation[$kind]
}

function Get-SerpUIIconPath([string]$Icon) {
    $stat = $serpUIStatPresentation[$Icon]
    if ($stat.Image) { return 'resources/in_game/' + $stat.Image + '.png' }
    if ($stat.Path) { return $stat.Path }
    if ($Icon -match '^resources/[A-Za-z0-9_./-]+\.png$') { return $Icon }
}

function Get-SerpUIStatIconLabelId([string]$Icon) {
    $serpUIStatPresentation[$Icon].Label
}

function Get-SerpUIStatIconLabelIds {
    $serpUIStatPresentation.Values.Label | Where-Object { $_ } | Sort-Object -Unique
}

function Get-SerpUIDamageMultiplierLabel([int]$LabelColumn) {
    ('Damage multiplier', 'Schadensmultiplikator')[$LabelColumn]
}

function Get-SerpUIAgeIcon([string]$AgeId) {
    switch ($AgeId) {
        'STR_AGE_ARCHAIC'   { 'ageArchaic' }
        'STR_AGE_CLASSICAL' { 'ageClassical' }
        'STR_AGE_HEROIC'    { 'ageHeroic' }
        'STR_AGE_MYTHIC'    { 'ageMythic' }
        'STR_AGE_WONDER'    { 'ageWonder' }
    }
}

// Retold 100.19.17020.0, Steam 23996698.
const int cSerpUILivePowerCount = 137;
const string cSerpUILiveBoltStrike = "BoltStrike";
string serpUITextBaseHeader = "Base values";
string serpUITextRadiusLive = "Live radius";
string serpUITextRadiusBase = "Radius (base)";
string serpUITextObserved = "Last observed active time";
string serpUITextConfigured = "Configured duration (base)";
string serpUITextRecast = "First recast cost (base)";
string serpUITextFavor = " favor";
string serpUITextDamageLiveHack = "Live hack damage per hit";
string serpUITextDamageLivePierce = "Live pierce damage per hit";
string serpUITextDamageLiveCrush = "Live crush damage per hit";
string serpUITextDamageLiveDivine = "Live divine damage per hit";
string serpUITextDamageBaseHack = "Base hack damage per hit";
string serpUITextDamageBasePierce = "Base pierce damage per hit";
string serpUITextDamageBaseCrush = "Base crush damage per hit";
string serpUITextDamageBaseDivine = "Base divine damage per hit";
void serpUILiveLoadLabels()
{
   serpUITextBaseHeader = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_BaseHeader"));
   serpUITextRadiusLive = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_RadiusLive"));
   serpUITextRadiusBase = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_RadiusBase"));
   serpUITextObserved = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_Observed"));
   serpUITextConfigured = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_Configured"));
   serpUITextRecast = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_Recast"));
   serpUITextFavor = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_Favor"));
   serpUITextDamageLiveHack = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_DamageLiveHack"));
   serpUITextDamageLivePierce = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_DamageLivePierce"));
   serpUITextDamageLiveCrush = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_DamageLiveCrush"));
   serpUITextDamageLiveDivine = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_DamageLiveDivine"));
   serpUITextDamageBaseHack = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_DamageBaseHack"));
   serpUITextDamageBasePierce = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_DamageBasePierce"));
   serpUITextDamageBaseCrush = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_DamageBaseCrush"));
   serpUITextDamageBaseDivine = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_DamageBaseDivine"));
}
bool serpUILiveInitialized = false;
int serpUILiveNextSample = 0;
int serpUILiveNextPublish = 0;
int serpUILiveBoltStrike = -1;
int serpUILiveMaxPowerID = -1;
const int cSerpUILiveSlotCount = 4;
const int cSerpUILiveDamageCount = 4;

string[] serpUILivePowerNames = default;
int[] serpUILivePowerIDs = default;
int[] serpUILiveIndexByID = default;
string[] serpUILiveIcons = default;
int[] serpUILiveTextProto = default;
float[] serpUILiveBaseRadius = default;
float[] serpUILiveBaseDuration = default;
float[] serpUILiveBaseCost = default;
int[] serpUILiveDamageProto = default;
float[] serpUILiveBaseDamage = default;
int[] serpUILiveDamageTypes = default;
string[] serpUILiveDamageLiveLabels = default;
string[] serpUILiveDamageBaseLabels = default;

int[] serpUILiveSlotPowers = default;
int[] serpUILiveStarted = default;
int[] serpUILiveDuration = default;
string[] serpUILivePublished = default;
bool[] serpUILiveHasPublished = default;


void serpUILiveLoadCatalog0()
{
   serpUILivePowerNames[0] = "Bolt";
   serpUILiveIcons[0] = "greek/static_color/god_powers/bolt_icon.png";
   serpUILiveBaseCost[0] = 55.0;
   serpUILiveDamageProto[0] = kbProtoUnitGetID("BoltStrike");
   serpUILiveBaseDamage[3] = 10000.0;
   serpUILiveTextProto[0] = kbProtoUnitGetID("SerpUICarrier_Power_Bolt");
   serpUILivePowerNames[1] = "Sentinel";
   serpUILiveIcons[1] = "greek/static_color/god_powers/sentinel_icon.png";
   serpUILiveBaseCost[1] = 60.0;
   serpUILiveTextProto[1] = kbProtoUnitGetID("SerpUICarrier_Power_Sentinel");
   serpUILivePowerNames[2] = "Lure";
   serpUILiveIcons[2] = "greek/static_color/god_powers/lure_icon.png";
   serpUILiveBaseCost[2] = 20.0;
   serpUILiveTextProto[2] = kbProtoUnitGetID("SerpUICarrier_Power_Lure");
   serpUILivePowerNames[3] = "Restoration";
   serpUILiveIcons[3] = "greek/static_color/god_powers/restoration_icon.png";
   serpUILiveBaseRadius[3] = 25.0;
   serpUILiveBaseDuration[3] = 6.0;
   serpUILiveBaseCost[3] = 125.0;
   serpUILiveTextProto[3] = kbProtoUnitGetID("SerpUICarrier_Power_Restoration");
   serpUILivePowerNames[4] = "CeaseFire";
   serpUILiveIcons[4] = "greek/static_color/god_powers/ceasefire_icon.png";
   serpUILiveBaseDuration[4] = 30.0;
   serpUILiveBaseCost[4] = 75.0;
   serpUILiveTextProto[4] = kbProtoUnitGetID("SerpUICarrier_Power_CeaseFire");
   serpUILivePowerNames[5] = "Pestilence";
   serpUILiveIcons[5] = "greek/static_color/god_powers/pestilence_icon.png";
   serpUILiveBaseRadius[5] = 50.0;
   serpUILiveBaseDuration[5] = 60.0;
   serpUILiveBaseCost[5] = 50.0;
   serpUILiveTextProto[5] = kbProtoUnitGetID("SerpUICarrier_Power_Pestilence");
   serpUILivePowerNames[6] = "UnderworldInvasion";
   serpUILiveIcons[6] = "greek_demeter/static_color/god_powers/underworld_invasion_icon.png";
   serpUILiveBaseDuration[6] = 180.0;
   serpUILiveBaseCost[6] = 350.0;
   serpUILiveTextProto[6] = kbProtoUnitGetID("SerpUICarrier_Power_UnderworldInvasion");
   serpUILivePowerNames[7] = "Bronze";
   serpUILiveIcons[7] = "greek/static_color/god_powers/bronze_icon.png";
   serpUILiveBaseRadius[7] = 30.0;
   serpUILiveBaseDuration[7] = 40.0;
   serpUILiveBaseCost[7] = 150.0;
   serpUILiveTextProto[7] = kbProtoUnitGetID("SerpUICarrier_Power_Bronze");
   serpUILivePowerNames[8] = "Curse";
   serpUILiveIcons[8] = "greek/static_color/god_powers/curse_icon.png";
   serpUILiveBaseRadius[8] = 20.0;
   serpUILiveBaseCost[8] = 125.0;
   serpUILiveTextProto[8] = kbProtoUnitGetID("SerpUICarrier_Power_Curse");
   serpUILivePowerNames[9] = "UnderworldPassage";
   serpUILiveIcons[9] = "greek/static_color/god_powers/underworld_passage_icon.png";
   serpUILiveBaseCost[9] = 200.0;
   serpUILiveTextProto[9] = kbProtoUnitGetID("SerpUICarrier_Power_UnderworldPassage");
   serpUILivePowerNames[10] = "PlentyVault";
   serpUILiveIcons[10] = "greek/static_color/god_powers/plenty_vault_icon.png";
   serpUILiveBaseCost[10] = 300.0;
   serpUILiveTextProto[10] = kbProtoUnitGetID("SerpUICarrier_Power_PlentyVault");
   serpUILivePowerNames[11] = "LightningStorm";
   serpUILiveIcons[11] = "greek/static_color/god_powers/lightning_storm_icon.png";
   serpUILiveBaseRadius[11] = 40.0;
   serpUILiveBaseDuration[11] = 15.0;
   serpUILiveBaseCost[11] = 350.0;
   serpUILiveDamageProto[11] = kbProtoUnitGetID("LightningStrike");
   serpUILiveBaseDamage[47] = 100.0;
   serpUILiveTextProto[11] = kbProtoUnitGetID("SerpUICarrier_Power_LightningStorm");
   serpUILivePowerNames[12] = "Earthquake";
   serpUILiveIcons[12] = "greek/static_color/god_powers/earthquake_icon.png";
   serpUILiveBaseRadius[12] = 35.0;
   serpUILiveBaseDuration[12] = 12.0;
   serpUILiveBaseCost[12] = 350.0;
   serpUILiveDamageProto[12] = kbProtoUnitGetID("Earthquake");
   serpUILiveBaseDamage[50] = 55.0;
   serpUILiveTextProto[12] = kbProtoUnitGetID("SerpUICarrier_Power_Earthquake");
   serpUILivePowerNames[13] = "Wither";
   serpUILiveIcons[13] = "greek_demeter/static_color/god_powers/wither_icon.png";
   serpUILiveBaseDuration[13] = 60.0;
   serpUILiveBaseCost[13] = 100.0;
   serpUILiveTextProto[13] = kbProtoUnitGetID("SerpUICarrier_Power_Wither");
   serpUILivePowerNames[14] = "ArcadianMeadow";
   serpUILiveIcons[14] = "greek_demeter/static_color/god_powers/arcadian_meadow_icon.png";
   serpUILiveBaseRadius[14] = 25.0;
   serpUILiveBaseDuration[14] = 75.0;
   serpUILiveBaseCost[14] = 100.0;
   serpUILiveTextProto[14] = kbProtoUnitGetID("SerpUICarrier_Power_ArcadianMeadow");
   serpUILivePowerNames[15] = "CommunalHearth";
   serpUILiveIcons[15] = "greek_demeter/static_color/god_powers/communal_hearth_icon.png";
   serpUILiveBaseCost[15] = 125.0;
   serpUILiveTextProto[15] = kbProtoUnitGetID("SerpUICarrier_Power_CommunalHearth");
}
void serpUILiveLoadCatalog16()
{
   serpUILivePowerNames[16] = "Rain";
   serpUILiveIcons[16] = "egyptian/static_color/god_powers/rain_icon.png";
   serpUILiveBaseRadius[16] = 12.0;
   serpUILiveBaseDuration[16] = 50.0;
   serpUILiveBaseCost[16] = 30.0;
   serpUILiveTextProto[16] = kbProtoUnitGetID("SerpUICarrier_Power_Rain");
   serpUILivePowerNames[17] = "Prosperity";
   serpUILiveIcons[17] = "egyptian/static_color/god_powers/prosperity_icon.png";
   serpUILiveBaseRadius[17] = 12.0;
   serpUILiveBaseDuration[17] = 75.0;
   serpUILiveBaseCost[17] = 60.0;
   serpUILiveTextProto[17] = kbProtoUnitGetID("SerpUICarrier_Power_Prosperity");
   serpUILivePowerNames[18] = "Vision";
   serpUILiveIcons[18] = "egyptian/static_color/god_powers/vision_icon.png";
   serpUILiveBaseDuration[18] = 20.0;
   serpUILiveBaseCost[18] = 40.0;
   serpUILiveTextProto[18] = kbProtoUnitGetID("SerpUICarrier_Power_Vision");
   serpUILivePowerNames[19] = "Eclipse";
   serpUILiveIcons[19] = "egyptian/static_color/god_powers/eclipse_icon.png";
   serpUILiveBaseDuration[19] = 49.0;
   serpUILiveBaseCost[19] = 90.0;
   serpUILiveTextProto[19] = kbProtoUnitGetID("SerpUICarrier_Power_Eclipse");
   serpUILivePowerNames[20] = "ShiftingSands";
   serpUILiveIcons[20] = "egyptian/static_color/god_powers/shifting_sands_icon.png";
   serpUILiveBaseRadius[20] = 10.0;
   serpUILiveBaseCost[20] = 40.0;
   serpUILiveTextProto[20] = kbProtoUnitGetID("SerpUICarrier_Power_ShiftingSands");
   serpUILivePowerNames[21] = "PlagueOfSerpents";
   serpUILiveIcons[21] = "egyptian/static_color/god_powers/plague_of_serpents_icon.png";
   serpUILiveBaseDuration[21] = 18.0;
   serpUILiveBaseCost[21] = 60.0;
   serpUILiveTextProto[21] = kbProtoUnitGetID("SerpUICarrier_Power_PlagueOfSerpents");
   serpUILivePowerNames[22] = "LocustSwarm";
   serpUILiveIcons[22] = "egyptian/static_color/god_powers/locust_swarm_icon.png";
   serpUILiveBaseDuration[22] = 20.0;
   serpUILiveBaseCost[22] = 75.0;
   serpUILiveTextProto[22] = kbProtoUnitGetID("SerpUICarrier_Power_LocustSwarm");
   serpUILivePowerNames[23] = "Ancestors";
   serpUILiveIcons[23] = "egyptian/static_color/god_powers/ancestors_icon.png";
   serpUILiveBaseDuration[23] = 55.0;
   serpUILiveBaseCost[23] = 100.0;
   serpUILiveTextProto[23] = kbProtoUnitGetID("SerpUICarrier_Power_Ancestors");
   serpUILivePowerNames[24] = "Citadel";
   serpUILiveIcons[24] = "egyptian/static_color/god_powers/citadel_icon.png";
   serpUILiveBaseRadius[24] = 3.0;
   serpUILiveBaseCost[24] = 150.0;
   serpUILiveTextProto[24] = kbProtoUnitGetID("SerpUICarrier_Power_Citadel");
   serpUILivePowerNames[25] = "SonOfOsiris";
   serpUILiveIcons[25] = "egyptian/static_color/god_powers/son_of_osiris_icon.png";
   serpUILiveBaseRadius[25] = 2.0;
   serpUILiveBaseCost[25] = 350.0;
   serpUILiveTextProto[25] = kbProtoUnitGetID("SerpUICarrier_Power_SonOfOsiris");
   serpUILivePowerNames[26] = "Meteor";
   serpUILiveIcons[26] = "egyptian/static_color/god_powers/meteor_icon.png";
   serpUILiveBaseRadius[26] = 25.0;
   serpUILiveBaseDuration[26] = 15.0;
   serpUILiveBaseCost[26] = 350.0;
   serpUILiveTextProto[26] = kbProtoUnitGetID("SerpUICarrier_Power_Meteor");
   serpUILivePowerNames[27] = "Tornado";
   serpUILiveIcons[27] = "egyptian/static_color/god_powers/tornado_icon.png";
   serpUILiveBaseDuration[27] = 20.0;
   serpUILiveBaseCost[27] = 350.0;
   serpUILiveTextProto[27] = kbProtoUnitGetID("SerpUICarrier_Power_Tornado");
   serpUILivePowerNames[28] = "DwarvenMine";
   serpUILiveIcons[28] = "norse/static_color/god_powers/dwarven_mine_icon.png";
   serpUILiveBaseCost[28] = 75.0;
   serpUILiveTextProto[28] = kbProtoUnitGetID("SerpUICarrier_Power_DwarvenMine");
   serpUILivePowerNames[29] = "Spy";
   serpUILiveIcons[29] = "norse/static_color/god_powers/spy_icon.png";
   serpUILiveBaseCost[29] = 30.0;
   serpUILiveTextProto[29] = kbProtoUnitGetID("SerpUICarrier_Power_Spy");
   serpUILivePowerNames[30] = "GreatHunt";
   serpUILiveIcons[30] = "norse/static_color/god_powers/great_hunt_icon.png";
   serpUILiveBaseRadius[30] = 10.0;
   serpUILiveBaseCost[30] = 25.0;
   serpUILiveTextProto[30] = kbProtoUnitGetID("SerpUICarrier_Power_GreatHunt");
   serpUILivePowerNames[31] = "Gullinbursti";
   serpUILiveIcons[31] = "norse_freyr/static_color/god_powers/gullinbursti_icon_age1.png";
   serpUILiveBaseRadius[31] = 25.0;
   serpUILiveBaseCost[31] = 300.0;
   serpUILiveTextProto[31] = kbProtoUnitGetID("SerpUICarrier_Power_Gullinbursti");
}
void serpUILiveLoadCatalog32()
{
   serpUILivePowerNames[32] = "ForestFire";
   serpUILiveIcons[32] = "norse/static_color/god_powers/forest_fire_icon.png";
   serpUILiveBaseDuration[32] = 30.0;
   serpUILiveBaseCost[32] = 125.0;
   serpUILiveDamageProto[32] = kbProtoUnitGetID("ForestFire");
   serpUILiveBaseDamage[131] = 0.6;
   serpUILiveTextProto[32] = kbProtoUnitGetID("SerpUICarrier_Power_ForestFire");
   serpUILivePowerNames[33] = "HealingSpring";
   serpUILiveIcons[33] = "norse/static_color/god_powers/healing_spring_icon.png";
   serpUILiveBaseCost[33] = 100.0;
   serpUILiveTextProto[33] = kbProtoUnitGetID("SerpUICarrier_Power_HealingSpring");
   serpUILivePowerNames[34] = "Undermine";
   serpUILiveIcons[34] = "norse/static_color/god_powers/undermine_icon.png";
   serpUILiveBaseDuration[34] = 15.0;
   serpUILiveBaseCost[34] = 50.0;
   serpUILiveDamageProto[34] = kbProtoUnitGetID("UndermineDamage");
   serpUILiveBaseDamage[138] = 10.0;
   serpUILiveTextProto[34] = kbProtoUnitGetID("SerpUICarrier_Power_Undermine");
   serpUILivePowerNames[35] = "AsgardianBastion";
   serpUILiveIcons[35] = "norse_freyr/static_color/god_powers/asgardian_bastion_icon.png";
   serpUILiveBaseCost[35] = 100.0;
   serpUILiveTextProto[35] = kbProtoUnitGetID("SerpUICarrier_Power_AsgardianBastion");
   serpUILivePowerNames[36] = "Frost";
   serpUILiveIcons[36] = "norse/static_color/god_powers/frost_icon.png";
   serpUILiveBaseRadius[36] = 23.0;
   serpUILiveBaseDuration[36] = 45.0;
   serpUILiveBaseCost[36] = 200.0;
   serpUILiveTextProto[36] = kbProtoUnitGetID("SerpUICarrier_Power_Frost");
   serpUILivePowerNames[37] = "FlamingWeapons";
   serpUILiveIcons[37] = "norse/static_color/god_powers/flaming_weapons_icon.png";
   serpUILiveBaseDuration[37] = 45.0;
   serpUILiveBaseCost[37] = 250.0;
   serpUILiveTextProto[37] = kbProtoUnitGetID("SerpUICarrier_Power_FlamingWeapons");
   serpUILivePowerNames[38] = "WalkingWoods";
   serpUILiveIcons[38] = "norse/static_color/god_powers/walking_woods_icon.png";
   serpUILiveBaseRadius[38] = 8.0;
   serpUILiveBaseCost[38] = 100.0;
   serpUILiveTextProto[38] = kbProtoUnitGetID("SerpUICarrier_Power_WalkingWoods");
   serpUILivePowerNames[39] = "Tempest";
   serpUILiveIcons[39] = "norse_freyr/static_color/god_powers/tempest_icon.png";
   serpUILiveBaseRadius[39] = 17.0;
   serpUILiveBaseDuration[39] = 20.0;
   serpUILiveBaseCost[39] = 200.0;
   serpUILiveDamageProto[39] = kbProtoUnitGetID("TempestStrike");
   serpUILiveBaseDamage[157] = 5.0;
   serpUILiveBaseDamage[159] = 5.0;
   serpUILiveTextProto[39] = kbProtoUnitGetID("SerpUICarrier_Power_Tempest");
   serpUILivePowerNames[40] = "Ragnarok";
   serpUILiveIcons[40] = "norse/static_color/god_powers/ragnarok_icon.png";
   serpUILiveBaseCost[40] = 250.0;
   serpUILiveTextProto[40] = kbProtoUnitGetID("SerpUICarrier_Power_Ragnarok");
   serpUILivePowerNames[41] = "Fimbulwinter";
   serpUILiveIcons[41] = "norse/static_color/god_powers/fimbulwinter_icon.png";
   serpUILiveBaseDuration[41] = 25.0;
   serpUILiveBaseCost[41] = 350.0;
   serpUILiveTextProto[41] = kbProtoUnitGetID("SerpUICarrier_Power_Fimbulwinter");
   serpUILivePowerNames[42] = "Nidhogg";
   serpUILiveIcons[42] = "norse/static_color/god_powers/nidhogg_icon.png";
   serpUILiveBaseCost[42] = 350.0;
   serpUILiveTextProto[42] = kbProtoUnitGetID("SerpUICarrier_Power_Nidhogg");
   serpUILivePowerNames[43] = "Inferno";
   serpUILiveIcons[43] = "norse_freyr/static_color/god_powers/inferno_icon.png";
   serpUILiveBaseCost[43] = 350.0;
   serpUILiveTextProto[43] = kbProtoUnitGetID("SerpUICarrier_Power_Inferno");
   serpUILivePowerNames[44] = "Deconstruction";
   serpUILiveIcons[44] = "atlantean/static_color/god_powers/deconstruction_icon.png";
   serpUILiveBaseCost[44] = 10.0;
   serpUILiveTextProto[44] = kbProtoUnitGetID("SerpUICarrier_Power_Deconstruction");
   serpUILivePowerNames[45] = "Shockwave";
   serpUILiveIcons[45] = "atlantean/static_color/god_powers/shockwave_icon.png";
   serpUILiveBaseRadius[45] = 5.0;
   serpUILiveBaseCost[45] = 20.0;
   serpUILiveTextProto[45] = kbProtoUnitGetID("SerpUICarrier_Power_Shockwave");
   serpUILivePowerNames[46] = "GaiaForest";
   serpUILiveIcons[46] = "atlantean/static_color/god_powers/gaia_forest_icon.png";
   serpUILiveBaseRadius[46] = 30.0;
   serpUILiveBaseCost[46] = 0.0;
   serpUILiveTextProto[46] = kbProtoUnitGetID("SerpUICarrier_Power_GaiaForest");
   serpUILivePowerNames[47] = "Carnivora";
   serpUILiveIcons[47] = "atlantean/static_color/god_powers/carnivora_icon.png";
   serpUILiveBaseCost[47] = 20.0;
   serpUILiveTextProto[47] = kbProtoUnitGetID("SerpUICarrier_Power_Carnivora");
}
void serpUILiveLoadCatalog48()
{
   serpUILivePowerNames[48] = "Valor";
   serpUILiveIcons[48] = "atlantean/static_color/god_powers/valor_icon.png";
   serpUILiveBaseCost[48] = 1.0;
   serpUILiveTextProto[48] = kbProtoUnitGetID("SerpUICarrier_Power_Valor");
   serpUILivePowerNames[49] = "SpiderLair";
   serpUILiveIcons[49] = "atlantean/static_color/god_powers/spider_lair_icon.png";
   serpUILiveBaseCost[49] = 4.0;
   serpUILiveTextProto[49] = kbProtoUnitGetID("SerpUICarrier_Power_SpiderLair");
   serpUILivePowerNames[50] = "Traitor";
   serpUILiveIcons[50] = "atlantean/static_color/god_powers/traitor_icon.png";
   serpUILiveBaseCost[50] = 15.0;
   serpUILiveTextProto[50] = kbProtoUnitGetID("SerpUICarrier_Power_Traitor");
   serpUILivePowerNames[51] = "Chaos";
   serpUILiveIcons[51] = "atlantean/static_color/god_powers/chaos_icon.png";
   serpUILiveBaseRadius[51] = 10.0;
   serpUILiveBaseCost[51] = 60.0;
   serpUILiveTextProto[51] = kbProtoUnitGetID("SerpUICarrier_Power_Chaos");
   serpUILivePowerNames[52] = "HesperidesTree";
   serpUILiveIcons[52] = "atlantean/static_color/god_powers/hesperides_icon.png";
   serpUILiveBaseCost[52] = 0.0;
   serpUILiveTextProto[52] = kbProtoUnitGetID("SerpUICarrier_Power_HesperidesTree");
   serpUILivePowerNames[53] = "Vortex";
   serpUILiveIcons[53] = "atlantean/static_color/god_powers/vortex_icon.png";
   serpUILiveBaseRadius[53] = 20.0;
   serpUILiveBaseCost[53] = 0.0;
   serpUILiveTextProto[53] = kbProtoUnitGetID("SerpUICarrier_Power_Vortex");
   serpUILivePowerNames[54] = "TartarianGate";
   serpUILiveIcons[54] = "atlantean/static_color/god_powers/tartarian_gate_icon.png";
   serpUILiveBaseRadius[54] = 4.0;
   serpUILiveBaseCost[54] = 300.0;
   serpUILiveTextProto[54] = kbProtoUnitGetID("SerpUICarrier_Power_TartarianGate");
   serpUILivePowerNames[55] = "Implode";
   serpUILiveIcons[55] = "atlantean/static_color/god_powers/implode_icon.png";
   serpUILiveBaseCost[55] = 350.0;
   serpUILiveTextProto[55] = kbProtoUnitGetID("SerpUICarrier_Power_Implode");
   serpUILivePowerNames[56] = "TitanGate";
   serpUILiveIcons[56] = "shared/static_color/buildings/titan_gate_icon.png";
   serpUILiveTextProto[56] = kbProtoUnitGetID("SerpUICarrier_Power_TitanGate");
   serpUILivePowerNames[57] = "WalkingBerryBushes";
   serpUILiveIcons[57] = "norse/static_color/god_powers/walking_woods_icon.png";
   serpUILiveBaseRadius[57] = 10.0;
   serpUILiveBaseCost[57] = 10.0;
   serpUILiveTextProto[57] = kbProtoUnitGetID("SerpUICarrier_Power_WalkingBerryBushes");
   serpUILivePowerNames[58] = "Goatunheim";
   serpUILiveIcons[58] = "nature/animals/land/goat_icon.png";
   serpUILiveBaseCost[58] = 40.0;
   serpUILiveTextProto[58] = kbProtoUnitGetID("SerpUICarrier_Power_Goatunheim");
   serpUILivePowerNames[59] = "CeaseFire3Minutes";
   serpUILiveIcons[59] = "greek/static_color/god_powers/ceasefire_icon.png";
   serpUILiveBaseDuration[59] = 180.0;
   serpUILiveTextProto[59] = kbProtoUnitGetID("SerpUICarrier_Power_CeaseFire3Minutes");
   serpUILivePowerNames[60] = "WalkingWoodsSingleTarget";
   serpUILiveIcons[60] = "norse/static_color/god_powers/walking_woods_icon.png";
   serpUILiveTextProto[60] = kbProtoUnitGetID("SerpUICarrier_Power_WalkingWoodsSingleTarget");
   serpUILivePowerNames[61] = "CheatMeteor";
   serpUILiveIcons[61] = "egyptian/static_color/god_powers/meteor_icon.png";
   serpUILiveBaseRadius[61] = 25.0;
   serpUILiveBaseDuration[61] = 7.0;
   serpUILiveTextProto[61] = kbProtoUnitGetID("SerpUICarrier_Power_CheatMeteor");
   serpUILivePowerNames[62] = "BlessingOfZeus";
   serpUILiveIcons[62] = "spc/static_color/god_powers/blessing_of_zeus_icon.png";
   serpUILiveTextProto[62] = kbProtoUnitGetID("SerpUICarrier_Power_BlessingOfZeus");
   serpUILivePowerNames[63] = "LightningStormSPC";
   serpUILiveIcons[63] = "greek/static_color/god_powers/lightning_storm_icon.png";
   serpUILiveBaseRadius[63] = 45.0;
   serpUILiveBaseDuration[63] = 15.0;
   serpUILiveDamageProto[63] = kbProtoUnitGetID("LightningStrike");
   serpUILiveBaseDamage[255] = 100.0;
   serpUILiveTextProto[63] = kbProtoUnitGetID("SerpUICarrier_Power_LightningStormSPC");
}
void serpUILiveLoadCatalog64()
{
   serpUILivePowerNames[64] = "DeconstructWonder";
   serpUILiveIcons[64] = "spc/static_color/god_powers/wonder_deconstruction_icon.png";
   serpUILiveTextProto[64] = kbProtoUnitGetID("SerpUICarrier_Power_DeconstructWonder");
   serpUILivePowerNames[65] = "SeedofGaia";
   serpUILiveIcons[65] = "spc/static_color/god_powers/seed_of_gaia_icon.png";
   serpUILiveTextProto[65] = kbProtoUnitGetID("SerpUICarrier_Power_SeedofGaia");
   serpUILivePowerNames[66] = "TempestSPC";
   serpUILiveIcons[66] = "norse_freyr/static_color/god_powers/tempest_icon.png";
   serpUILiveBaseRadius[66] = 17.0;
   serpUILiveBaseDuration[66] = 4.0;
   serpUILiveBaseCost[66] = 200.0;
   serpUILiveDamageProto[66] = kbProtoUnitGetID("TempestStrike");
   serpUILiveBaseDamage[265] = 5.0;
   serpUILiveBaseDamage[267] = 5.0;
   serpUILiveTextProto[66] = kbProtoUnitGetID("SerpUICarrier_Power_TempestSPC");
   serpUILivePowerNames[67] = "WolfPack";
   serpUILiveIcons[67] = "spc/player_color/units/ornlu_icon.png";
   serpUILiveBaseCost[67] = 60.0;
   serpUILiveTextProto[67] = kbProtoUnitGetID("SerpUICarrier_Power_WolfPack");
   serpUILivePowerNames[68] = "ShockwaveAbility";
   serpUILiveIcons[68] = "atlantean/static_color/god_powers/shockwave_icon.png";
   serpUILiveBaseRadius[68] = 5.0;
   serpUILiveBaseCost[68] = 15.0;
   serpUILiveTextProto[68] = kbProtoUnitGetID("SerpUICarrier_Power_ShockwaveAbility");
   serpUILivePowerNames[69] = "ExplosionWeakerSPC";
   serpUILiveIcons[69] = "egyptian/static_color/god_powers/meteor_icon.png";
   serpUILiveBaseCost[69] = 100.0;
   serpUILiveTextProto[69] = kbProtoUnitGetID("SerpUICarrier_Power_ExplosionWeakerSPC");
   serpUILivePowerNames[70] = "FrostSPC";
   serpUILiveIcons[70] = "norse/static_color/god_powers/frost_icon.png";
   serpUILiveBaseRadius[70] = 3.0;
   serpUILiveBaseDuration[70] = 15.0;
   serpUILiveBaseCost[70] = 200.0;
   serpUILiveTextProto[70] = kbProtoUnitGetID("SerpUICarrier_Power_FrostSPC");
   serpUILivePowerNames[71] = "InfestationSPC";
   serpUILiveIcons[71] = "aztec/static_color/god_powers/infestation_icon.png";
   serpUILiveBaseCost[71] = 100.0;
   serpUILiveTextProto[71] = kbProtoUnitGetID("SerpUICarrier_Power_InfestationSPC");
   serpUILivePowerNames[72] = "WalkingWoodsSingleTargetHIDDEN";
   serpUILiveIcons[72] = "norse/static_color/god_powers/walking_woods_icon.png";
   serpUILiveTextProto[72] = kbProtoUnitGetID("SerpUICarrier_Power_WalkingWoodsSingleTargetHIDDEN");
   serpUILivePowerNames[73] = "ForestFireHIDDEN";
   serpUILiveIcons[73] = "norse/static_color/god_powers/forest_fire_icon.png";
   serpUILiveBaseDuration[73] = 30.0;
   serpUILiveBaseCost[73] = 125.0;
   serpUILiveDamageProto[73] = kbProtoUnitGetID("ForestFire");
   serpUILiveBaseDamage[295] = 0.6;
   serpUILiveTextProto[73] = kbProtoUnitGetID("SerpUICarrier_Power_ForestFireHIDDEN");
   serpUILivePowerNames[74] = "ImplodeSPC";
   serpUILiveIcons[74] = "atlantean/static_color/god_powers/implode_icon.png";
   serpUILiveBaseCost[74] = 350.0;
   serpUILiveTextProto[74] = kbProtoUnitGetID("SerpUICarrier_Power_ImplodeSPC");
   serpUILivePowerNames[75] = "ImplodeSPCShorter";
   serpUILiveIcons[75] = "atlantean/static_color/god_powers/implode_icon.png";
   serpUILiveBaseCost[75] = 350.0;
   serpUILiveTextProto[75] = kbProtoUnitGetID("SerpUICarrier_Power_ImplodeSPCShorter");
   serpUILivePowerNames[76] = "BlazingPrairieSPC";
   serpUILiveIcons[76] = "aztec/static_color/god_powers/volcano_icon.png";
   serpUILiveBaseCost[76] = 60.0;
   serpUILiveTextProto[76] = kbProtoUnitGetID("SerpUICarrier_Power_BlazingPrairieSPC");
   serpUILivePowerNames[77] = "CurseOfRaCheat";
   serpUILiveIcons[77] = "egyptian/static_color/abilities/mummy_ability_icon.png";
   serpUILiveBaseDuration[77] = 25.0;
   serpUILiveBaseCost[77] = 350.0;
   serpUILiveTextProto[77] = kbProtoUnitGetID("SerpUICarrier_Power_CurseOfRaCheat");
   serpUILivePowerNames[78] = "AOTGMeteor";
   serpUILiveIcons[78] = "egyptian/static_color/god_powers/meteor_icon.png";
   serpUILiveBaseRadius[78] = 25.0;
   serpUILiveBaseDuration[78] = 7.0;
   serpUILiveTextProto[78] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGMeteor");
   serpUILivePowerNames[79] = "AOTGBolt";
   serpUILiveIcons[79] = "greek/static_color/god_powers/bolt_icon.png";
   serpUILiveDamageProto[79] = kbProtoUnitGetID("BoltStrike");
   serpUILiveBaseDamage[319] = 10000.0;
   serpUILiveTextProto[79] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGBolt");
}
void serpUILiveLoadCatalog80()
{
   serpUILivePowerNames[80] = "AOTGFrost";
   serpUILiveIcons[80] = "norse/static_color/god_powers/frost_icon.png";
   serpUILiveBaseRadius[80] = 10.0;
   serpUILiveBaseDuration[80] = 10.0;
   serpUILiveTextProto[80] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGFrost");
   serpUILivePowerNames[81] = "AOTGFimbulwinter";
   serpUILiveIcons[81] = "norse/static_color/god_powers/fimbulwinter_icon.png";
   serpUILiveBaseDuration[81] = 36.0;
   serpUILiveTextProto[81] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGFimbulwinter");
   serpUILivePowerNames[82] = "AOTGForestFire";
   serpUILiveIcons[82] = "norse/static_color/god_powers/forest_fire_icon.png";
   serpUILiveBaseDuration[82] = 15.0;
   serpUILiveDamageProto[82] = kbProtoUnitGetID("ForestFire");
   serpUILiveBaseDamage[331] = 0.6;
   serpUILiveTextProto[82] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGForestFire");
   serpUILivePowerNames[83] = "AOTGGaiaForest";
   serpUILiveIcons[83] = "atlantean/static_color/god_powers/gaia_forest_icon.png";
   serpUILiveBaseRadius[83] = 20.0;
   serpUILiveTextProto[83] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGGaiaForest");
   serpUILivePowerNames[84] = "GauntletChaosMeteor";
   serpUILiveIcons[84] = "egyptian/static_color/god_powers/meteor_icon.png";
   serpUILiveBaseRadius[84] = 25.0;
   serpUILiveBaseDuration[84] = 15.0;
   serpUILiveBaseCost[84] = 350.0;
   serpUILiveTextProto[84] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosMeteor");
   serpUILivePowerNames[85] = "GauntletChaosTornado";
   serpUILiveIcons[85] = "egyptian/static_color/god_powers/tornado_icon.png";
   serpUILiveBaseDuration[85] = 20.0;
   serpUILiveBaseCost[85] = 350.0;
   serpUILiveTextProto[85] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosTornado");
   serpUILivePowerNames[86] = "GauntletChaosEarthquake";
   serpUILiveIcons[86] = "greek/static_color/god_powers/earthquake_icon.png";
   serpUILiveBaseRadius[86] = 35.0;
   serpUILiveBaseDuration[86] = 12.0;
   serpUILiveBaseCost[86] = 350.0;
   serpUILiveTextProto[86] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosEarthquake");
   serpUILivePowerNames[87] = "GauntletChaosThunderBurst";
   serpUILiveIcons[87] = "japanese/static_color/god_powers/thunder_burst_icon.png";
   serpUILiveBaseRadius[87] = 20.0;
   serpUILiveBaseDuration[87] = 15.0;
   serpUILiveBaseCost[87] = 200.0;
   serpUILiveTextProto[87] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosThunderBurst");
   serpUILivePowerNames[88] = "GauntletChaosNidhogg";
   serpUILiveIcons[88] = "norse/static_color/god_powers/nidhogg_icon.png";
   serpUILiveBaseCost[88] = 350.0;
   serpUILiveTextProto[88] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosNidhogg");
   serpUILivePowerNames[89] = "GauntletChaosLightningStorm";
   serpUILiveIcons[89] = "greek/static_color/god_powers/lightning_storm_icon.png";
   serpUILiveBaseRadius[89] = 40.0;
   serpUILiveBaseDuration[89] = 15.0;
   serpUILiveBaseCost[89] = 350.0;
   serpUILiveTextProto[89] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosLightningStorm");
   serpUILivePowerNames[90] = "GauntletChaosSwampland";
   serpUILiveIcons[90] = "japanese/static_color/god_powers/swampland_icon.png";
   serpUILiveBaseRadius[90] = 18.0;
   serpUILiveBaseDuration[90] = 30.0;
   serpUILiveBaseCost[90] = 100.0;
   serpUILiveTextProto[90] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosSwampland");
   serpUILivePowerNames[91] = "GauntletChaosPestilence";
   serpUILiveIcons[91] = "greek/static_color/god_powers/pestilence_icon.png";
   serpUILiveBaseRadius[91] = 50.0;
   serpUILiveBaseDuration[91] = 25.0;
   serpUILiveBaseCost[91] = 50.0;
   serpUILiveTextProto[91] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosPestilence");
   serpUILivePowerNames[92] = "FavorStashFortifiedPerimeter";
   serpUILiveIcons[92] = "greek/static_color/god_powers/sentinel_icon.png";
   serpUILiveBaseCost[92] = 50.0;
   serpUILiveTextProto[92] = kbProtoUnitGetID("SerpUICarrier_Power_FavorStashFortifiedPerimeter");
   serpUILivePowerNames[93] = "GauntletChaosEclipse";
   serpUILiveIcons[93] = "egyptian/static_color/god_powers/eclipse_icon.png";
   serpUILiveBaseDuration[93] = 30.0;
   serpUILiveBaseCost[93] = 90.0;
   serpUILiveTextProto[93] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosEclipse");
   serpUILivePowerNames[94] = "GauntletChaosCeaseFire";
   serpUILiveIcons[94] = "greek/static_color/god_powers/ceasefire_icon.png";
   serpUILiveBaseDuration[94] = 15.0;
   serpUILiveBaseCost[94] = 75.0;
   serpUILiveTextProto[94] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosCeaseFire");
   serpUILivePowerNames[95] = "ThePeachBlossomSpring";
   serpUILiveIcons[95] = "chinese/static_color/god_powers/the_peach_blossom_spring_power_icon.png";
   serpUILiveBaseCost[95] = 100.0;
   serpUILiveTextProto[95] = kbProtoUnitGetID("SerpUICarrier_Power_ThePeachBlossomSpring");
}
void serpUILiveLoadCatalog96()
{
   serpUILivePowerNames[96] = "Creation";
   serpUILiveIcons[96] = "chinese/static_color/god_powers/creation_icon.png";
   serpUILiveBaseDuration[96] = 120.0;
   serpUILiveBaseCost[96] = 75.0;
   serpUILiveTextProto[96] = kbProtoUnitGetID("SerpUICarrier_Power_Creation");
   serpUILivePowerNames[97] = "ProsperousSeeds";
   serpUILiveIcons[97] = "chinese/static_color/god_powers/prosperous_seeds_icon.png";
   serpUILiveBaseRadius[97] = 15.0;
   serpUILiveBaseCost[97] = 5.0;
   serpUILiveTextProto[97] = kbProtoUnitGetID("SerpUICarrier_Power_ProsperousSeeds");
   serpUILivePowerNames[98] = "LightningWeapons";
   serpUILiveIcons[98] = "chinese/static_color/god_powers/lightning_weapons_icon.png";
   serpUILiveBaseDuration[98] = 15.0;
   serpUILiveBaseCost[98] = 75.0;
   serpUILiveTextProto[98] = kbProtoUnitGetID("SerpUICarrier_Power_LightningWeapons");
   serpUILivePowerNames[99] = "EarthWall";
   serpUILiveIcons[99] = "chinese/static_color/god_powers/earth_wall_power_icon.png";
   serpUILiveBaseRadius[99] = 40.0;
   serpUILiveBaseCost[99] = 75.0;
   serpUILiveTextProto[99] = kbProtoUnitGetID("SerpUICarrier_Power_EarthWall");
   serpUILivePowerNames[100] = "Vanish";
   serpUILiveIcons[100] = "chinese/static_color/god_powers/vanish_icon.png";
   serpUILiveBaseRadius[100] = 20.0;
   serpUILiveBaseDuration[100] = 30.0;
   serpUILiveBaseCost[100] = 60.0;
   serpUILiveTextProto[100] = kbProtoUnitGetID("SerpUICarrier_Power_Vanish");
   serpUILivePowerNames[101] = "ForestProtection";
   serpUILiveIcons[101] = "chinese/static_color/god_powers/forest_protection_icon.png";
   serpUILiveBaseRadius[101] = 30.0;
   serpUILiveBaseCost[101] = 125.0;
   serpUILiveTextProto[101] = kbProtoUnitGetID("SerpUICarrier_Power_ForestProtection");
   serpUILivePowerNames[102] = "DroughtLand";
   serpUILiveIcons[102] = "chinese/static_color/god_powers/drought_land_icon.png";
   serpUILiveBaseRadius[102] = 30.0;
   serpUILiveBaseDuration[102] = 60.0;
   serpUILiveBaseCost[102] = 125.0;
   serpUILiveTextProto[102] = kbProtoUnitGetID("SerpUICarrier_Power_DroughtLand");
   serpUILivePowerNames[103] = "VenomBeast";
   serpUILiveIcons[103] = "chinese/static_color/god_powers/venom_beast_icon.png";
   serpUILiveBaseDuration[103] = 27.5;
   serpUILiveBaseCost[103] = 150.0;
   serpUILiveTextProto[103] = kbProtoUnitGetID("SerpUICarrier_Power_VenomBeast");
   serpUILivePowerNames[104] = "GreatFlood";
   serpUILiveIcons[104] = "chinese/static_color/god_powers/great_flood_icon.png";
   serpUILiveBaseDuration[104] = 10.0;
   serpUILiveBaseCost[104] = 350.0;
   serpUILiveTextProto[104] = kbProtoUnitGetID("SerpUICarrier_Power_GreatFlood");
   serpUILivePowerNames[105] = "BlazingPrairie";
   serpUILiveIcons[105] = "chinese/static_color/god_powers/blazing_prairie.png";
   serpUILiveBaseRadius[105] = 25.0;
   serpUILiveBaseDuration[105] = 16.0;
   serpUILiveBaseCost[105] = 350.0;
   serpUILiveDamageProto[105] = kbProtoUnitGetID("BlazingPrairieStrike");
   serpUILiveBaseDamage[423] = 10.0;
   serpUILiveTextProto[105] = kbProtoUnitGetID("SerpUICarrier_Power_BlazingPrairie");
   serpUILivePowerNames[106] = "YinglongsWrath";
   serpUILiveIcons[106] = "chinese/static_color/god_powers/yinglongs_wrath_icon.png";
   serpUILiveBaseCost[106] = 350.0;
   serpUILiveTextProto[106] = kbProtoUnitGetID("SerpUICarrier_Power_YinglongsWrath");
   serpUILivePowerNames[107] = "GreatFloodSPC";
   serpUILiveIcons[107] = "chinese/static_color/god_powers/great_flood_icon.png";
   serpUILiveBaseDuration[107] = 14.5;
   serpUILiveTextProto[107] = kbProtoUnitGetID("SerpUICarrier_Power_GreatFloodSPC");
   serpUILivePowerNames[108] = "RepairPillarSPC";
   serpUILiveIcons[108] = "greek/static_color/god_powers/restoration_icon.png";
   serpUILiveBaseRadius[108] = 5.0;
   serpUILiveBaseDuration[108] = 20.0;
   serpUILiveTextProto[108] = kbProtoUnitGetID("SerpUICarrier_Power_RepairPillarSPC");
   serpUILivePowerNames[109] = "Pandatopia";
   serpUILiveIcons[109] = "nature/animals/land/panda_icon.png";
   serpUILiveBaseCost[109] = 40.0;
   serpUILiveTextProto[109] = kbProtoUnitGetID("SerpUICarrier_Power_Pandatopia");
   serpUILivePowerNames[110] = "SolarShield";
   serpUILiveIcons[110] = "japanese/static_color/god_powers/solar_shield_icon.png";
   serpUILiveBaseDuration[110] = 10.0;
   serpUILiveBaseCost[110] = 10.0;
   serpUILiveTextProto[110] = kbProtoUnitGetID("SerpUICarrier_Power_SolarShield");
   serpUILivePowerNames[111] = "Kusanagi";
   serpUILiveIcons[111] = "japanese/static_color/god_powers/kusanagi_icon.png";
   serpUILiveBaseDuration[111] = 10.0;
   serpUILiveBaseCost[111] = 25.0;
   serpUILiveTextProto[111] = kbProtoUnitGetID("SerpUICarrier_Power_Kusanagi");
}
void serpUILiveLoadCatalog112()
{
   serpUILivePowerNames[112] = "NewMoon";
   serpUILiveIcons[112] = "japanese/static_color/god_powers/new_moon_icon.png";
   serpUILiveBaseDuration[112] = 10.0;
   serpUILiveBaseCost[112] = 125.0;
   serpUILiveTextProto[112] = kbProtoUnitGetID("SerpUICarrier_Power_NewMoon");
   serpUILivePowerNames[113] = "ShrineOfTheHunt";
   serpUILiveIcons[113] = "japanese/static_color/god_powers/shrine_of_the_hunt_icon.png";
   serpUILiveBaseRadius[113] = 6.0;
   serpUILiveBaseCost[113] = 100.0;
   serpUILiveTextProto[113] = kbProtoUnitGetID("SerpUICarrier_Power_ShrineOfTheHunt");
   serpUILivePowerNames[114] = "Goshinboku";
   serpUILiveIcons[114] = "japanese/static_color/god_powers/goshinboku_icon.png";
   serpUILiveBaseCost[114] = 100.0;
   serpUILiveTextProto[114] = kbProtoUnitGetID("SerpUICarrier_Power_Goshinboku");
   serpUILivePowerNames[115] = "Swampland";
   serpUILiveIcons[115] = "japanese/static_color/god_powers/swampland_icon.png";
   serpUILiveBaseRadius[115] = 18.0;
   serpUILiveBaseDuration[115] = 25.0;
   serpUILiveBaseCost[115] = 100.0;
   serpUILiveTextProto[115] = kbProtoUnitGetID("SerpUICarrier_Power_Swampland");
   serpUILivePowerNames[116] = "Shogun";
   serpUILiveIcons[116] = "japanese/static_color/god_powers/shogun_icon.png";
   serpUILiveBaseRadius[116] = 2.0;
   serpUILiveBaseCost[116] = 100.0;
   serpUILiveTextProto[116] = kbProtoUnitGetID("SerpUICarrier_Power_Shogun");
   serpUILivePowerNames[117] = "SmitingGust";
   serpUILiveIcons[117] = "japanese/static_color/god_powers/smiting_gust_icon.png";
   serpUILiveBaseCost[117] = 75.0;
   serpUILiveTextProto[117] = kbProtoUnitGetID("SerpUICarrier_Power_SmitingGust");
   serpUILivePowerNames[118] = "ThunderBurst";
   serpUILiveIcons[118] = "japanese/static_color/god_powers/thunder_burst_icon.png";
   serpUILiveBaseRadius[118] = 20.0;
   serpUILiveBaseDuration[118] = 15.0;
   serpUILiveBaseCost[118] = 200.0;
   serpUILiveTextProto[118] = kbProtoUnitGetID("SerpUICarrier_Power_ThunderBurst");
   serpUILivePowerNames[119] = "SacredGate";
   serpUILiveIcons[119] = "japanese/static_color/god_powers/sacred_gate_icon.png";
   serpUILiveBaseCost[119] = 300.0;
   serpUILiveTextProto[119] = kbProtoUnitGetID("SerpUICarrier_Power_SacredGate");
   serpUILivePowerNames[120] = "DragonTyphoon";
   serpUILiveIcons[120] = "japanese/static_color/god_powers/dragon_typhoon_icon.png";
   serpUILiveBaseRadius[120] = 25.0;
   serpUILiveBaseDuration[120] = 12.0;
   serpUILiveBaseCost[120] = 350.0;
   serpUILiveTextProto[120] = kbProtoUnitGetID("SerpUICarrier_Power_DragonTyphoon");
   serpUILivePowerNames[121] = "DivineSlash";
   serpUILiveIcons[121] = "japanese/static_color/god_powers/divine_slash_icon.png";
   serpUILiveBaseDuration[121] = 10.0;
   serpUILiveBaseCost[121] = 350.0;
   serpUILiveDamageProto[121] = kbProtoUnitGetID("DivineSlashDamage");
   serpUILiveBaseDamage[484] = 200.0;
   serpUILiveBaseDamage[487] = 200.0;
   serpUILiveTextProto[121] = kbProtoUnitGetID("SerpUICarrier_Power_DivineSlash");
   serpUILivePowerNames[122] = "AmeNoUkihashi";
   serpUILiveIcons[122] = "greek/static_color/god_powers/underworld_passage_icon.png";
   serpUILiveTextProto[122] = kbProtoUnitGetID("SerpUICarrier_Power_AmeNoUkihashi");
   serpUILivePowerNames[123] = "HachimansBlessing";
   serpUILiveIcons[123] = "japanese/static_color/god_powers/hachimans_blessing_icon.png";
   serpUILiveBaseRadius[123] = 2.0;
   serpUILiveBaseCost[123] = 100.0;
   serpUILiveTextProto[123] = kbProtoUnitGetID("SerpUICarrier_Power_HachimansBlessing");
   serpUILivePowerNames[124] = "BloodPact";
   serpUILiveIcons[124] = "aztec/static_color/god_powers/blood_pact_icon.png";
   serpUILiveBaseDuration[124] = 30.0;
   serpUILiveBaseCost[124] = 40.0;
   serpUILiveTextProto[124] = kbProtoUnitGetID("SerpUICarrier_Power_BloodPact");
   serpUILivePowerNames[125] = "Tailwind";
   serpUILiveIcons[125] = "aztec/static_color/god_powers/tailwind_icon.png";
   serpUILiveBaseRadius[125] = 20.0;
   serpUILiveBaseDuration[125] = 15.0;
   serpUILiveBaseCost[125] = 50.0;
   serpUILiveTextProto[125] = kbProtoUnitGetID("SerpUICarrier_Power_Tailwind");
   serpUILivePowerNames[126] = "ObsidianMirror";
   serpUILiveIcons[126] = "aztec/static_color/god_powers/obsidian_mirror_icon.png";
   serpUILiveBaseCost[126] = 1.0;
   serpUILiveTextProto[126] = kbProtoUnitGetID("SerpUICarrier_Power_ObsidianMirror");
   serpUILivePowerNames[127] = "Lullaby";
   serpUILiveIcons[127] = "aztec/static_color/god_powers/lullaby_icon.png";
   serpUILiveBaseRadius[127] = 10.0;
   serpUILiveBaseDuration[127] = 10.0;
   serpUILiveBaseCost[127] = 125.0;
   serpUILiveTextProto[127] = kbProtoUnitGetID("SerpUICarrier_Power_Lullaby");
}
void serpUILiveLoadCatalog128()
{
   serpUILivePowerNames[128] = "Infestation";
   serpUILiveIcons[128] = "aztec/static_color/god_powers/infestation_icon.png";
   serpUILiveBaseCost[128] = 100.0;
   serpUILiveTextProto[128] = kbProtoUnitGetID("SerpUICarrier_Power_Infestation");
   serpUILivePowerNames[129] = "AgaveBloom";
   serpUILiveIcons[129] = "aztec/static_color/god_powers/agave_bloom_icon.png";
   serpUILiveBaseCost[129] = 150.0;
   serpUILiveTextProto[129] = kbProtoUnitGetID("SerpUICarrier_Power_AgaveBloom");
   serpUILivePowerNames[130] = "EarthMonster";
   serpUILiveIcons[130] = "aztec/static_color/god_powers/earth_monster_icon.png";
   serpUILiveBaseRadius[130] = 25.0;
   serpUILiveBaseDuration[130] = 22.5;
   serpUILiveBaseCost[130] = 150.0;
   serpUILiveTextProto[130] = kbProtoUnitGetID("SerpUICarrier_Power_EarthMonster");
   serpUILivePowerNames[131] = "Starfall";
   serpUILiveIcons[131] = "aztec/static_color/god_powers/starfall_icon.png";
   serpUILiveBaseRadius[131] = 17.0;
   serpUILiveBaseDuration[131] = 16.0;
   serpUILiveBaseCost[131] = 200.0;
   serpUILiveDamageProto[131] = kbProtoUnitGetID("StarfallStrikeSmall");
   serpUILiveBaseDamage[527] = 6.0;
   serpUILiveTextProto[131] = kbProtoUnitGetID("SerpUICarrier_Power_Starfall");
   serpUILivePowerNames[132] = "Purge";
   serpUILiveIcons[132] = "aztec/static_color/god_powers/purge_icon.png";
   serpUILiveBaseRadius[132] = 20.0;
   serpUILiveBaseDuration[132] = 6.0;
   serpUILiveBaseCost[132] = 150.0;
   serpUILiveTextProto[132] = kbProtoUnitGetID("SerpUICarrier_Power_Purge");
   serpUILivePowerNames[133] = "CorruptedGround";
   serpUILiveIcons[133] = "aztec/static_color/god_powers/corrupted_ground_icon.png";
   serpUILiveBaseRadius[133] = 30.0;
   serpUILiveBaseDuration[133] = 20.0;
   serpUILiveBaseCost[133] = 350.0;
   serpUILiveTextProto[133] = kbProtoUnitGetID("SerpUICarrier_Power_CorruptedGround");
   serpUILivePowerNames[134] = "MonolithOfTlaloc";
   serpUILiveIcons[134] = "aztec/static_color/god_powers/pillar_of_tlalocan_icon.png";
   serpUILiveBaseRadius[134] = 4.0;
   serpUILiveBaseCost[134] = 350.0;
   serpUILiveTextProto[134] = kbProtoUnitGetID("SerpUICarrier_Power_MonolithOfTlaloc");
   serpUILivePowerNames[135] = "Volcano";
   serpUILiveIcons[135] = "aztec/static_color/god_powers/volcano_icon.png";
   serpUILiveBaseRadius[135] = 6.0;
   serpUILiveBaseDuration[135] = 20.0;
   serpUILiveBaseCost[135] = 350.0;
   serpUILiveTextProto[135] = kbProtoUnitGetID("SerpUICarrier_Power_Volcano");
   serpUILivePowerNames[136] = "AnimalSacrifice";
   serpUILiveIcons[136] = "aztec/static_color/technologies/feast_of_tlaxochimaco_icon.png";
   serpUILiveBaseDuration[136] = 15.0;
   serpUILiveTextProto[136] = kbProtoUnitGetID("SerpUICarrier_Power_AnimalSacrifice");
}
void serpUILiveInit()
{
   const int playerCount = cNumberPlayersPlusNature;
   int cellCount = playerCount * cSerpUILivePowerCount;
   int damageCellCount = cSerpUILivePowerCount * cSerpUILiveDamageCount;
   int slotCellCount = playerCount * cSerpUILiveSlotCount;
   serpUILivePowerNames = new string(cSerpUILivePowerCount, "");
   serpUILivePowerIDs = new int(cSerpUILivePowerCount, -1);
   serpUILiveIcons = new string(cSerpUILivePowerCount, "");
   serpUILiveTextProto = new int(cSerpUILivePowerCount, -1);
   serpUILiveBaseRadius = new float(cSerpUILivePowerCount, -1.0);
   serpUILiveBaseDuration = new float(cSerpUILivePowerCount, -1.0);
   serpUILiveBaseCost = new float(cSerpUILivePowerCount, -1.0);
   serpUILiveDamageProto = new int(cSerpUILivePowerCount, -1);
   serpUILiveBaseDamage = new float(damageCellCount, -1.0);
   serpUILiveDamageTypes = new int(cSerpUILiveDamageCount, -1);
   serpUILiveDamageTypes[0] = cXSDamageTypeHack;
   serpUILiveDamageTypes[1] = cXSDamageTypePierce;
   serpUILiveDamageTypes[2] = cXSDamageTypeCrush;
   serpUILiveDamageTypes[3] = cXSDamageTypeDivine;
   serpUILiveDamageLiveLabels = new string(cSerpUILiveDamageCount, "");
   serpUILiveDamageBaseLabels = new string(cSerpUILiveDamageCount, "");
   serpUILiveDamageLiveLabels[0] = serpUITextDamageLiveHack;
   serpUILiveDamageLiveLabels[1] = serpUITextDamageLivePierce;
   serpUILiveDamageLiveLabels[2] = serpUITextDamageLiveCrush;
   serpUILiveDamageLiveLabels[3] = serpUITextDamageLiveDivine;
   serpUILiveDamageBaseLabels[0] = serpUITextDamageBaseHack;
   serpUILiveDamageBaseLabels[1] = serpUITextDamageBasePierce;
   serpUILiveDamageBaseLabels[2] = serpUITextDamageBaseCrush;
   serpUILiveDamageBaseLabels[3] = serpUITextDamageBaseDivine;

   serpUILiveLoadLabels();
   serpUILiveLoadCatalog0();
   serpUILiveLoadCatalog16();
   serpUILiveLoadCatalog32();
   serpUILiveLoadCatalog48();
   serpUILiveLoadCatalog64();
   serpUILiveLoadCatalog80();
   serpUILiveLoadCatalog96();
   serpUILiveLoadCatalog112();
   serpUILiveLoadCatalog128();

   for (int power = 0; power < cSerpUILivePowerCount; power++)
   {
      int powerID = kbGodPowerGetID(serpUILivePowerNames[power]);
      if (powerID >= 0 && kbGodPowerGetIsIDValid(powerID))
      {
         serpUILivePowerIDs[power] = powerID;
         if (powerID > serpUILiveMaxPowerID)
         {
            serpUILiveMaxPowerID = powerID;
         }
      }
   }
   int indexCount = serpUILiveMaxPowerID + 1;
   serpUILiveIndexByID = new int(indexCount, -1);
   for (int power = 0; power < cSerpUILivePowerCount; power++)
   {
      int powerID = serpUILivePowerIDs[power];
      if (powerID >= 0)
      {
         serpUILiveIndexByID[powerID] = power;
      }
   }

   serpUILiveBoltStrike = kbProtoUnitGetID(cSerpUILiveBoltStrike);
   serpUILiveSlotPowers = new int(slotCellCount, -1);
   serpUILiveStarted = new int(cellCount, -1);
   serpUILiveDuration = new int(cellCount, -1);
   serpUILivePublished = new string(cellCount, "");
   serpUILiveHasPublished = new bool(cellCount, false);
   serpUILiveInitialized = true;
}

int serpUILiveIndex(int powerID = -1)
{
   if (powerID < 0 || powerID > serpUILiveMaxPowerID)
   {
      return(-1);
   }
   return(serpUILiveIndexByID[powerID]);
}

int serpUILiveCell(int player = -1, int powerID = -1)
{
   int power = serpUILiveIndex(powerID);
   if (power < 0 || player < 1 || player > cNumberPlayers)
   {
      return(-1);
   }
   return(player * cSerpUILivePowerCount + power);
}

bool serpUILiveOwnsPower(int player = -1, int powerID = -1)
{
   if (powerID < 0)
   {
      return(false);
   }
   if (kbGodPowerGetIsIDValid(powerID) == false)
   {
      return(false);
   }
   for (int slot = 0; slot < cSerpUILiveSlotCount; slot++)
   {
      if (kbGodPowerGetIDInSlot(slot, player) == powerID)
      {
         return(true);
      }
   }
   return(false);
}

string serpUILiveNumber(float value = 0.0)
{
   string formatted = xsFloatToString(value);
   int decimalPosition = xsStringFindFirst(formatted, ".", 0, true);
   if (decimalPosition < 0)
   {
      return(formatted);
   }
   int length = xsStringLength(formatted);
   while (length > decimalPosition)
   {
      int last = length - 1;
      if (xsStringCharAt(formatted, last) != "0")
      {
         break;
      }
      length = last;
   }
   int firstFraction = decimalPosition + 1;
   if (length == firstFraction)
   {
      length = decimalPosition;
   }
   int end = length - 1;
   return(xsStringSubstring(formatted, 0, end));
}

string serpUILiveAppend(string tooltip = "", string line = "")
{
   if (tooltip == "")
   {
      return(line);
   }
   return(tooltip + "\n" + line);
}

const int cSerpUIVisibleRolloverLimit = 255;

string serpUILiveFitLines(string description = "", string lines = "", string separator = "", string header = "")
{
   int length = xsStringLength(lines);
   int delimiterLength = xsStringLength(separator);
   int start = 0;
   string gap = "\n\n";
   while (start < length)
   {
      int end = xsStringFindFirst(lines, separator, start, true);
      if (end < 0)
      {
         end = length;
      }
      int lineEnd = end - 1;
      string line = xsStringSubstring(lines, start, lineEnd);
      string addition = gap + line;
      if (header != "")
      {
         addition = gap + header + "\n" + line;
      }
      int combinedLength = xsStringLength(description) + xsStringLength(addition);
      if (combinedLength <= cSerpUIVisibleRolloverLimit)
      {
         description = description + addition;
         gap = "\n";
         header = "";
      }
      start = end + delimiterLength;
   }
   return(description);
}

void serpUILiveSampleDuration(int player = -1, int powerID = -1, int cell = -1, int now = 0)
{
   if (kbGodPowerCheckActive(powerID, player))
   {
      if (serpUILiveStarted[cell] < 0)
      {
         serpUILiveStarted[cell] = now;
      }
      return;
   }
   if (serpUILiveStarted[cell] >= 0)
   {
      serpUILiveDuration[cell] = now - serpUILiveStarted[cell];
      serpUILiveStarted[cell] = -1;
   }
}

void serpUILivePublish(int player = -1, int powerID = -1, int power = -1, int cell = -1)
{
   string tooltip = "";
   for (int damage = 0; damage < cSerpUILiveDamageCount; damage++)
   {
      int damageCell = power * cSerpUILiveDamageCount + damage;
      float amount = serpUILiveBaseDamage[damageCell];
      if (amount < 0.0)
      {
         continue;
      }

      int protoID = serpUILiveDamageProto[power];
      if (protoID >= 0)
      {
         int damageType = serpUILiveDamageTypes[damage];
         float liveDamage = kbProtoUnitGetActionDamageForType(player, protoID, "HandAttack", damageType);
         if (liveDamage >= 0.0)
         {
            tooltip = serpUILiveAppend(tooltip, serpUILiveDamageLiveLabels[damage] + ": " + serpUILiveNumber(liveDamage));
            continue;
         }
      }
      tooltip = serpUILiveAppend(tooltip, serpUILiveDamageBaseLabels[damage] + ": " + serpUILiveNumber(amount));
   }

   float baseRadius = serpUILiveBaseRadius[power];
   if (baseRadius > 0.0)
   {
      float radius = kbGodPowerGetRadius(powerID, player);
      if (radius > 0.0)
      {
         tooltip = serpUILiveAppend(tooltip, serpUITextRadiusLive + ": " + serpUILiveNumber(radius) + " m");
      }
      else
      {
         tooltip = serpUILiveAppend(tooltip, serpUITextRadiusBase + ": " + serpUILiveNumber(baseRadius) + " m");
      }
   }

   if (serpUILiveDuration[cell] > 0)
   {
      tooltip = serpUILiveAppend(tooltip, serpUITextObserved + ": " + serpUILiveDuration[cell] + " ms");
   }
   else if (serpUILiveBaseDuration[power] > 0.0)
   {
      tooltip = serpUILiveAppend(tooltip, serpUITextConfigured + ": " + serpUILiveNumber(serpUILiveBaseDuration[power]) + " s");
   }

   float recastCost = kbGodPowerGetDataCost(powerID, player);
   if (recastCost < 0.0)
   {
      recastCost = serpUILiveBaseCost[power];
   }
   if (recastCost >= 0.0)
   {
      tooltip = serpUILiveAppend(tooltip, serpUITextRecast + ": " + serpUILiveNumber(recastCost) + serpUITextFavor);
   }

   int textProto = serpUILiveTextProto[power];
   if (textProto >= 0 && (serpUILiveHasPublished[cell] == false || serpUILivePublished[cell] != tooltip))
   {
      string name = serpUILivePowerNames[power];
      string title = kbProtoUnitGetDisplayName(player, textProto);
      string description = kbProtoUnitGetLongRollover(player, textProto);
      if (title == "" || description == "")
      {
         return;
      }
      string rendered = serpUILiveFitLines(description, tooltip, "\n");
      string baseDetails = kbProtoUnitGetShortRollover(player, textProto);
      rendered = serpUILiveFitLines(rendered, baseDetails, " | ", serpUITextBaseHeader);
      if (rendered != description || serpUILiveHasPublished[cell])
      {
         trGodPowerRedefine(player, name, serpUILiveIcons[power], title, rendered);
      }
      serpUILiveHasPublished[cell] = true;
      serpUILivePublished[cell] = tooltip;
   }
}

rule serpUILiveRefresh
active
highFrequency
{
   if (serpUILiveInitialized == false)
   {
      serpUILiveInit();
   }
   int now = xsGetTimeMS();
   if (now < serpUILiveNextSample)
   {
      return;
   }
   serpUILiveNextSample = now + 100;

   bool publish = now >= serpUILiveNextPublish;
   if (publish)
   {
      serpUILiveNextPublish = now + 1000;
   }
   for (int player = 1; player <= cNumberPlayers; player++)
   {
      if (kbPlayerIsHuman(player) == false)
      {
         continue;
      }
      for (int slot = 0; slot < cSerpUILiveSlotCount; slot++)
      {
         int powerID = kbGodPowerGetIDInSlot(slot, player);
         int slotCell = player * cSerpUILiveSlotCount + slot;
         int previous = serpUILiveSlotPowers[slotCell];
         int cell = serpUILiveCell(player, powerID);
         bool changed = previous != powerID;
         if (changed)
         {
            serpUILiveSlotPowers[slotCell] = powerID;
            int previousCell = serpUILiveCell(player, previous);
            if (previousCell >= 0 && serpUILiveOwnsPower(player, previous) == false)
            {
               serpUILiveStarted[previousCell] = -1;
               serpUILiveDuration[previousCell] = -1;
               serpUILivePublished[previousCell] = "";
               serpUILiveHasPublished[previousCell] = false;
            }
            if (cell >= 0)
            {
               serpUILivePublished[cell] = "";
               serpUILiveHasPublished[cell] = false;
            }
         }
         if (cell < 0)
         {
            continue;
         }
         int power = serpUILiveIndexByID[powerID];
         if (serpUILiveBaseDuration[power] > 0.0)
         {
            serpUILiveSampleDuration(player, powerID, cell, now);
         }
         if (publish || changed)
         {
            serpUILivePublish(player, powerID, power, cell);
         }
      }
   }
}

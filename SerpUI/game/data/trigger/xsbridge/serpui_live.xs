// Retold 100.19.18883.0, Steam 26901076.
const int cSerpUILivePowerCount = 138;
const string cSerpUILiveBoltStrike = "BoltStrike";
string serpUITextBaseHeader = "Base values";
string serpUITextRadiusLive = "Live radius";
string serpUITextRadiusBase = "Radius (base)";
string serpUITextObserved = "Last observed active time";
string serpUITextConfigured = "Configured duration (base)";
string serpUITextRecast = "First recast cost (base)";
string serpUITextFavor = " favor";
string serpUITextStatueOtherValor = "Non-Atlantean variant: improves the target's stats.";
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
   serpUITextStatueOtherValor = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_StatueOtherValor"));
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
const float cSerpUILivePromptSlotX = -19421.0;
const float cSerpUILivePromptMarkerZ = -19420.0;

string[] serpUILivePowerNames = default;
int[] serpUILivePowerIDs = default;
int[] serpUILiveIndexByID = default;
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


void serpUILiveLoadCatalog0()
{
   serpUILivePowerNames[0] = "Bolt";
   serpUILiveBaseCost[0] = 55.0;
   serpUILiveDamageProto[0] = kbProtoUnitGetID("BoltStrike");
   serpUILiveBaseDamage[3] = 10000.0;
   serpUILiveTextProto[0] = kbProtoUnitGetID("SerpUICarrier_Power_Bolt");
   serpUILivePowerNames[1] = "Sentinel";
   serpUILiveBaseCost[1] = 60.0;
   serpUILiveTextProto[1] = kbProtoUnitGetID("SerpUICarrier_Power_Sentinel");
   serpUILivePowerNames[2] = "Lure";
   serpUILiveBaseCost[2] = 20.0;
   serpUILiveTextProto[2] = kbProtoUnitGetID("SerpUICarrier_Power_Lure");
   serpUILivePowerNames[3] = "Restoration";
   serpUILiveBaseRadius[3] = 25.0;
   serpUILiveBaseDuration[3] = 6.0;
   serpUILiveBaseCost[3] = 125.0;
   serpUILiveTextProto[3] = kbProtoUnitGetID("SerpUICarrier_Power_Restoration");
   serpUILivePowerNames[4] = "CeaseFire";
   serpUILiveBaseDuration[4] = 30.0;
   serpUILiveBaseCost[4] = 75.0;
   serpUILiveTextProto[4] = kbProtoUnitGetID("SerpUICarrier_Power_CeaseFire");
   serpUILivePowerNames[5] = "Pestilence";
   serpUILiveBaseRadius[5] = 50.0;
   serpUILiveBaseDuration[5] = 60.0;
   serpUILiveBaseCost[5] = 50.0;
   serpUILiveTextProto[5] = kbProtoUnitGetID("SerpUICarrier_Power_Pestilence");
   serpUILivePowerNames[6] = "UnderworldInvasion";
   serpUILiveBaseDuration[6] = 180.0;
   serpUILiveBaseCost[6] = 350.0;
   serpUILiveTextProto[6] = kbProtoUnitGetID("SerpUICarrier_Power_UnderworldInvasion");
   serpUILivePowerNames[7] = "Bronze";
   serpUILiveBaseRadius[7] = 30.0;
   serpUILiveBaseDuration[7] = 40.0;
   serpUILiveBaseCost[7] = 150.0;
   serpUILiveTextProto[7] = kbProtoUnitGetID("SerpUICarrier_Power_Bronze");
   serpUILivePowerNames[8] = "Curse";
   serpUILiveBaseRadius[8] = 20.0;
   serpUILiveBaseCost[8] = 125.0;
   serpUILiveTextProto[8] = kbProtoUnitGetID("SerpUICarrier_Power_Curse");
   serpUILivePowerNames[9] = "UnderworldPassage";
   serpUILiveBaseCost[9] = 200.0;
   serpUILiveTextProto[9] = kbProtoUnitGetID("SerpUICarrier_Power_UnderworldPassage");
   serpUILivePowerNames[10] = "PlentyVault";
   serpUILiveBaseCost[10] = 300.0;
   serpUILiveTextProto[10] = kbProtoUnitGetID("SerpUICarrier_Power_PlentyVault");
   serpUILivePowerNames[11] = "LightningStorm";
   serpUILiveBaseRadius[11] = 40.0;
   serpUILiveBaseDuration[11] = 15.0;
   serpUILiveBaseCost[11] = 350.0;
   serpUILiveDamageProto[11] = kbProtoUnitGetID("LightningStrike");
   serpUILiveBaseDamage[47] = 100.0;
   serpUILiveTextProto[11] = kbProtoUnitGetID("SerpUICarrier_Power_LightningStorm");
   serpUILivePowerNames[12] = "Earthquake";
   serpUILiveBaseRadius[12] = 35.0;
   serpUILiveBaseDuration[12] = 12.0;
   serpUILiveBaseCost[12] = 350.0;
   serpUILiveDamageProto[12] = kbProtoUnitGetID("Earthquake");
   serpUILiveBaseDamage[50] = 55.0;
   serpUILiveTextProto[12] = kbProtoUnitGetID("SerpUICarrier_Power_Earthquake");
   serpUILivePowerNames[13] = "Wither";
   serpUILiveBaseDuration[13] = 60.0;
   serpUILiveBaseCost[13] = 100.0;
   serpUILiveTextProto[13] = kbProtoUnitGetID("SerpUICarrier_Power_Wither");
   serpUILivePowerNames[14] = "ArcadianMeadow";
   serpUILiveBaseRadius[14] = 25.0;
   serpUILiveBaseDuration[14] = 75.0;
   serpUILiveBaseCost[14] = 100.0;
   serpUILiveTextProto[14] = kbProtoUnitGetID("SerpUICarrier_Power_ArcadianMeadow");
   serpUILivePowerNames[15] = "CommunalHearth";
   serpUILiveBaseCost[15] = 125.0;
   serpUILiveTextProto[15] = kbProtoUnitGetID("SerpUICarrier_Power_CommunalHearth");
}
void serpUILiveLoadCatalog16()
{
   serpUILivePowerNames[16] = "Rain";
   serpUILiveBaseRadius[16] = 12.0;
   serpUILiveBaseDuration[16] = 50.0;
   serpUILiveBaseCost[16] = 30.0;
   serpUILiveTextProto[16] = kbProtoUnitGetID("SerpUICarrier_Power_Rain");
   serpUILivePowerNames[17] = "Prosperity";
   serpUILiveBaseRadius[17] = 12.0;
   serpUILiveBaseDuration[17] = 75.0;
   serpUILiveBaseCost[17] = 60.0;
   serpUILiveTextProto[17] = kbProtoUnitGetID("SerpUICarrier_Power_Prosperity");
   serpUILivePowerNames[18] = "Vision";
   serpUILiveBaseDuration[18] = 20.0;
   serpUILiveBaseCost[18] = 40.0;
   serpUILiveTextProto[18] = kbProtoUnitGetID("SerpUICarrier_Power_Vision");
   serpUILivePowerNames[19] = "Eclipse";
   serpUILiveBaseDuration[19] = 49.0;
   serpUILiveBaseCost[19] = 90.0;
   serpUILiveTextProto[19] = kbProtoUnitGetID("SerpUICarrier_Power_Eclipse");
   serpUILivePowerNames[20] = "ShiftingSands";
   serpUILiveBaseRadius[20] = 10.0;
   serpUILiveBaseCost[20] = 40.0;
   serpUILiveTextProto[20] = kbProtoUnitGetID("SerpUICarrier_Power_ShiftingSands");
   serpUILivePowerNames[21] = "PlagueOfSerpents";
   serpUILiveBaseDuration[21] = 18.0;
   serpUILiveBaseCost[21] = 60.0;
   serpUILiveTextProto[21] = kbProtoUnitGetID("SerpUICarrier_Power_PlagueOfSerpents");
   serpUILivePowerNames[22] = "LocustSwarm";
   serpUILiveBaseDuration[22] = 20.0;
   serpUILiveBaseCost[22] = 75.0;
   serpUILiveTextProto[22] = kbProtoUnitGetID("SerpUICarrier_Power_LocustSwarm");
   serpUILivePowerNames[23] = "Ancestors";
   serpUILiveBaseDuration[23] = 55.0;
   serpUILiveBaseCost[23] = 100.0;
   serpUILiveTextProto[23] = kbProtoUnitGetID("SerpUICarrier_Power_Ancestors");
   serpUILivePowerNames[24] = "Citadel";
   serpUILiveBaseRadius[24] = 3.0;
   serpUILiveBaseCost[24] = 150.0;
   serpUILiveTextProto[24] = kbProtoUnitGetID("SerpUICarrier_Power_Citadel");
   serpUILivePowerNames[25] = "SonOfOsiris";
   serpUILiveBaseRadius[25] = 2.0;
   serpUILiveBaseCost[25] = 350.0;
   serpUILiveTextProto[25] = kbProtoUnitGetID("SerpUICarrier_Power_SonOfOsiris");
   serpUILivePowerNames[26] = "Meteor";
   serpUILiveBaseRadius[26] = 25.0;
   serpUILiveBaseDuration[26] = 15.0;
   serpUILiveBaseCost[26] = 350.0;
   serpUILiveTextProto[26] = kbProtoUnitGetID("SerpUICarrier_Power_Meteor");
   serpUILivePowerNames[27] = "Tornado";
   serpUILiveBaseDuration[27] = 20.0;
   serpUILiveBaseCost[27] = 350.0;
   serpUILiveTextProto[27] = kbProtoUnitGetID("SerpUICarrier_Power_Tornado");
   serpUILivePowerNames[28] = "DwarvenMine";
   serpUILiveBaseCost[28] = 75.0;
   serpUILiveTextProto[28] = kbProtoUnitGetID("SerpUICarrier_Power_DwarvenMine");
   serpUILivePowerNames[29] = "Spy";
   serpUILiveBaseCost[29] = 30.0;
   serpUILiveTextProto[29] = kbProtoUnitGetID("SerpUICarrier_Power_Spy");
   serpUILivePowerNames[30] = "GreatHunt";
   serpUILiveBaseRadius[30] = 10.0;
   serpUILiveBaseCost[30] = 25.0;
   serpUILiveTextProto[30] = kbProtoUnitGetID("SerpUICarrier_Power_GreatHunt");
   serpUILivePowerNames[31] = "Gullinbursti";
   serpUILiveBaseRadius[31] = 25.0;
   serpUILiveBaseCost[31] = 300.0;
   serpUILiveTextProto[31] = kbProtoUnitGetID("SerpUICarrier_Power_Gullinbursti");
}
void serpUILiveLoadCatalog32()
{
   serpUILivePowerNames[32] = "ForestFire";
   serpUILiveBaseDuration[32] = 30.0;
   serpUILiveBaseCost[32] = 125.0;
   serpUILiveDamageProto[32] = kbProtoUnitGetID("ForestFire");
   serpUILiveBaseDamage[131] = 0.6;
   serpUILiveTextProto[32] = kbProtoUnitGetID("SerpUICarrier_Power_ForestFire");
   serpUILivePowerNames[33] = "HealingSpring";
   serpUILiveBaseCost[33] = 100.0;
   serpUILiveTextProto[33] = kbProtoUnitGetID("SerpUICarrier_Power_HealingSpring");
   serpUILivePowerNames[34] = "Undermine";
   serpUILiveBaseDuration[34] = 15.0;
   serpUILiveBaseCost[34] = 50.0;
   serpUILiveDamageProto[34] = kbProtoUnitGetID("UndermineDamage");
   serpUILiveBaseDamage[138] = 10.0;
   serpUILiveTextProto[34] = kbProtoUnitGetID("SerpUICarrier_Power_Undermine");
   serpUILivePowerNames[35] = "AsgardianBastion";
   serpUILiveBaseCost[35] = 100.0;
   serpUILiveTextProto[35] = kbProtoUnitGetID("SerpUICarrier_Power_AsgardianBastion");
   serpUILivePowerNames[36] = "Frost";
   serpUILiveBaseRadius[36] = 23.0;
   serpUILiveBaseDuration[36] = 45.0;
   serpUILiveBaseCost[36] = 200.0;
   serpUILiveTextProto[36] = kbProtoUnitGetID("SerpUICarrier_Power_Frost");
   serpUILivePowerNames[37] = "FlamingWeapons";
   serpUILiveBaseDuration[37] = 45.0;
   serpUILiveBaseCost[37] = 250.0;
   serpUILiveTextProto[37] = kbProtoUnitGetID("SerpUICarrier_Power_FlamingWeapons");
   serpUILivePowerNames[38] = "WalkingWoods";
   serpUILiveBaseRadius[38] = 8.0;
   serpUILiveBaseCost[38] = 100.0;
   serpUILiveTextProto[38] = kbProtoUnitGetID("SerpUICarrier_Power_WalkingWoods");
   serpUILivePowerNames[39] = "Tempest";
   serpUILiveBaseRadius[39] = 17.0;
   serpUILiveBaseDuration[39] = 20.0;
   serpUILiveBaseCost[39] = 200.0;
   serpUILiveDamageProto[39] = kbProtoUnitGetID("TempestStrike");
   serpUILiveBaseDamage[157] = 5.0;
   serpUILiveBaseDamage[159] = 5.0;
   serpUILiveTextProto[39] = kbProtoUnitGetID("SerpUICarrier_Power_Tempest");
   serpUILivePowerNames[40] = "Ragnarok";
   serpUILiveBaseCost[40] = 250.0;
   serpUILiveTextProto[40] = kbProtoUnitGetID("SerpUICarrier_Power_Ragnarok");
   serpUILivePowerNames[41] = "Fimbulwinter";
   serpUILiveBaseDuration[41] = 25.0;
   serpUILiveBaseCost[41] = 350.0;
   serpUILiveTextProto[41] = kbProtoUnitGetID("SerpUICarrier_Power_Fimbulwinter");
   serpUILivePowerNames[42] = "Nidhogg";
   serpUILiveBaseCost[42] = 350.0;
   serpUILiveTextProto[42] = kbProtoUnitGetID("SerpUICarrier_Power_Nidhogg");
   serpUILivePowerNames[43] = "Inferno";
   serpUILiveBaseCost[43] = 350.0;
   serpUILiveTextProto[43] = kbProtoUnitGetID("SerpUICarrier_Power_Inferno");
   serpUILivePowerNames[44] = "Deconstruction";
   serpUILiveBaseCost[44] = 10.0;
   serpUILiveTextProto[44] = kbProtoUnitGetID("SerpUICarrier_Power_Deconstruction");
   serpUILivePowerNames[45] = "Shockwave";
   serpUILiveBaseRadius[45] = 5.0;
   serpUILiveBaseCost[45] = 20.0;
   serpUILiveTextProto[45] = kbProtoUnitGetID("SerpUICarrier_Power_Shockwave");
   serpUILivePowerNames[46] = "GaiaForest";
   serpUILiveBaseRadius[46] = 30.0;
   serpUILiveBaseCost[46] = 0.0;
   serpUILiveTextProto[46] = kbProtoUnitGetID("SerpUICarrier_Power_GaiaForest");
   serpUILivePowerNames[47] = "Carnivora";
   serpUILiveBaseCost[47] = 20.0;
   serpUILiveTextProto[47] = kbProtoUnitGetID("SerpUICarrier_Power_Carnivora");
}
void serpUILiveLoadCatalog48()
{
   serpUILivePowerNames[48] = "Valor";
   serpUILiveBaseCost[48] = 1.0;
   serpUILiveTextProto[48] = kbProtoUnitGetID("SerpUICarrier_Power_Valor");
   serpUILivePowerNames[49] = "SpiderLair";
   serpUILiveBaseCost[49] = 4.0;
   serpUILiveTextProto[49] = kbProtoUnitGetID("SerpUICarrier_Power_SpiderLair");
   serpUILivePowerNames[50] = "Traitor";
   serpUILiveBaseCost[50] = 15.0;
   serpUILiveTextProto[50] = kbProtoUnitGetID("SerpUICarrier_Power_Traitor");
   serpUILivePowerNames[51] = "Chaos";
   serpUILiveBaseRadius[51] = 10.0;
   serpUILiveBaseCost[51] = 60.0;
   serpUILiveTextProto[51] = kbProtoUnitGetID("SerpUICarrier_Power_Chaos");
   serpUILivePowerNames[52] = "HesperidesTree";
   serpUILiveBaseCost[52] = 0.0;
   serpUILiveTextProto[52] = kbProtoUnitGetID("SerpUICarrier_Power_HesperidesTree");
   serpUILivePowerNames[53] = "Vortex";
   serpUILiveBaseRadius[53] = 20.0;
   serpUILiveBaseCost[53] = 0.0;
   serpUILiveTextProto[53] = kbProtoUnitGetID("SerpUICarrier_Power_Vortex");
   serpUILivePowerNames[54] = "TartarianGate";
   serpUILiveBaseRadius[54] = 4.0;
   serpUILiveBaseCost[54] = 300.0;
   serpUILiveTextProto[54] = kbProtoUnitGetID("SerpUICarrier_Power_TartarianGate");
   serpUILivePowerNames[55] = "Implode";
   serpUILiveBaseCost[55] = 350.0;
   serpUILiveTextProto[55] = kbProtoUnitGetID("SerpUICarrier_Power_Implode");
   serpUILivePowerNames[56] = "TitanGate";
   serpUILiveTextProto[56] = kbProtoUnitGetID("SerpUICarrier_Power_TitanGate");
   serpUILivePowerNames[57] = "WalkingBerryBushes";
   serpUILiveBaseRadius[57] = 10.0;
   serpUILiveBaseCost[57] = 10.0;
   serpUILiveTextProto[57] = kbProtoUnitGetID("SerpUICarrier_Power_WalkingBerryBushes");
   serpUILivePowerNames[58] = "Goatunheim";
   serpUILiveBaseCost[58] = 40.0;
   serpUILiveTextProto[58] = kbProtoUnitGetID("SerpUICarrier_Power_Goatunheim");
   serpUILivePowerNames[59] = "CeaseFire3Minutes";
   serpUILiveBaseDuration[59] = 180.0;
   serpUILiveTextProto[59] = kbProtoUnitGetID("SerpUICarrier_Power_CeaseFire3Minutes");
   serpUILivePowerNames[60] = "WalkingWoodsSingleTarget";
   serpUILiveTextProto[60] = kbProtoUnitGetID("SerpUICarrier_Power_WalkingWoodsSingleTarget");
   serpUILivePowerNames[61] = "CheatMeteor";
   serpUILiveBaseRadius[61] = 25.0;
   serpUILiveBaseDuration[61] = 7.0;
   serpUILiveTextProto[61] = kbProtoUnitGetID("SerpUICarrier_Power_CheatMeteor");
   serpUILivePowerNames[62] = "BlessingOfZeus";
   serpUILiveTextProto[62] = kbProtoUnitGetID("SerpUICarrier_Power_BlessingOfZeus");
   serpUILivePowerNames[63] = "LightningStormSPC";
   serpUILiveBaseRadius[63] = 45.0;
   serpUILiveBaseDuration[63] = 15.0;
   serpUILiveDamageProto[63] = kbProtoUnitGetID("LightningStrike");
   serpUILiveBaseDamage[255] = 100.0;
   serpUILiveTextProto[63] = kbProtoUnitGetID("SerpUICarrier_Power_LightningStormSPC");
}
void serpUILiveLoadCatalog64()
{
   serpUILivePowerNames[64] = "DeconstructWonder";
   serpUILiveTextProto[64] = kbProtoUnitGetID("SerpUICarrier_Power_DeconstructWonder");
   serpUILivePowerNames[65] = "SeedofGaia";
   serpUILiveTextProto[65] = kbProtoUnitGetID("SerpUICarrier_Power_SeedofGaia");
   serpUILivePowerNames[66] = "TempestSPC";
   serpUILiveBaseRadius[66] = 17.0;
   serpUILiveBaseDuration[66] = 4.0;
   serpUILiveBaseCost[66] = 200.0;
   serpUILiveDamageProto[66] = kbProtoUnitGetID("TempestStrike");
   serpUILiveBaseDamage[265] = 5.0;
   serpUILiveBaseDamage[267] = 5.0;
   serpUILiveTextProto[66] = kbProtoUnitGetID("SerpUICarrier_Power_TempestSPC");
   serpUILivePowerNames[67] = "WolfPack";
   serpUILiveBaseCost[67] = 60.0;
   serpUILiveTextProto[67] = kbProtoUnitGetID("SerpUICarrier_Power_WolfPack");
   serpUILivePowerNames[68] = "ShockwaveAbility";
   serpUILiveBaseRadius[68] = 5.0;
   serpUILiveBaseCost[68] = 15.0;
   serpUILiveTextProto[68] = kbProtoUnitGetID("SerpUICarrier_Power_ShockwaveAbility");
   serpUILivePowerNames[69] = "ExplosionWeakerSPC";
   serpUILiveBaseCost[69] = 100.0;
   serpUILiveTextProto[69] = kbProtoUnitGetID("SerpUICarrier_Power_ExplosionWeakerSPC");
   serpUILivePowerNames[70] = "FrostSPC";
   serpUILiveBaseRadius[70] = 3.0;
   serpUILiveBaseDuration[70] = 15.0;
   serpUILiveBaseCost[70] = 200.0;
   serpUILiveTextProto[70] = kbProtoUnitGetID("SerpUICarrier_Power_FrostSPC");
   serpUILivePowerNames[71] = "InfestationSPC";
   serpUILiveBaseCost[71] = 100.0;
   serpUILiveTextProto[71] = kbProtoUnitGetID("SerpUICarrier_Power_InfestationSPC");
   serpUILivePowerNames[72] = "WalkingWoodsSingleTargetHIDDEN";
   serpUILiveTextProto[72] = kbProtoUnitGetID("SerpUICarrier_Power_WalkingWoodsSingleTargetHIDDEN");
   serpUILivePowerNames[73] = "ForestFireHIDDEN";
   serpUILiveBaseDuration[73] = 30.0;
   serpUILiveBaseCost[73] = 125.0;
   serpUILiveDamageProto[73] = kbProtoUnitGetID("ForestFire");
   serpUILiveBaseDamage[295] = 0.6;
   serpUILiveTextProto[73] = kbProtoUnitGetID("SerpUICarrier_Power_ForestFireHIDDEN");
   serpUILivePowerNames[74] = "ImplodeSPC";
   serpUILiveBaseCost[74] = 350.0;
   serpUILiveTextProto[74] = kbProtoUnitGetID("SerpUICarrier_Power_ImplodeSPC");
   serpUILivePowerNames[75] = "ImplodeSPCShorter";
   serpUILiveBaseCost[75] = 350.0;
   serpUILiveTextProto[75] = kbProtoUnitGetID("SerpUICarrier_Power_ImplodeSPCShorter");
   serpUILivePowerNames[76] = "BlazingPrairieSPC";
   serpUILiveBaseCost[76] = 60.0;
   serpUILiveTextProto[76] = kbProtoUnitGetID("SerpUICarrier_Power_BlazingPrairieSPC");
   serpUILivePowerNames[77] = "CurseOfRaCheat";
   serpUILiveBaseDuration[77] = 25.0;
   serpUILiveBaseCost[77] = 350.0;
   serpUILiveTextProto[77] = kbProtoUnitGetID("SerpUICarrier_Power_CurseOfRaCheat");
   serpUILivePowerNames[78] = "AOTGMeteor";
   serpUILiveBaseRadius[78] = 25.0;
   serpUILiveBaseDuration[78] = 7.0;
   serpUILiveTextProto[78] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGMeteor");
   serpUILivePowerNames[79] = "AOTGBolt";
   serpUILiveDamageProto[79] = kbProtoUnitGetID("BoltStrike");
   serpUILiveBaseDamage[319] = 10000.0;
   serpUILiveTextProto[79] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGBolt");
}
void serpUILiveLoadCatalog80()
{
   serpUILivePowerNames[80] = "AOTGFrost";
   serpUILiveBaseRadius[80] = 10.0;
   serpUILiveBaseDuration[80] = 10.0;
   serpUILiveTextProto[80] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGFrost");
   serpUILivePowerNames[81] = "AOTGFimbulwinter";
   serpUILiveBaseDuration[81] = 36.0;
   serpUILiveTextProto[81] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGFimbulwinter");
   serpUILivePowerNames[82] = "AOTGForestFire";
   serpUILiveBaseDuration[82] = 15.0;
   serpUILiveDamageProto[82] = kbProtoUnitGetID("ForestFire");
   serpUILiveBaseDamage[331] = 0.6;
   serpUILiveTextProto[82] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGForestFire");
   serpUILivePowerNames[83] = "AOTGGaiaForest";
   serpUILiveBaseRadius[83] = 20.0;
   serpUILiveTextProto[83] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGGaiaForest");
   serpUILivePowerNames[84] = "GauntletChaosMeteor";
   serpUILiveBaseRadius[84] = 25.0;
   serpUILiveBaseDuration[84] = 15.0;
   serpUILiveBaseCost[84] = 350.0;
   serpUILiveTextProto[84] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosMeteor");
   serpUILivePowerNames[85] = "GauntletChaosTornado";
   serpUILiveBaseDuration[85] = 20.0;
   serpUILiveBaseCost[85] = 350.0;
   serpUILiveTextProto[85] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosTornado");
   serpUILivePowerNames[86] = "GauntletChaosEarthquake";
   serpUILiveBaseRadius[86] = 35.0;
   serpUILiveBaseDuration[86] = 12.0;
   serpUILiveBaseCost[86] = 350.0;
   serpUILiveTextProto[86] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosEarthquake");
   serpUILivePowerNames[87] = "GauntletChaosThunderBurst";
   serpUILiveBaseRadius[87] = 20.0;
   serpUILiveBaseDuration[87] = 15.0;
   serpUILiveBaseCost[87] = 200.0;
   serpUILiveTextProto[87] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosThunderBurst");
   serpUILivePowerNames[88] = "GauntletChaosNidhogg";
   serpUILiveBaseCost[88] = 350.0;
   serpUILiveTextProto[88] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosNidhogg");
   serpUILivePowerNames[89] = "GauntletChaosLightningStorm";
   serpUILiveBaseRadius[89] = 40.0;
   serpUILiveBaseDuration[89] = 15.0;
   serpUILiveBaseCost[89] = 350.0;
   serpUILiveTextProto[89] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosLightningStorm");
   serpUILivePowerNames[90] = "GauntletChaosSwampland";
   serpUILiveBaseRadius[90] = 18.0;
   serpUILiveBaseDuration[90] = 30.0;
   serpUILiveBaseCost[90] = 100.0;
   serpUILiveTextProto[90] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosSwampland");
   serpUILivePowerNames[91] = "GauntletChaosPestilence";
   serpUILiveBaseRadius[91] = 50.0;
   serpUILiveBaseDuration[91] = 25.0;
   serpUILiveBaseCost[91] = 50.0;
   serpUILiveTextProto[91] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosPestilence");
   serpUILivePowerNames[92] = "FavorStashFortifiedPerimeter";
   serpUILiveBaseCost[92] = 50.0;
   serpUILiveTextProto[92] = kbProtoUnitGetID("SerpUICarrier_Power_FavorStashFortifiedPerimeter");
   serpUILivePowerNames[93] = "GauntletChaosEclipse";
   serpUILiveBaseDuration[93] = 30.0;
   serpUILiveBaseCost[93] = 90.0;
   serpUILiveTextProto[93] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosEclipse");
   serpUILivePowerNames[94] = "GauntletChaosCeaseFire";
   serpUILiveBaseDuration[94] = 15.0;
   serpUILiveBaseCost[94] = 75.0;
   serpUILiveTextProto[94] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosCeaseFire");
   serpUILivePowerNames[95] = "ThePeachBlossomSpring";
   serpUILiveBaseCost[95] = 100.0;
   serpUILiveTextProto[95] = kbProtoUnitGetID("SerpUICarrier_Power_ThePeachBlossomSpring");
}
void serpUILiveLoadCatalog96()
{
   serpUILivePowerNames[96] = "Creation";
   serpUILiveBaseDuration[96] = 120.0;
   serpUILiveBaseCost[96] = 75.0;
   serpUILiveTextProto[96] = kbProtoUnitGetID("SerpUICarrier_Power_Creation");
   serpUILivePowerNames[97] = "ProsperousSeeds";
   serpUILiveBaseRadius[97] = 15.0;
   serpUILiveBaseCost[97] = 5.0;
   serpUILiveTextProto[97] = kbProtoUnitGetID("SerpUICarrier_Power_ProsperousSeeds");
   serpUILivePowerNames[98] = "LightningWeapons";
   serpUILiveBaseDuration[98] = 15.0;
   serpUILiveBaseCost[98] = 75.0;
   serpUILiveTextProto[98] = kbProtoUnitGetID("SerpUICarrier_Power_LightningWeapons");
   serpUILivePowerNames[99] = "EarthWall";
   serpUILiveBaseRadius[99] = 40.0;
   serpUILiveBaseCost[99] = 75.0;
   serpUILiveTextProto[99] = kbProtoUnitGetID("SerpUICarrier_Power_EarthWall");
   serpUILivePowerNames[100] = "Vanish";
   serpUILiveBaseRadius[100] = 20.0;
   serpUILiveBaseDuration[100] = 30.0;
   serpUILiveBaseCost[100] = 60.0;
   serpUILiveTextProto[100] = kbProtoUnitGetID("SerpUICarrier_Power_Vanish");
   serpUILivePowerNames[101] = "ForestProtection";
   serpUILiveBaseRadius[101] = 30.0;
   serpUILiveBaseCost[101] = 125.0;
   serpUILiveTextProto[101] = kbProtoUnitGetID("SerpUICarrier_Power_ForestProtection");
   serpUILivePowerNames[102] = "DroughtLand";
   serpUILiveBaseRadius[102] = 30.0;
   serpUILiveBaseDuration[102] = 60.0;
   serpUILiveBaseCost[102] = 125.0;
   serpUILiveTextProto[102] = kbProtoUnitGetID("SerpUICarrier_Power_DroughtLand");
   serpUILivePowerNames[103] = "VenomBeast";
   serpUILiveBaseDuration[103] = 27.5;
   serpUILiveBaseCost[103] = 150.0;
   serpUILiveTextProto[103] = kbProtoUnitGetID("SerpUICarrier_Power_VenomBeast");
   serpUILivePowerNames[104] = "GreatFlood";
   serpUILiveBaseDuration[104] = 10.0;
   serpUILiveBaseCost[104] = 350.0;
   serpUILiveTextProto[104] = kbProtoUnitGetID("SerpUICarrier_Power_GreatFlood");
   serpUILivePowerNames[105] = "BlazingPrairie";
   serpUILiveBaseRadius[105] = 25.0;
   serpUILiveBaseDuration[105] = 16.0;
   serpUILiveBaseCost[105] = 350.0;
   serpUILiveDamageProto[105] = kbProtoUnitGetID("BlazingPrairieStrike");
   serpUILiveBaseDamage[423] = 10.0;
   serpUILiveTextProto[105] = kbProtoUnitGetID("SerpUICarrier_Power_BlazingPrairie");
   serpUILivePowerNames[106] = "YinglongsWrath";
   serpUILiveBaseCost[106] = 350.0;
   serpUILiveTextProto[106] = kbProtoUnitGetID("SerpUICarrier_Power_YinglongsWrath");
   serpUILivePowerNames[107] = "GreatFloodSPC";
   serpUILiveBaseDuration[107] = 14.5;
   serpUILiveTextProto[107] = kbProtoUnitGetID("SerpUICarrier_Power_GreatFloodSPC");
   serpUILivePowerNames[108] = "RepairPillarSPC";
   serpUILiveBaseRadius[108] = 5.0;
   serpUILiveBaseDuration[108] = 20.0;
   serpUILiveTextProto[108] = kbProtoUnitGetID("SerpUICarrier_Power_RepairPillarSPC");
   serpUILivePowerNames[109] = "Pandatopia";
   serpUILiveBaseCost[109] = 40.0;
   serpUILiveTextProto[109] = kbProtoUnitGetID("SerpUICarrier_Power_Pandatopia");
   serpUILivePowerNames[110] = "SolarShield";
   serpUILiveBaseDuration[110] = 10.0;
   serpUILiveBaseCost[110] = 10.0;
   serpUILiveTextProto[110] = kbProtoUnitGetID("SerpUICarrier_Power_SolarShield");
   serpUILivePowerNames[111] = "Kusanagi";
   serpUILiveBaseDuration[111] = 10.0;
   serpUILiveBaseCost[111] = 25.0;
   serpUILiveTextProto[111] = kbProtoUnitGetID("SerpUICarrier_Power_Kusanagi");
}
void serpUILiveLoadCatalog112()
{
   serpUILivePowerNames[112] = "NewMoon";
   serpUILiveBaseDuration[112] = 10.0;
   serpUILiveBaseCost[112] = 125.0;
   serpUILiveTextProto[112] = kbProtoUnitGetID("SerpUICarrier_Power_NewMoon");
   serpUILivePowerNames[113] = "ShrineOfTheHunt";
   serpUILiveBaseRadius[113] = 6.0;
   serpUILiveBaseCost[113] = 100.0;
   serpUILiveTextProto[113] = kbProtoUnitGetID("SerpUICarrier_Power_ShrineOfTheHunt");
   serpUILivePowerNames[114] = "Goshinboku";
   serpUILiveBaseCost[114] = 100.0;
   serpUILiveTextProto[114] = kbProtoUnitGetID("SerpUICarrier_Power_Goshinboku");
   serpUILivePowerNames[115] = "Swampland";
   serpUILiveBaseRadius[115] = 18.0;
   serpUILiveBaseDuration[115] = 25.0;
   serpUILiveBaseCost[115] = 100.0;
   serpUILiveTextProto[115] = kbProtoUnitGetID("SerpUICarrier_Power_Swampland");
   serpUILivePowerNames[116] = "Shogun";
   serpUILiveBaseRadius[116] = 2.0;
   serpUILiveBaseCost[116] = 100.0;
   serpUILiveTextProto[116] = kbProtoUnitGetID("SerpUICarrier_Power_Shogun");
   serpUILivePowerNames[117] = "SmitingGust";
   serpUILiveBaseCost[117] = 75.0;
   serpUILiveTextProto[117] = kbProtoUnitGetID("SerpUICarrier_Power_SmitingGust");
   serpUILivePowerNames[118] = "ThunderBurst";
   serpUILiveBaseRadius[118] = 20.0;
   serpUILiveBaseDuration[118] = 15.0;
   serpUILiveBaseCost[118] = 200.0;
   serpUILiveTextProto[118] = kbProtoUnitGetID("SerpUICarrier_Power_ThunderBurst");
   serpUILivePowerNames[119] = "SacredGate";
   serpUILiveBaseCost[119] = 300.0;
   serpUILiveTextProto[119] = kbProtoUnitGetID("SerpUICarrier_Power_SacredGate");
   serpUILivePowerNames[120] = "DragonTyphoon";
   serpUILiveBaseRadius[120] = 25.0;
   serpUILiveBaseDuration[120] = 12.0;
   serpUILiveBaseCost[120] = 350.0;
   serpUILiveTextProto[120] = kbProtoUnitGetID("SerpUICarrier_Power_DragonTyphoon");
   serpUILivePowerNames[121] = "DivineSlash";
   serpUILiveBaseDuration[121] = 10.0;
   serpUILiveBaseCost[121] = 350.0;
   serpUILiveDamageProto[121] = kbProtoUnitGetID("DivineSlashDamage");
   serpUILiveBaseDamage[484] = 200.0;
   serpUILiveBaseDamage[487] = 200.0;
   serpUILiveTextProto[121] = kbProtoUnitGetID("SerpUICarrier_Power_DivineSlash");
   serpUILivePowerNames[122] = "AmeNoUkihashi";
   serpUILiveTextProto[122] = kbProtoUnitGetID("SerpUICarrier_Power_AmeNoUkihashi");
   serpUILivePowerNames[123] = "HachimansBlessing";
   serpUILiveBaseRadius[123] = 2.0;
   serpUILiveBaseCost[123] = 100.0;
   serpUILiveTextProto[123] = kbProtoUnitGetID("SerpUICarrier_Power_HachimansBlessing");
   serpUILivePowerNames[124] = "BloodPact";
   serpUILiveBaseDuration[124] = 30.0;
   serpUILiveBaseCost[124] = 40.0;
   serpUILiveTextProto[124] = kbProtoUnitGetID("SerpUICarrier_Power_BloodPact");
   serpUILivePowerNames[125] = "Tailwind";
   serpUILiveBaseRadius[125] = 20.0;
   serpUILiveBaseDuration[125] = 15.0;
   serpUILiveBaseCost[125] = 50.0;
   serpUILiveTextProto[125] = kbProtoUnitGetID("SerpUICarrier_Power_Tailwind");
   serpUILivePowerNames[126] = "ObsidianMirror";
   serpUILiveBaseCost[126] = 1.0;
   serpUILiveTextProto[126] = kbProtoUnitGetID("SerpUICarrier_Power_ObsidianMirror");
   serpUILivePowerNames[127] = "Lullaby";
   serpUILiveBaseRadius[127] = 10.0;
   serpUILiveBaseDuration[127] = 10.0;
   serpUILiveBaseCost[127] = 125.0;
   serpUILiveTextProto[127] = kbProtoUnitGetID("SerpUICarrier_Power_Lullaby");
}
void serpUILiveLoadCatalog128()
{
   serpUILivePowerNames[128] = "Infestation";
   serpUILiveBaseCost[128] = 100.0;
   serpUILiveTextProto[128] = kbProtoUnitGetID("SerpUICarrier_Power_Infestation");
   serpUILivePowerNames[129] = "AgaveBloom";
   serpUILiveBaseCost[129] = 150.0;
   serpUILiveTextProto[129] = kbProtoUnitGetID("SerpUICarrier_Power_AgaveBloom");
   serpUILivePowerNames[130] = "EarthMonster";
   serpUILiveBaseRadius[130] = 25.0;
   serpUILiveBaseDuration[130] = 22.5;
   serpUILiveBaseCost[130] = 150.0;
   serpUILiveTextProto[130] = kbProtoUnitGetID("SerpUICarrier_Power_EarthMonster");
   serpUILivePowerNames[131] = "Starfall";
   serpUILiveBaseRadius[131] = 17.0;
   serpUILiveBaseDuration[131] = 16.0;
   serpUILiveBaseCost[131] = 200.0;
   serpUILiveDamageProto[131] = kbProtoUnitGetID("StarfallStrikeSmall");
   serpUILiveBaseDamage[527] = 6.0;
   serpUILiveTextProto[131] = kbProtoUnitGetID("SerpUICarrier_Power_Starfall");
   serpUILivePowerNames[132] = "Purge";
   serpUILiveBaseRadius[132] = 20.0;
   serpUILiveBaseDuration[132] = 6.0;
   serpUILiveBaseCost[132] = 150.0;
   serpUILiveTextProto[132] = kbProtoUnitGetID("SerpUICarrier_Power_Purge");
   serpUILivePowerNames[133] = "CorruptedGround";
   serpUILiveBaseRadius[133] = 30.0;
   serpUILiveBaseDuration[133] = 20.0;
   serpUILiveBaseCost[133] = 350.0;
   serpUILiveTextProto[133] = kbProtoUnitGetID("SerpUICarrier_Power_CorruptedGround");
   serpUILivePowerNames[134] = "MonolithOfTlaloc";
   serpUILiveBaseRadius[134] = 4.0;
   serpUILiveBaseCost[134] = 350.0;
   serpUILiveTextProto[134] = kbProtoUnitGetID("SerpUICarrier_Power_MonolithOfTlaloc");
   serpUILivePowerNames[135] = "Volcano";
   serpUILiveBaseRadius[135] = 6.0;
   serpUILiveBaseDuration[135] = 20.0;
   serpUILiveBaseCost[135] = 350.0;
   serpUILiveTextProto[135] = kbProtoUnitGetID("SerpUICarrier_Power_Volcano");
   serpUILivePowerNames[136] = "AnimalSacrifice";
   serpUILiveBaseDuration[136] = 15.0;
   serpUILiveTextProto[136] = kbProtoUnitGetID("SerpUICarrier_Power_AnimalSacrifice");
   serpUILivePowerNames[137] = "Valor_Other_Serp";
   serpUILiveBaseRadius[137] = 0.1;
   serpUILiveBaseCost[137] = 1.0;
   serpUILiveTextProto[137] = kbProtoUnitGetID("SerpUICarrier_Power_Valor_Other_Serp");
}
void serpUILiveInit()
{
   const int playerCount = cNumberPlayersPlusNature;
   int cellCount = playerCount * cSerpUILivePowerCount;
   int damageCellCount = cSerpUILivePowerCount * cSerpUILiveDamageCount;
   int slotCellCount = playerCount * cSerpUILiveSlotCount;
   serpUILivePowerNames = new string(cSerpUILivePowerCount, "");
   serpUILivePowerIDs = new int(cSerpUILivePowerCount, -1);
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
   serpUILiveLoadLabels();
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

string serpUILiveReadDetails(int player = -1, int powerID = -1, int power = -1, int cell = -1)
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

   int observed = -1;
   if (cell >= 0)
   {
      observed = serpUILiveDuration[cell];
   }
   if (observed > 0)
   {
      tooltip = serpUILiveAppend(tooltip, serpUITextObserved + ": " + observed + " ms");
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

   // Keep the live readings separately for the save-based acceptance check.
   if (cell >= 0)
   {
      serpUILivePublished[cell] = tooltip;
   }
   int textProto = serpUILiveTextProto[power];
   if (textProto >= 0)
   {
      string baseDetails = kbProtoUnitGetLongRollover(player, textProto);
      if (baseDetails != "")
      {
         if (tooltip != "")
         {
            tooltip = tooltip + "\n";
         }
         tooltip = serpUILiveAppend(tooltip, serpUITextBaseHeader + "\n" + baseDetails);
      }
   }
   return(tooltip);
}

void serpUILiveShowSlot(int slot = 0, string text = "")
{
   // These prompt IDs and the off-map positions are SerpUI's HUD transport.
   string id = "SerpUI.GodPowerSlot." + slot;
   if (text == "")
   {
      trWorldSpacePromptHide(id);
      return;
   }
   float markerX = cSerpUILivePromptSlotX - slot;
   trWorldSpacePromptArea(id, vector(markerX, 0, cSerpUILivePromptMarkerZ), text, vector(0, 0, 0), false);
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
   int localPlayer = trCurrentPlayer();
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
            }
            if (cell >= 0)
            {
               serpUILivePublished[cell] = "";
            }
         }
         if (cell < 0)
         {
            if (player == localPlayer && (changed || publish))
            {
               serpUILiveShowSlot(slot);
            }
            continue;
         }
         int power = serpUILiveIndexByID[powerID];
         if (serpUILiveBaseDuration[power] > 0.0)
         {
            serpUILiveSampleDuration(player, powerID, cell, now);
         }
         if (publish || changed)
         {
            string details = serpUILiveReadDetails(player, powerID, power, cell);
            if (player == localPlayer)
            {
               // Republishing also rebuilds the HUD prompts after a save is loaded.
               serpUILiveShowSlot(slot, details);
            }
         }
      }
   }
}
const int cSerpUIStatueSlots = 24;
const float cSerpUIStatueSlotX = -22000.0;
const float cSerpUIStatueMarkerZ = -21999.0;
const string cSerpUIStatueProto = "StatueAnyPower_Archaic_Serp";
int[] serpUIStatuePageIDs = default;
int[] serpUIStatuePowerIDs = default;
string[] serpUIStatueVisibleText = default;
int serpUIStatueLastPage = -1;
int serpUIStatueNextSample = 0;
int serpUIStatueNextRefresh = 0;
bool serpUIStatueInitialized = false;

const int cSerpUIStatuePageCount = 8;
void serpUIStatueLoadCatalog()
{
   serpUIStatuePageIDs[0] = kbTechGetID("SerpAnyPowerPage_ArchaicMain");
   serpUIStatuePowerIDs[3] = kbGodPowerGetID("Lure");
   serpUIStatuePowerIDs[9] = kbGodPowerGetID("Sentinel");
   serpUIStatuePowerIDs[15] = kbGodPowerGetID("Bolt");
   serpUIStatuePowerIDs[1] = kbGodPowerGetID("Rain");
   serpUIStatuePowerIDs[7] = kbGodPowerGetID("Prosperity");
   serpUIStatuePowerIDs[13] = kbGodPowerGetID("Vision");
   serpUIStatuePowerIDs[2] = kbGodPowerGetID("DwarvenMine");
   serpUIStatuePowerIDs[8] = kbGodPowerGetID("GreatHunt");
   serpUIStatuePowerIDs[14] = kbGodPowerGetID("Spy");
   serpUIStatuePowerIDs[20] = kbGodPowerGetID("Gullinbursti");
   serpUIStatuePowerIDs[0] = kbGodPowerGetID("Deconstruction");
   serpUIStatuePowerIDs[6] = kbGodPowerGetID("Shockwave");
   serpUIStatuePowerIDs[12] = kbGodPowerGetID("GaiaForest");
   serpUIStatuePowerIDs[4] = kbGodPowerGetID("ThePeachBlossomSpring");
   serpUIStatuePowerIDs[10] = kbGodPowerGetID("Creation");
   serpUIStatuePowerIDs[16] = kbGodPowerGetID("ProsperousSeeds");
   serpUIStatuePowerIDs[5] = kbGodPowerGetID("SolarShield");
   serpUIStatuePowerIDs[11] = kbGodPowerGetID("Kusanagi");
   serpUIStatuePowerIDs[17] = kbGodPowerGetID("NewMoon");
   serpUIStatuePowerIDs[21] = kbGodPowerGetID("Wither");
   serpUIStatuePageIDs[1] = kbTechGetID("SerpAnyPowerPage_ArchaicMore");
   serpUIStatuePowerIDs[24] = kbGodPowerGetID("BloodPact");
   serpUIStatuePowerIDs[30] = kbGodPowerGetID("ObsidianMirror");
   serpUIStatuePowerIDs[36] = kbGodPowerGetID("Tailwind");
   serpUIStatuePageIDs[2] = kbTechGetID("SerpAnyPowerPage_ClassicMain");
   serpUIStatuePowerIDs[51] = kbGodPowerGetID("Restoration");
   serpUIStatuePowerIDs[57] = kbGodPowerGetID("CeaseFire");
   serpUIStatuePowerIDs[63] = kbGodPowerGetID("Pestilence");
   serpUIStatuePowerIDs[49] = kbGodPowerGetID("PlagueOfSerpents");
   serpUIStatuePowerIDs[55] = kbGodPowerGetID("Eclipse");
   serpUIStatuePowerIDs[61] = kbGodPowerGetID("ShiftingSands");
   serpUIStatuePowerIDs[50] = kbGodPowerGetID("ForestFire");
   serpUIStatuePowerIDs[56] = kbGodPowerGetID("HealingSpring");
   serpUIStatuePowerIDs[62] = kbGodPowerGetID("Undermine");
   serpUIStatuePowerIDs[68] = kbGodPowerGetID("AsgardianBastion");
   serpUIStatuePowerIDs[48] = kbGodPowerGetID("Valor");
   serpUIStatuePowerIDs[54] = kbGodPowerGetID("Carnivora");
   serpUIStatuePowerIDs[60] = kbGodPowerGetID("SpiderLair");
   serpUIStatuePowerIDs[52] = kbGodPowerGetID("LightningWeapons");
   serpUIStatuePowerIDs[58] = kbGodPowerGetID("EarthWall");
   serpUIStatuePowerIDs[64] = kbGodPowerGetID("Vanish");
   serpUIStatuePowerIDs[53] = kbGodPowerGetID("ShrineOfTheHunt");
   serpUIStatuePowerIDs[59] = kbGodPowerGetID("Goshinboku");
   serpUIStatuePowerIDs[65] = kbGodPowerGetID("Swampland");
   serpUIStatuePowerIDs[69] = kbGodPowerGetID("ArcadianMeadow");
   serpUIStatuePageIDs[3] = kbTechGetID("SerpAnyPowerPage_ClassicMore");
   serpUIStatuePowerIDs[72] = kbGodPowerGetID("Lullaby");
   serpUIStatuePowerIDs[78] = kbGodPowerGetID("AgaveBloom");
   serpUIStatuePowerIDs[84] = kbGodPowerGetID("Infestation");
   serpUIStatuePageIDs[4] = kbTechGetID("SerpAnyPowerPage_HeroicMain");
   serpUIStatuePowerIDs[99] = kbGodPowerGetID("Bronze");
   serpUIStatuePowerIDs[105] = kbGodPowerGetID("UnderworldPassage");
   serpUIStatuePowerIDs[111] = kbGodPowerGetID("Curse");
   serpUIStatuePowerIDs[97] = kbGodPowerGetID("Citadel");
   serpUIStatuePowerIDs[103] = kbGodPowerGetID("LocustSwarm");
   serpUIStatuePowerIDs[109] = kbGodPowerGetID("Ancestors");
   serpUIStatuePowerIDs[98] = kbGodPowerGetID("FlamingWeapons");
   serpUIStatuePowerIDs[104] = kbGodPowerGetID("Frost");
   serpUIStatuePowerIDs[110] = kbGodPowerGetID("WalkingWoods");
   serpUIStatuePowerIDs[116] = kbGodPowerGetID("Tempest");
   serpUIStatuePowerIDs[96] = kbGodPowerGetID("Chaos");
   serpUIStatuePowerIDs[102] = kbGodPowerGetID("HesperidesTree");
   serpUIStatuePowerIDs[108] = kbGodPowerGetID("Traitor");
   serpUIStatuePowerIDs[100] = kbGodPowerGetID("ForestProtection");
   serpUIStatuePowerIDs[106] = kbGodPowerGetID("DroughtLand");
   serpUIStatuePowerIDs[112] = kbGodPowerGetID("VenomBeast");
   serpUIStatuePowerIDs[101] = kbGodPowerGetID("Shogun");
   serpUIStatuePowerIDs[107] = kbGodPowerGetID("SmitingGust");
   serpUIStatuePowerIDs[113] = kbGodPowerGetID("ThunderBurst");
   serpUIStatuePowerIDs[117] = kbGodPowerGetID("CommunalHearth");
   serpUIStatuePageIDs[5] = kbTechGetID("SerpAnyPowerPage_HeroicMore");
   serpUIStatuePowerIDs[120] = kbGodPowerGetID("Purge");
   serpUIStatuePowerIDs[126] = kbGodPowerGetID("EarthMonster");
   serpUIStatuePowerIDs[132] = kbGodPowerGetID("Starfall");
   serpUIStatuePageIDs[6] = kbTechGetID("SerpAnyPowerPage_MythicMain");
   serpUIStatuePowerIDs[147] = kbGodPowerGetID("PlentyVault");
   serpUIStatuePowerIDs[153] = kbGodPowerGetID("LightningStorm");
   serpUIStatuePowerIDs[159] = kbGodPowerGetID("Earthquake");
   serpUIStatuePowerIDs[145] = kbGodPowerGetID("SonOfOsiris");
   serpUIStatuePowerIDs[151] = kbGodPowerGetID("Tornado");
   serpUIStatuePowerIDs[157] = kbGodPowerGetID("Meteor");
   serpUIStatuePowerIDs[146] = kbGodPowerGetID("Nidhogg");
   serpUIStatuePowerIDs[152] = kbGodPowerGetID("Ragnarok");
   serpUIStatuePowerIDs[158] = kbGodPowerGetID("Fimbulwinter");
   serpUIStatuePowerIDs[164] = kbGodPowerGetID("Inferno");
   serpUIStatuePowerIDs[144] = kbGodPowerGetID("TartarianGate");
   serpUIStatuePowerIDs[150] = kbGodPowerGetID("Vortex");
   serpUIStatuePowerIDs[156] = kbGodPowerGetID("Implode");
   serpUIStatuePowerIDs[148] = kbGodPowerGetID("GreatFlood");
   serpUIStatuePowerIDs[154] = kbGodPowerGetID("YinglongsWrath");
   serpUIStatuePowerIDs[160] = kbGodPowerGetID("BlazingPrairie");
   serpUIStatuePowerIDs[149] = kbGodPowerGetID("SacredGate");
   serpUIStatuePowerIDs[155] = kbGodPowerGetID("DragonTyphoon");
   serpUIStatuePowerIDs[161] = kbGodPowerGetID("DivineSlash");
   serpUIStatuePowerIDs[165] = kbGodPowerGetID("UnderworldInvasion");
   serpUIStatuePageIDs[7] = kbTechGetID("SerpAnyPowerPage_MythicMore");
   serpUIStatuePowerIDs[168] = kbGodPowerGetID("Volcano");
   serpUIStatuePowerIDs[174] = kbGodPowerGetID("MonolithOfTlaloc");
   serpUIStatuePowerIDs[180] = kbGodPowerGetID("CorruptedGround");
}

int serpUIStatueVisiblePage(int player = -1)
{
   if (player <= 0 || trUnitTypeIsSelected(cSerpUIStatueProto, false) == false)
   {
      return(-1);
   }
   int page = -1;
   for (int i = 0; i < cSerpUIStatuePageCount; i++)
   {
      if (serpUIStatuePageIDs[i] >= 0 && trTechStatusCheck(player, serpUIStatuePageIDs[i], cTechStatusObtainable))
      {
         if (page >= 0)
         {
            return(-1);
         }
         page = i;
      }
   }
   return(page);
}

rule serpUIStatueRefresh
active
highFrequency
{
   if (serpUILiveInitialized == false)
   {
      return;
   }
   if (serpUIStatueInitialized == false)
   {
      if (cSerpUIStatuePageCount == 0 || kbProtoUnitGetID(cSerpUIStatueProto) < 0 ||
          kbTechGetID("SerpAnyPowerPage_ArchaicMain") < 0)
      {
         xsDisableSelf();
         return;
      }
      serpUIStatuePageIDs = new int(cSerpUIStatuePageCount, -1);
      serpUIStatuePowerIDs = new int(cSerpUIStatuePageCount * cSerpUIStatueSlots, -1);
      serpUIStatueVisibleText = new string(cSerpUIStatueSlots, "");
      serpUIStatueLoadCatalog();
      serpUIStatueInitialized = true;
   }

   int now = xsGetTimeMS();
   if (now < serpUIStatueNextSample)
   {
      return;
   }
   serpUIStatueNextSample = now + 100;
   int player = trCurrentPlayer();
   int page = serpUIStatueVisiblePage(player);
   if (page == serpUIStatueLastPage && (page < 0 || now < serpUIStatueNextRefresh))
   {
      return;
   }
   serpUIStatueLastPage = page;
   serpUIStatueNextRefresh = now + 1000;

   int valor = kbGodPowerGetID("Valor");
   for (int slot = 0; slot < cSerpUIStatueSlots; slot++)
   {
      string text = "";
      if (page >= 0)
      {
         int powerID = serpUIStatuePowerIDs[page * cSerpUIStatueSlots + slot];
         bool otherValor = powerID >= 0 && powerID == valor && kbCultureGetName(kbPlayerGetCulture(player)) != "Atlantean";
         if (otherValor)
         {
            powerID = kbGodPowerGetID("Valor_Other_Serp");
         }
         int index = serpUILiveIndex(powerID);
         if (index >= 0)
         {
            text = serpUILiveReadDetails(player, powerID, index);
            if (otherValor)
            {
               text = serpUILiveAppend(serpUITextStatueOtherValor, text);
            }
         }
      }
      if (serpUIStatueVisibleText[slot] == text)
      {
         continue;
      }
      string id = "SerpUI.StatuePower." + slot;
      if (text == "")
      {
         trWorldSpacePromptHide(id);
      }
      else
      {
         float x = cSerpUIStatueSlotX - slot;
         trWorldSpacePromptArea(id, vector(x, 0, cSerpUIStatueMarkerZ), text, vector(0, 0, 0), false);
      }
      serpUIStatueVisibleText[slot] = text;
   }
}

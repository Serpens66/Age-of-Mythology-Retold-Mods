// Retold 100.19.18883.0, Steam 26901076.
const int cSerpUILivePowerCount = 138;
const string cSerpUILiveBoltStrike = "BoltStrike";
string serpUITextBaseSuffix = " (base value)";
string serpUITextDecimalSeparator = ".";
string serpUITextRadius = "Radius";
string serpUITextObserved = "<icon=\"(16)(resources/in_game/stat_time.png)\"> Last observed active time";
string serpUITextConfigured = "<icon=\"(16)(resources/in_game/stat_time.png)\"> Configured duration";
string serpUITextRecast = "<icon=\"(16)(resources/in_game/res_favor.png)\"> First recast cost";
string serpUITextFavor = " favor";
string serpUITextStatueOtherValor = "Non-Atlantean variant: improves the target's stats.";
string serpUITextDamageHack = "<icon=\"(16)(resources/in_game/stat_hack_dmg.png)\"> Hack damage per hit";
string serpUITextDamagePierce = "<icon=\"(16)(resources/in_game/stat_pierce_dmg.png)\"> Pierce damage per hit";
string serpUITextDamageCrush = "<icon=\"(16)(resources/in_game/stat_crush_dmg.png)\"> Crush damage per hit";
string serpUITextDamageDivine = "<icon=\"(16)(resources/in_game/stat_divine_dmg.png)\"> Divine damage per hit";
void serpUILiveLoadLabels()
{
   serpUITextBaseSuffix = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_BaseSuffix"));
   serpUITextDecimalSeparator = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_DecimalSeparator"));
   serpUITextRadius = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_Radius"));
   serpUITextObserved = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_Observed"));
   serpUITextConfigured = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_Configured"));
   serpUITextRecast = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_Recast"));
   serpUITextFavor = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_Favor"));
   serpUITextStatueOtherValor = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_StatueOtherValor"));
   serpUITextDamageHack = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_DamageHack"));
   serpUITextDamagePierce = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_DamagePierce"));
   serpUITextDamageCrush = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_DamageCrush"));
   serpUITextDamageDivine = kbProtoUnitGetLongRollover(1, kbProtoUnitGetID("SerpUICarrier_Label_DamageDivine"));
}
const int cSerpUILiveSpawnStatCount = 138;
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
int[] serpUILiveSpawnPrefix = default;
int[] serpUILiveSpawnTail = default;
int[] serpUILiveSpawnStart = default;
int[] serpUILiveSpawnProto = default;
int[] serpUILiveSpawnType = default;
float[] serpUILiveSpawnBase = default;
string[] serpUILiveSpawnUnit = default;
float[] serpUILiveBaseRadius = default;
float[] serpUILiveBaseDuration = default;
int[] serpUILiveHasPhases = default;
float[] serpUILiveBaseCost = default;
int[] serpUILiveDamageProto = default;
float[] serpUILiveBaseDamage = default;
int[] serpUILiveDamageTypes = default;
string[] serpUILiveDamageLabels = default;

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
   serpUILiveSpawnStart[0] = 0;
   serpUILivePowerNames[1] = "Sentinel";
   serpUILiveBaseCost[1] = 60.0;
   serpUILiveTextProto[1] = kbProtoUnitGetID("SerpUICarrier_Power_Sentinel");
   serpUILiveSpawnStart[1] = 0;
   serpUILiveSpawnPrefix[0] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_0");
   serpUILiveSpawnProto[0] = kbProtoUnitGetID("Sentinel");
   serpUILiveSpawnType[0] = cProtoStatMaxHP;
   serpUILiveSpawnBase[0] = 250.0;
   serpUILiveSpawnPrefix[1] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_1");
   serpUILiveSpawnProto[1] = kbProtoUnitGetID("Sentinel");
   serpUILiveSpawnType[1] = cProtoStatLOS;
   serpUILiveSpawnBase[1] = 26.0;
   serpUILiveSpawnUnit[1] = " m";
   serpUILivePowerNames[2] = "Lure";
   serpUILiveBaseCost[2] = 20.0;
   serpUILiveTextProto[2] = kbProtoUnitGetID("SerpUICarrier_Power_Lure");
   serpUILiveSpawnStart[2] = 2;
   serpUILiveSpawnPrefix[2] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_2");
   serpUILiveSpawnProto[2] = kbProtoUnitGetID("Lure");
   serpUILiveSpawnType[2] = cProtoStatMaxHP;
   serpUILiveSpawnBase[2] = 400.0;
   serpUILiveSpawnPrefix[3] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_3");
   serpUILiveSpawnProto[3] = kbProtoUnitGetID("Lure");
   serpUILiveSpawnType[3] = cProtoStatLOS;
   serpUILiveSpawnBase[3] = 15.0;
   serpUILiveSpawnUnit[3] = " m";
   serpUILiveSpawnPrefix[4] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_4");
   serpUILiveSpawnProto[4] = kbProtoUnitGetID("Chicken");
   serpUILiveSpawnType[4] = cProtoStatMaxHP;
   serpUILiveSpawnBase[4] = 4.0;
   serpUILiveSpawnPrefix[5] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_5");
   serpUILiveSpawnProto[5] = kbProtoUnitGetID("Chicken");
   serpUILiveSpawnType[5] = cProtoStatLOS;
   serpUILiveSpawnBase[5] = 10.0;
   serpUILiveSpawnUnit[5] = " m";
   serpUILivePowerNames[3] = "Restoration";
   serpUILiveBaseRadius[3] = 25.0;
   serpUILiveBaseDuration[3] = 6.0;
   serpUILiveBaseCost[3] = 125.0;
   serpUILiveTextProto[3] = kbProtoUnitGetID("SerpUICarrier_Power_Restoration");
   serpUILiveSpawnStart[3] = 6;
   serpUILivePowerNames[4] = "CeaseFire";
   serpUILiveBaseDuration[4] = 30.0;
   serpUILiveBaseCost[4] = 75.0;
   serpUILiveTextProto[4] = kbProtoUnitGetID("SerpUICarrier_Power_CeaseFire");
   serpUILiveSpawnStart[4] = 6;
   serpUILivePowerNames[5] = "Pestilence";
   serpUILiveBaseRadius[5] = 50.0;
   serpUILiveBaseDuration[5] = 60.0;
   serpUILiveBaseCost[5] = 50.0;
   serpUILiveTextProto[5] = kbProtoUnitGetID("SerpUICarrier_Power_Pestilence");
   serpUILiveSpawnStart[5] = 6;
   serpUILivePowerNames[6] = "UnderworldInvasion";
   serpUILiveBaseDuration[6] = 180.0;
   serpUILiveBaseCost[6] = 350.0;
   serpUILiveTextProto[6] = kbProtoUnitGetID("SerpUICarrier_Power_UnderworldInvasion");
   serpUILiveSpawnStart[6] = 6;
   serpUILivePowerNames[7] = "Bronze";
   serpUILiveBaseRadius[7] = 30.0;
   serpUILiveBaseDuration[7] = 40.0;
   serpUILiveBaseCost[7] = 150.0;
   serpUILiveTextProto[7] = kbProtoUnitGetID("SerpUICarrier_Power_Bronze");
   serpUILiveSpawnStart[7] = 6;
}
void serpUILiveLoadCatalog8()
{
   serpUILivePowerNames[8] = "Curse";
   serpUILiveBaseRadius[8] = 20.0;
   serpUILiveBaseCost[8] = 125.0;
   serpUILiveTextProto[8] = kbProtoUnitGetID("SerpUICarrier_Power_Curse");
   serpUILiveSpawnStart[8] = 6;
   serpUILivePowerNames[9] = "UnderworldPassage";
   serpUILiveBaseCost[9] = 200.0;
   serpUILiveTextProto[9] = kbProtoUnitGetID("SerpUICarrier_Power_UnderworldPassage");
   serpUILiveSpawnStart[9] = 6;
   serpUILiveSpawnPrefix[6] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_6");
   serpUILiveSpawnProto[6] = kbProtoUnitGetID("UnderworldPassage");
   serpUILiveSpawnType[6] = cProtoStatMaxHP;
   serpUILiveSpawnBase[6] = 1800.0;
   serpUILiveSpawnPrefix[7] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_7");
   serpUILiveSpawnProto[7] = kbProtoUnitGetID("UnderworldPassage");
   serpUILiveSpawnType[7] = cProtoStatLOS;
   serpUILiveSpawnBase[7] = 18.0;
   serpUILiveSpawnUnit[7] = " m";
   serpUILivePowerNames[10] = "PlentyVault";
   serpUILiveBaseCost[10] = 300.0;
   serpUILiveTextProto[10] = kbProtoUnitGetID("SerpUICarrier_Power_PlentyVault");
   serpUILiveSpawnStart[10] = 8;
   serpUILiveSpawnPrefix[8] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_8");
   serpUILiveSpawnProto[8] = kbProtoUnitGetID("PlentyVault");
   serpUILiveSpawnType[8] = cProtoStatLOS;
   serpUILiveSpawnBase[8] = 9.0;
   serpUILiveSpawnUnit[8] = " m";
   serpUILivePowerNames[11] = "LightningStorm";
   serpUILiveBaseRadius[11] = 40.0;
   serpUILiveHasPhases[11] = 1;
   serpUILiveBaseDuration[11] = 15.0;
   serpUILiveBaseCost[11] = 350.0;
   serpUILiveDamageProto[11] = kbProtoUnitGetID("LightningStrike");
   serpUILiveBaseDamage[47] = 100.0;
   serpUILiveTextProto[11] = kbProtoUnitGetID("SerpUICarrier_Power_LightningStorm");
   serpUILiveSpawnStart[11] = 9;
   serpUILivePowerNames[12] = "Earthquake";
   serpUILiveBaseRadius[12] = 35.0;
   serpUILiveBaseDuration[12] = 12.0;
   serpUILiveBaseCost[12] = 350.0;
   serpUILiveDamageProto[12] = kbProtoUnitGetID("Earthquake");
   serpUILiveBaseDamage[50] = 55.0;
   serpUILiveTextProto[12] = kbProtoUnitGetID("SerpUICarrier_Power_Earthquake");
   serpUILiveSpawnStart[12] = 9;
   serpUILivePowerNames[13] = "Wither";
   serpUILiveBaseDuration[13] = 60.0;
   serpUILiveBaseCost[13] = 100.0;
   serpUILiveTextProto[13] = kbProtoUnitGetID("SerpUICarrier_Power_Wither");
   serpUILiveSpawnStart[13] = 9;
   serpUILivePowerNames[14] = "ArcadianMeadow";
   serpUILiveBaseRadius[14] = 25.0;
   serpUILiveBaseDuration[14] = 75.0;
   serpUILiveBaseCost[14] = 100.0;
   serpUILiveTextProto[14] = kbProtoUnitGetID("SerpUICarrier_Power_ArcadianMeadow");
   serpUILiveSpawnStart[14] = 9;
   serpUILivePowerNames[15] = "CommunalHearth";
   serpUILiveBaseCost[15] = 125.0;
   serpUILiveTextProto[15] = kbProtoUnitGetID("SerpUICarrier_Power_CommunalHearth");
   serpUILiveSpawnStart[15] = 9;
   serpUILiveSpawnPrefix[9] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_9");
   serpUILiveSpawnProto[9] = kbProtoUnitGetID("CommunalHearth");
   serpUILiveSpawnType[9] = cProtoStatMaxHP;
   serpUILiveSpawnBase[9] = 900.0;
   serpUILiveSpawnPrefix[10] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_10");
   serpUILiveSpawnProto[10] = kbProtoUnitGetID("CommunalHearth");
   serpUILiveSpawnType[10] = cProtoStatLOS;
   serpUILiveSpawnBase[10] = 24.0;
   serpUILiveSpawnUnit[10] = " m";
}
void serpUILiveLoadCatalog16()
{
   serpUILivePowerNames[16] = "Rain";
   serpUILiveBaseRadius[16] = 12.0;
   serpUILiveBaseDuration[16] = 50.0;
   serpUILiveBaseCost[16] = 30.0;
   serpUILiveTextProto[16] = kbProtoUnitGetID("SerpUICarrier_Power_Rain");
   serpUILiveSpawnStart[16] = 11;
   serpUILivePowerNames[17] = "Prosperity";
   serpUILiveBaseRadius[17] = 12.0;
   serpUILiveBaseDuration[17] = 75.0;
   serpUILiveBaseCost[17] = 60.0;
   serpUILiveTextProto[17] = kbProtoUnitGetID("SerpUICarrier_Power_Prosperity");
   serpUILiveSpawnStart[17] = 11;
   serpUILivePowerNames[18] = "Vision";
   serpUILiveBaseDuration[18] = 20.0;
   serpUILiveBaseCost[18] = 40.0;
   serpUILiveTextProto[18] = kbProtoUnitGetID("SerpUICarrier_Power_Vision");
   serpUILiveSpawnStart[18] = 11;
   serpUILiveSpawnPrefix[11] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_11");
   serpUILiveSpawnProto[11] = kbProtoUnitGetID("VisionRevealer");
   serpUILiveSpawnType[11] = cProtoStatLOS;
   serpUILiveSpawnBase[11] = 10.0;
   serpUILiveSpawnUnit[11] = " m";
   serpUILiveSpawnTail[18] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_Vision");
   serpUILivePowerNames[19] = "Eclipse";
   serpUILiveHasPhases[19] = 1;
   serpUILiveBaseDuration[19] = 49.0;
   serpUILiveBaseCost[19] = 90.0;
   serpUILiveTextProto[19] = kbProtoUnitGetID("SerpUICarrier_Power_Eclipse");
   serpUILiveSpawnStart[19] = 12;
   serpUILivePowerNames[20] = "ShiftingSands";
   serpUILiveBaseRadius[20] = 10.0;
   serpUILiveBaseCost[20] = 40.0;
   serpUILiveTextProto[20] = kbProtoUnitGetID("SerpUICarrier_Power_ShiftingSands");
   serpUILiveSpawnStart[20] = 12;
   serpUILivePowerNames[21] = "PlagueOfSerpents";
   serpUILiveBaseDuration[21] = 18.0;
   serpUILiveBaseCost[21] = 60.0;
   serpUILiveTextProto[21] = kbProtoUnitGetID("SerpUICarrier_Power_PlagueOfSerpents");
   serpUILiveSpawnStart[21] = 12;
   serpUILiveSpawnPrefix[12] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_12");
   serpUILiveSpawnProto[12] = kbProtoUnitGetID("Serpent");
   serpUILiveSpawnType[12] = cProtoStatMaxHP;
   serpUILiveSpawnBase[12] = 50.0;
   serpUILiveSpawnPrefix[13] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_13");
   serpUILiveSpawnProto[13] = kbProtoUnitGetID("Serpent");
   serpUILiveSpawnType[13] = cProtoStatLOS;
   serpUILiveSpawnBase[13] = 16.0;
   serpUILiveSpawnUnit[13] = " m";
   serpUILiveSpawnPrefix[14] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_14");
   serpUILiveSpawnProto[14] = kbProtoUnitGetID("Serpent");
   serpUILiveSpawnType[14] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[14] = 4.0;
   serpUILivePowerNames[22] = "LocustSwarm";
   serpUILiveBaseDuration[22] = 20.0;
   serpUILiveBaseCost[22] = 75.0;
   serpUILiveTextProto[22] = kbProtoUnitGetID("SerpUICarrier_Power_LocustSwarm");
   serpUILiveSpawnStart[22] = 15;
   serpUILiveSpawnPrefix[15] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_15");
   serpUILiveSpawnProto[15] = kbProtoUnitGetID("LocustSwarm");
   serpUILiveSpawnType[15] = cProtoStatLOS;
   serpUILiveSpawnBase[15] = 6.0;
   serpUILiveSpawnUnit[15] = " m";
   serpUILiveSpawnPrefix[16] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_16");
   serpUILiveSpawnProto[16] = kbProtoUnitGetID("LocustSwarm");
   serpUILiveSpawnType[16] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[16] = 3.0;
   serpUILivePowerNames[23] = "Ancestors";
   serpUILiveBaseDuration[23] = 55.0;
   serpUILiveBaseCost[23] = 100.0;
   serpUILiveTextProto[23] = kbProtoUnitGetID("SerpUICarrier_Power_Ancestors");
   serpUILiveSpawnStart[23] = 17;
   serpUILiveSpawnPrefix[17] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_17");
   serpUILiveSpawnProto[17] = kbProtoUnitGetID("Minion");
   serpUILiveSpawnType[17] = cProtoStatMaxHP;
   serpUILiveSpawnBase[17] = 140.0;
   serpUILiveSpawnPrefix[18] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_18");
   serpUILiveSpawnProto[18] = kbProtoUnitGetID("Minion");
   serpUILiveSpawnType[18] = cProtoStatLOS;
   serpUILiveSpawnBase[18] = 16.0;
   serpUILiveSpawnUnit[18] = " m";
   serpUILiveSpawnPrefix[19] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_19");
   serpUILiveSpawnProto[19] = kbProtoUnitGetID("Minion");
   serpUILiveSpawnType[19] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[19] = 60.0;
   serpUILiveSpawnUnit[19] = " s";
}
void serpUILiveLoadCatalog24()
{
   serpUILivePowerNames[24] = "Citadel";
   serpUILiveBaseRadius[24] = 3.0;
   serpUILiveBaseCost[24] = 150.0;
   serpUILiveTextProto[24] = kbProtoUnitGetID("SerpUICarrier_Power_Citadel");
   serpUILiveSpawnStart[24] = 20;
   serpUILivePowerNames[25] = "SonOfOsiris";
   serpUILiveBaseRadius[25] = 2.0;
   serpUILiveBaseCost[25] = 350.0;
   serpUILiveTextProto[25] = kbProtoUnitGetID("SerpUICarrier_Power_SonOfOsiris");
   serpUILiveSpawnStart[25] = 20;
   serpUILivePowerNames[26] = "Meteor";
   serpUILiveBaseRadius[26] = 25.0;
   serpUILiveHasPhases[26] = 1;
   serpUILiveBaseDuration[26] = 15.0;
   serpUILiveBaseCost[26] = 350.0;
   serpUILiveTextProto[26] = kbProtoUnitGetID("SerpUICarrier_Power_Meteor");
   serpUILiveSpawnStart[26] = 20;
   serpUILivePowerNames[27] = "Tornado";
   serpUILiveBaseDuration[27] = 20.0;
   serpUILiveBaseCost[27] = 350.0;
   serpUILiveTextProto[27] = kbProtoUnitGetID("SerpUICarrier_Power_Tornado");
   serpUILiveSpawnStart[27] = 20;
   serpUILiveSpawnPrefix[20] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_20");
   serpUILiveSpawnProto[20] = kbProtoUnitGetID("Tornado");
   serpUILiveSpawnType[20] = cProtoStatLOS;
   serpUILiveSpawnBase[20] = 25.0;
   serpUILiveSpawnUnit[20] = " m";
   serpUILiveSpawnPrefix[21] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_21");
   serpUILiveSpawnProto[21] = kbProtoUnitGetID("Tornado");
   serpUILiveSpawnType[21] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[21] = 5.0;
   serpUILivePowerNames[28] = "DwarvenMine";
   serpUILiveBaseCost[28] = 75.0;
   serpUILiveTextProto[28] = kbProtoUnitGetID("SerpUICarrier_Power_DwarvenMine");
   serpUILiveSpawnStart[28] = 22;
   serpUILiveSpawnPrefix[22] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_22");
   serpUILiveSpawnProto[22] = kbProtoUnitGetID("MineDwarvenLarge");
   serpUILiveSpawnType[22] = cProtoStatLOS;
   serpUILiveSpawnBase[22] = 18.0;
   serpUILiveSpawnUnit[22] = " m";
   serpUILivePowerNames[29] = "Spy";
   serpUILiveBaseCost[29] = 30.0;
   serpUILiveTextProto[29] = kbProtoUnitGetID("SerpUICarrier_Power_Spy");
   serpUILiveSpawnStart[29] = 23;
   serpUILiveSpawnPrefix[23] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_23");
   serpUILiveSpawnProto[23] = kbProtoUnitGetID("SpyEye");
   serpUILiveSpawnType[23] = cProtoStatLOS;
   serpUILiveSpawnBase[23] = 27.0;
   serpUILiveSpawnUnit[23] = " m";
   serpUILivePowerNames[30] = "GreatHunt";
   serpUILiveBaseRadius[30] = 10.0;
   serpUILiveBaseCost[30] = 25.0;
   serpUILiveTextProto[30] = kbProtoUnitGetID("SerpUICarrier_Power_GreatHunt");
   serpUILiveSpawnStart[30] = 24;
   serpUILiveSpawnPrefix[24] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_24");
   serpUILiveSpawnProto[24] = kbProtoUnitGetID("Elk");
   serpUILiveSpawnType[24] = cProtoStatMaxHP;
   serpUILiveSpawnBase[24] = 20.0;
   serpUILiveSpawnPrefix[25] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_25");
   serpUILiveSpawnProto[25] = kbProtoUnitGetID("Elk");
   serpUILiveSpawnType[25] = cProtoStatLOS;
   serpUILiveSpawnBase[25] = 16.0;
   serpUILiveSpawnUnit[25] = " m";
   serpUILivePowerNames[31] = "Gullinbursti";
   serpUILiveBaseRadius[31] = 25.0;
   serpUILiveBaseCost[31] = 300.0;
   serpUILiveTextProto[31] = kbProtoUnitGetID("SerpUICarrier_Power_Gullinbursti");
   serpUILiveSpawnStart[31] = 26;
   serpUILiveSpawnPrefix[26] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_26");
   serpUILiveSpawnProto[26] = kbProtoUnitGetID("GullinBurstiArchaic");
   serpUILiveSpawnType[26] = cProtoStatMaxHP;
   serpUILiveSpawnBase[26] = 350.0;
   serpUILiveSpawnPrefix[27] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_27");
   serpUILiveSpawnProto[27] = kbProtoUnitGetID("GullinBurstiArchaic");
   serpUILiveSpawnType[27] = cProtoStatLOS;
   serpUILiveSpawnBase[27] = 16.0;
   serpUILiveSpawnUnit[27] = " m";
   serpUILiveSpawnPrefix[28] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_28");
   serpUILiveSpawnProto[28] = kbProtoUnitGetID("GullinBurstiArchaic");
   serpUILiveSpawnType[28] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[28] = 40.0;
   serpUILiveSpawnUnit[28] = " s";
   serpUILiveSpawnPrefix[29] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_29");
   serpUILiveSpawnProto[29] = kbProtoUnitGetID("GullinBurstiClassical");
   serpUILiveSpawnType[29] = cProtoStatMaxHP;
   serpUILiveSpawnBase[29] = 400.0;
   serpUILiveSpawnPrefix[30] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_30");
   serpUILiveSpawnProto[30] = kbProtoUnitGetID("GullinBurstiClassical");
   serpUILiveSpawnType[30] = cProtoStatLOS;
   serpUILiveSpawnBase[30] = 16.0;
   serpUILiveSpawnUnit[30] = " m";
   serpUILiveSpawnPrefix[31] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_31");
   serpUILiveSpawnProto[31] = kbProtoUnitGetID("GullinBurstiClassical");
   serpUILiveSpawnType[31] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[31] = 40.0;
   serpUILiveSpawnUnit[31] = " s";
   serpUILiveSpawnPrefix[32] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_32");
   serpUILiveSpawnProto[32] = kbProtoUnitGetID("GullinBurstiHeroic");
   serpUILiveSpawnType[32] = cProtoStatMaxHP;
   serpUILiveSpawnBase[32] = 500.0;
   serpUILiveSpawnPrefix[33] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_33");
   serpUILiveSpawnProto[33] = kbProtoUnitGetID("GullinBurstiHeroic");
   serpUILiveSpawnType[33] = cProtoStatLOS;
   serpUILiveSpawnBase[33] = 16.0;
   serpUILiveSpawnUnit[33] = " m";
   serpUILiveSpawnPrefix[34] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_34");
   serpUILiveSpawnProto[34] = kbProtoUnitGetID("GullinBurstiHeroic");
   serpUILiveSpawnType[34] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[34] = 45.0;
   serpUILiveSpawnUnit[34] = " s";
   serpUILiveSpawnPrefix[35] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_35");
   serpUILiveSpawnProto[35] = kbProtoUnitGetID("GullinBurstiMythic");
   serpUILiveSpawnType[35] = cProtoStatMaxHP;
   serpUILiveSpawnBase[35] = 600.0;
   serpUILiveSpawnPrefix[36] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_36");
   serpUILiveSpawnProto[36] = kbProtoUnitGetID("GullinBurstiMythic");
   serpUILiveSpawnType[36] = cProtoStatLOS;
   serpUILiveSpawnBase[36] = 16.0;
   serpUILiveSpawnUnit[36] = " m";
   serpUILiveSpawnPrefix[37] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_37");
   serpUILiveSpawnProto[37] = kbProtoUnitGetID("GullinBurstiMythic");
   serpUILiveSpawnType[37] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[37] = 50.0;
   serpUILiveSpawnUnit[37] = " s";
}
void serpUILiveLoadCatalog32()
{
   serpUILivePowerNames[32] = "ForestFire";
   serpUILiveBaseDuration[32] = 30.0;
   serpUILiveBaseCost[32] = 125.0;
   serpUILiveDamageProto[32] = kbProtoUnitGetID("ForestFire");
   serpUILiveBaseDamage[131] = 0.6;
   serpUILiveTextProto[32] = kbProtoUnitGetID("SerpUICarrier_Power_ForestFire");
   serpUILiveSpawnStart[32] = 38;
   serpUILivePowerNames[33] = "HealingSpring";
   serpUILiveBaseCost[33] = 100.0;
   serpUILiveTextProto[33] = kbProtoUnitGetID("SerpUICarrier_Power_HealingSpring");
   serpUILiveSpawnStart[33] = 38;
   serpUILiveSpawnPrefix[38] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_38");
   serpUILiveSpawnProto[38] = kbProtoUnitGetID("HealingSpring");
   serpUILiveSpawnType[38] = cProtoStatMaxHP;
   serpUILiveSpawnBase[38] = 2000.0;
   serpUILiveSpawnPrefix[39] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_39");
   serpUILiveSpawnProto[39] = kbProtoUnitGetID("HealingSpring");
   serpUILiveSpawnType[39] = cProtoStatLOS;
   serpUILiveSpawnBase[39] = 5.0;
   serpUILiveSpawnUnit[39] = " m";
   serpUILivePowerNames[34] = "Undermine";
   serpUILiveBaseDuration[34] = 15.0;
   serpUILiveBaseCost[34] = 50.0;
   serpUILiveDamageProto[34] = kbProtoUnitGetID("UndermineDamage");
   serpUILiveBaseDamage[138] = 10.0;
   serpUILiveTextProto[34] = kbProtoUnitGetID("SerpUICarrier_Power_Undermine");
   serpUILiveSpawnStart[34] = 40;
   serpUILivePowerNames[35] = "AsgardianBastion";
   serpUILiveBaseCost[35] = 100.0;
   serpUILiveTextProto[35] = kbProtoUnitGetID("SerpUICarrier_Power_AsgardianBastion");
   serpUILiveSpawnStart[35] = 40;
   serpUILiveSpawnPrefix[40] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_40");
   serpUILiveSpawnProto[40] = kbProtoUnitGetID("AsgardianHillFort");
   serpUILiveSpawnType[40] = cProtoStatMaxHP;
   serpUILiveSpawnBase[40] = 2700.0;
   serpUILiveSpawnPrefix[41] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_41");
   serpUILiveSpawnProto[41] = kbProtoUnitGetID("AsgardianHillFort");
   serpUILiveSpawnType[41] = cProtoStatLOS;
   serpUILiveSpawnBase[41] = 26.0;
   serpUILiveSpawnUnit[41] = " m";
   serpUILivePowerNames[36] = "Frost";
   serpUILiveBaseRadius[36] = 23.0;
   serpUILiveBaseDuration[36] = 45.0;
   serpUILiveBaseCost[36] = 200.0;
   serpUILiveTextProto[36] = kbProtoUnitGetID("SerpUICarrier_Power_Frost");
   serpUILiveSpawnStart[36] = 42;
   serpUILivePowerNames[37] = "FlamingWeapons";
   serpUILiveBaseDuration[37] = 45.0;
   serpUILiveBaseCost[37] = 250.0;
   serpUILiveTextProto[37] = kbProtoUnitGetID("SerpUICarrier_Power_FlamingWeapons");
   serpUILiveSpawnStart[37] = 42;
   serpUILivePowerNames[38] = "WalkingWoods";
   serpUILiveBaseRadius[38] = 8.0;
   serpUILiveBaseCost[38] = 100.0;
   serpUILiveTextProto[38] = kbProtoUnitGetID("SerpUICarrier_Power_WalkingWoods");
   serpUILiveSpawnStart[38] = 42;
   serpUILivePowerNames[39] = "Tempest";
   serpUILiveBaseRadius[39] = 17.0;
   serpUILiveHasPhases[39] = 1;
   serpUILiveBaseDuration[39] = 20.0;
   serpUILiveBaseCost[39] = 200.0;
   serpUILiveDamageProto[39] = kbProtoUnitGetID("TempestStrike");
   serpUILiveBaseDamage[157] = 5.0;
   serpUILiveBaseDamage[159] = 5.0;
   serpUILiveTextProto[39] = kbProtoUnitGetID("SerpUICarrier_Power_Tempest");
   serpUILiveSpawnStart[39] = 42;
}
void serpUILiveLoadCatalog40()
{
   serpUILivePowerNames[40] = "Ragnarok";
   serpUILiveBaseCost[40] = 250.0;
   serpUILiveTextProto[40] = kbProtoUnitGetID("SerpUICarrier_Power_Ragnarok");
   serpUILiveSpawnStart[40] = 42;
   serpUILivePowerNames[41] = "Fimbulwinter";
   serpUILiveHasPhases[41] = 1;
   serpUILiveBaseDuration[41] = 25.0;
   serpUILiveBaseCost[41] = 350.0;
   serpUILiveTextProto[41] = kbProtoUnitGetID("SerpUICarrier_Power_Fimbulwinter");
   serpUILiveSpawnStart[41] = 42;
   serpUILiveSpawnPrefix[42] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_42");
   serpUILiveSpawnProto[42] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnType[42] = cProtoStatMaxHP;
   serpUILiveSpawnBase[42] = 180.0;
   serpUILiveSpawnPrefix[43] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_43");
   serpUILiveSpawnProto[43] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnType[43] = cProtoStatLOS;
   serpUILiveSpawnBase[43] = 16.0;
   serpUILiveSpawnUnit[43] = " m";
   serpUILiveSpawnPrefix[44] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_44");
   serpUILiveSpawnProto[44] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnType[44] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[44] = 6.0;
   serpUILivePowerNames[42] = "Nidhogg";
   serpUILiveBaseCost[42] = 350.0;
   serpUILiveTextProto[42] = kbProtoUnitGetID("SerpUICarrier_Power_Nidhogg");
   serpUILiveSpawnStart[42] = 45;
   serpUILiveSpawnPrefix[45] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_45");
   serpUILiveSpawnProto[45] = kbProtoUnitGetID("Nidhogg");
   serpUILiveSpawnType[45] = cProtoStatMaxHP;
   serpUILiveSpawnBase[45] = 3200.0;
   serpUILiveSpawnPrefix[46] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_46");
   serpUILiveSpawnProto[46] = kbProtoUnitGetID("Nidhogg");
   serpUILiveSpawnType[46] = cProtoStatLOS;
   serpUILiveSpawnBase[46] = 40.0;
   serpUILiveSpawnUnit[46] = " m";
   serpUILiveSpawnPrefix[47] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_47");
   serpUILiveSpawnProto[47] = kbProtoUnitGetID("Nidhogg");
   serpUILiveSpawnType[47] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[47] = 4.3;
   serpUILivePowerNames[43] = "Inferno";
   serpUILiveHasPhases[43] = 1;
   serpUILiveBaseCost[43] = 350.0;
   serpUILiveTextProto[43] = kbProtoUnitGetID("SerpUICarrier_Power_Inferno");
   serpUILiveSpawnStart[43] = 48;
   serpUILiveSpawnPrefix[48] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_48");
   serpUILiveSpawnProto[48] = kbProtoUnitGetID("Fenrir");
   serpUILiveSpawnType[48] = cProtoStatLOS;
   serpUILiveSpawnBase[48] = 20.0;
   serpUILiveSpawnUnit[48] = " m";
   serpUILiveSpawnPrefix[49] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_49");
   serpUILiveSpawnProto[49] = kbProtoUnitGetID("Fenrir");
   serpUILiveSpawnType[49] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[49] = 8.0;
   serpUILivePowerNames[44] = "Deconstruction";
   serpUILiveBaseCost[44] = 10.0;
   serpUILiveTextProto[44] = kbProtoUnitGetID("SerpUICarrier_Power_Deconstruction");
   serpUILiveSpawnStart[44] = 50;
   serpUILivePowerNames[45] = "Shockwave";
   serpUILiveBaseRadius[45] = 5.0;
   serpUILiveBaseCost[45] = 20.0;
   serpUILiveTextProto[45] = kbProtoUnitGetID("SerpUICarrier_Power_Shockwave");
   serpUILiveSpawnStart[45] = 50;
   serpUILivePowerNames[46] = "GaiaForest";
   serpUILiveBaseRadius[46] = 30.0;
   serpUILiveBaseCost[46] = 0.0;
   serpUILiveTextProto[46] = kbProtoUnitGetID("SerpUICarrier_Power_GaiaForest");
   serpUILiveSpawnStart[46] = 50;
   serpUILiveSpawnPrefix[50] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_50");
   serpUILiveSpawnProto[50] = kbProtoUnitGetID("TreeGaia");
   serpUILiveSpawnType[50] = cProtoStatMaxHP;
   serpUILiveSpawnBase[50] = 20.0;
   serpUILivePowerNames[47] = "Carnivora";
   serpUILiveBaseCost[47] = 20.0;
   serpUILiveTextProto[47] = kbProtoUnitGetID("SerpUICarrier_Power_Carnivora");
   serpUILiveSpawnStart[47] = 51;
   serpUILiveSpawnPrefix[51] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_51");
   serpUILiveSpawnProto[51] = kbProtoUnitGetID("Carnivora");
   serpUILiveSpawnType[51] = cProtoStatMaxHP;
   serpUILiveSpawnBase[51] = 600.0;
   serpUILiveSpawnPrefix[52] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_52");
   serpUILiveSpawnProto[52] = kbProtoUnitGetID("Carnivora");
   serpUILiveSpawnType[52] = cProtoStatLOS;
   serpUILiveSpawnBase[52] = 16.0;
   serpUILiveSpawnUnit[52] = " m";
}
void serpUILiveLoadCatalog48()
{
   serpUILivePowerNames[48] = "Valor";
   serpUILiveBaseCost[48] = 1.0;
   serpUILiveTextProto[48] = kbProtoUnitGetID("SerpUICarrier_Power_Valor");
   serpUILiveSpawnStart[48] = 53;
   serpUILivePowerNames[49] = "SpiderLair";
   serpUILiveBaseCost[49] = 4.0;
   serpUILiveTextProto[49] = kbProtoUnitGetID("SerpUICarrier_Power_SpiderLair");
   serpUILiveSpawnStart[49] = 53;
   serpUILiveSpawnPrefix[53] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_53");
   serpUILiveSpawnProto[53] = kbProtoUnitGetID("SpiderEgg");
   serpUILiveSpawnType[53] = cProtoStatMaxHP;
   serpUILiveSpawnBase[53] = 20.0;
   serpUILiveSpawnPrefix[54] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_54");
   serpUILiveSpawnProto[54] = kbProtoUnitGetID("SpiderEgg");
   serpUILiveSpawnType[54] = cProtoStatLOS;
   serpUILiveSpawnBase[54] = 10.0;
   serpUILiveSpawnUnit[54] = " m";
   serpUILiveSpawnPrefix[55] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_55");
   serpUILiveSpawnProto[55] = kbProtoUnitGetID("Spider");
   serpUILiveSpawnType[55] = cProtoStatLOS;
   serpUILiveSpawnBase[55] = 10.0;
   serpUILiveSpawnUnit[55] = " m";
   serpUILivePowerNames[50] = "Traitor";
   serpUILiveBaseCost[50] = 15.0;
   serpUILiveTextProto[50] = kbProtoUnitGetID("SerpUICarrier_Power_Traitor");
   serpUILiveSpawnStart[50] = 56;
   serpUILivePowerNames[51] = "Chaos";
   serpUILiveBaseRadius[51] = 10.0;
   serpUILiveBaseCost[51] = 60.0;
   serpUILiveTextProto[51] = kbProtoUnitGetID("SerpUICarrier_Power_Chaos");
   serpUILiveSpawnStart[51] = 56;
   serpUILivePowerNames[52] = "HesperidesTree";
   serpUILiveBaseCost[52] = 0.0;
   serpUILiveTextProto[52] = kbProtoUnitGetID("SerpUICarrier_Power_HesperidesTree");
   serpUILiveSpawnStart[52] = 56;
   serpUILiveSpawnPrefix[56] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_56");
   serpUILiveSpawnProto[56] = kbProtoUnitGetID("HesperidesTree");
   serpUILiveSpawnType[56] = cProtoStatMaxHP;
   serpUILiveSpawnBase[56] = 720.0;
   serpUILiveSpawnPrefix[57] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_57");
   serpUILiveSpawnProto[57] = kbProtoUnitGetID("HesperidesTree");
   serpUILiveSpawnType[57] = cProtoStatLOS;
   serpUILiveSpawnBase[57] = 9.0;
   serpUILiveSpawnUnit[57] = " m";
   serpUILiveSpawnPrefix[58] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_58");
   serpUILiveSpawnProto[58] = kbProtoUnitGetID("Dryad");
   serpUILiveSpawnType[58] = cProtoStatMaxHP;
   serpUILiveSpawnBase[58] = 275.0;
   serpUILiveSpawnPrefix[59] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_59");
   serpUILiveSpawnProto[59] = kbProtoUnitGetID("Dryad");
   serpUILiveSpawnType[59] = cProtoStatLOS;
   serpUILiveSpawnBase[59] = 16.0;
   serpUILiveSpawnUnit[59] = " m";
   serpUILiveSpawnPrefix[60] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_60");
   serpUILiveSpawnProto[60] = kbProtoUnitGetID("Dryad");
   serpUILiveSpawnType[60] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[60] = 4.5;
   serpUILivePowerNames[53] = "Vortex";
   serpUILiveBaseRadius[53] = 20.0;
   serpUILiveBaseCost[53] = 0.0;
   serpUILiveTextProto[53] = kbProtoUnitGetID("SerpUICarrier_Power_Vortex");
   serpUILiveSpawnStart[53] = 61;
   serpUILivePowerNames[54] = "TartarianGate";
   serpUILiveBaseRadius[54] = 4.0;
   serpUILiveBaseCost[54] = 300.0;
   serpUILiveTextProto[54] = kbProtoUnitGetID("SerpUICarrier_Power_TartarianGate");
   serpUILiveSpawnStart[54] = 61;
   serpUILiveSpawnPrefix[61] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_61");
   serpUILiveSpawnProto[61] = kbProtoUnitGetID("TartarianGate");
   serpUILiveSpawnType[61] = cProtoStatMaxHP;
   serpUILiveSpawnBase[61] = 3000.0;
   serpUILiveSpawnPrefix[62] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_62");
   serpUILiveSpawnProto[62] = kbProtoUnitGetID("TartarianGate");
   serpUILiveSpawnType[62] = cProtoStatLOS;
   serpUILiveSpawnBase[62] = 10.0;
   serpUILiveSpawnUnit[62] = " m";
   serpUILiveSpawnPrefix[63] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_63");
   serpUILiveSpawnProto[63] = kbProtoUnitGetID("TartarianSpawn");
   serpUILiveSpawnType[63] = cProtoStatMaxHP;
   serpUILiveSpawnBase[63] = 350.0;
   serpUILiveSpawnPrefix[64] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_64");
   serpUILiveSpawnProto[64] = kbProtoUnitGetID("TartarianSpawn");
   serpUILiveSpawnType[64] = cProtoStatLOS;
   serpUILiveSpawnBase[64] = 25.0;
   serpUILiveSpawnUnit[64] = " m";
   serpUILiveSpawnPrefix[65] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_65");
   serpUILiveSpawnProto[65] = kbProtoUnitGetID("TartarianSpawn");
   serpUILiveSpawnType[65] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[65] = 3.75;
   serpUILivePowerNames[55] = "Implode";
   serpUILiveBaseCost[55] = 350.0;
   serpUILiveTextProto[55] = kbProtoUnitGetID("SerpUICarrier_Power_Implode");
   serpUILiveSpawnStart[55] = 66;
   serpUILiveSpawnPrefix[66] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_66");
   serpUILiveSpawnProto[66] = kbProtoUnitGetID("ImplodeSphere");
   serpUILiveSpawnType[66] = cProtoStatLOS;
   serpUILiveSpawnBase[66] = 30.0;
   serpUILiveSpawnUnit[66] = " m";
}
void serpUILiveLoadCatalog56()
{
   serpUILivePowerNames[56] = "TitanGate";
   serpUILiveTextProto[56] = kbProtoUnitGetID("SerpUICarrier_Power_TitanGate");
   serpUILiveSpawnStart[56] = 67;
   serpUILiveSpawnPrefix[67] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_67");
   serpUILiveSpawnProto[67] = kbProtoUnitGetID("TitanGate");
   serpUILiveSpawnType[67] = cProtoStatMaxHP;
   serpUILiveSpawnBase[67] = 15000.0;
   serpUILiveSpawnPrefix[68] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_68");
   serpUILiveSpawnProto[68] = kbProtoUnitGetID("TitanGate");
   serpUILiveSpawnType[68] = cProtoStatLOS;
   serpUILiveSpawnBase[68] = 5.0;
   serpUILiveSpawnUnit[68] = " m";
   serpUILivePowerNames[57] = "WalkingBerryBushes";
   serpUILiveBaseRadius[57] = 10.0;
   serpUILiveBaseCost[57] = 10.0;
   serpUILiveTextProto[57] = kbProtoUnitGetID("SerpUICarrier_Power_WalkingBerryBushes");
   serpUILiveSpawnStart[57] = 69;
   serpUILivePowerNames[58] = "Goatunheim";
   serpUILiveBaseCost[58] = 40.0;
   serpUILiveTextProto[58] = kbProtoUnitGetID("SerpUICarrier_Power_Goatunheim");
   serpUILiveSpawnStart[58] = 69;
   serpUILivePowerNames[59] = "CeaseFire3Minutes";
   serpUILiveBaseDuration[59] = 180.0;
   serpUILiveTextProto[59] = kbProtoUnitGetID("SerpUICarrier_Power_CeaseFire3Minutes");
   serpUILiveSpawnStart[59] = 69;
   serpUILivePowerNames[60] = "WalkingWoodsSingleTarget";
   serpUILiveTextProto[60] = kbProtoUnitGetID("SerpUICarrier_Power_WalkingWoodsSingleTarget");
   serpUILiveSpawnStart[60] = 69;
   serpUILivePowerNames[61] = "CheatMeteor";
   serpUILiveBaseRadius[61] = 25.0;
   serpUILiveHasPhases[61] = 1;
   serpUILiveBaseDuration[61] = 7.0;
   serpUILiveTextProto[61] = kbProtoUnitGetID("SerpUICarrier_Power_CheatMeteor");
   serpUILiveSpawnStart[61] = 69;
   serpUILivePowerNames[62] = "BlessingOfZeus";
   serpUILiveTextProto[62] = kbProtoUnitGetID("SerpUICarrier_Power_BlessingOfZeus");
   serpUILiveSpawnStart[62] = 69;
   serpUILivePowerNames[63] = "LightningStormSPC";
   serpUILiveBaseRadius[63] = 45.0;
   serpUILiveHasPhases[63] = 1;
   serpUILiveBaseDuration[63] = 15.0;
   serpUILiveDamageProto[63] = kbProtoUnitGetID("LightningStrike");
   serpUILiveBaseDamage[255] = 100.0;
   serpUILiveTextProto[63] = kbProtoUnitGetID("SerpUICarrier_Power_LightningStormSPC");
   serpUILiveSpawnStart[63] = 69;
}
void serpUILiveLoadCatalog64()
{
   serpUILivePowerNames[64] = "DeconstructWonder";
   serpUILiveTextProto[64] = kbProtoUnitGetID("SerpUICarrier_Power_DeconstructWonder");
   serpUILiveSpawnStart[64] = 69;
   serpUILivePowerNames[65] = "SeedofGaia";
   serpUILiveTextProto[65] = kbProtoUnitGetID("SerpUICarrier_Power_SeedofGaia");
   serpUILiveSpawnStart[65] = 69;
   serpUILivePowerNames[66] = "TempestSPC";
   serpUILiveBaseRadius[66] = 17.0;
   serpUILiveHasPhases[66] = 1;
   serpUILiveBaseDuration[66] = 4.0;
   serpUILiveBaseCost[66] = 200.0;
   serpUILiveDamageProto[66] = kbProtoUnitGetID("TempestStrike");
   serpUILiveBaseDamage[265] = 5.0;
   serpUILiveBaseDamage[267] = 5.0;
   serpUILiveTextProto[66] = kbProtoUnitGetID("SerpUICarrier_Power_TempestSPC");
   serpUILiveSpawnStart[66] = 69;
   serpUILivePowerNames[67] = "WolfPack";
   serpUILiveBaseCost[67] = 60.0;
   serpUILiveTextProto[67] = kbProtoUnitGetID("SerpUICarrier_Power_WolfPack");
   serpUILiveSpawnStart[67] = 69;
   serpUILiveSpawnPrefix[69] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_69");
   serpUILiveSpawnProto[69] = kbProtoUnitGetID("FenrisWolfBrood");
   serpUILiveSpawnType[69] = cProtoStatMaxHP;
   serpUILiveSpawnBase[69] = 600.0;
   serpUILiveSpawnPrefix[70] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_70");
   serpUILiveSpawnProto[70] = kbProtoUnitGetID("FenrisWolfBrood");
   serpUILiveSpawnType[70] = cProtoStatLOS;
   serpUILiveSpawnBase[70] = 16.0;
   serpUILiveSpawnUnit[70] = " m";
   serpUILiveSpawnPrefix[71] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_71");
   serpUILiveSpawnProto[71] = kbProtoUnitGetID("FenrisWolfBrood");
   serpUILiveSpawnType[71] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[71] = 5.5;
   serpUILiveSpawnPrefix[72] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_72");
   serpUILiveSpawnProto[72] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnType[72] = cProtoStatMaxHP;
   serpUILiveSpawnBase[72] = 180.0;
   serpUILiveSpawnPrefix[73] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_73");
   serpUILiveSpawnProto[73] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnType[73] = cProtoStatLOS;
   serpUILiveSpawnBase[73] = 16.0;
   serpUILiveSpawnUnit[73] = " m";
   serpUILiveSpawnPrefix[74] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_74");
   serpUILiveSpawnProto[74] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnType[74] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[74] = 6.0;
   serpUILivePowerNames[68] = "ShockwaveAbility";
   serpUILiveBaseRadius[68] = 5.0;
   serpUILiveBaseCost[68] = 15.0;
   serpUILiveTextProto[68] = kbProtoUnitGetID("SerpUICarrier_Power_ShockwaveAbility");
   serpUILiveSpawnStart[68] = 75;
   serpUILivePowerNames[69] = "ExplosionWeakerSPC";
   serpUILiveBaseCost[69] = 100.0;
   serpUILiveTextProto[69] = kbProtoUnitGetID("SerpUICarrier_Power_ExplosionWeakerSPC");
   serpUILiveSpawnStart[69] = 75;
   serpUILivePowerNames[70] = "FrostSPC";
   serpUILiveBaseRadius[70] = 3.0;
   serpUILiveBaseDuration[70] = 15.0;
   serpUILiveBaseCost[70] = 200.0;
   serpUILiveTextProto[70] = kbProtoUnitGetID("SerpUICarrier_Power_FrostSPC");
   serpUILiveSpawnStart[70] = 75;
   serpUILivePowerNames[71] = "InfestationSPC";
   serpUILiveBaseCost[71] = 100.0;
   serpUILiveTextProto[71] = kbProtoUnitGetID("SerpUICarrier_Power_InfestationSPC");
   serpUILiveSpawnStart[71] = 75;
   serpUILiveSpawnPrefix[75] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_75");
   serpUILiveSpawnProto[75] = kbProtoUnitGetID("InfestedDenSPC");
   serpUILiveSpawnType[75] = cProtoStatMaxHP;
   serpUILiveSpawnBase[75] = 600.0;
   serpUILiveSpawnPrefix[76] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_76");
   serpUILiveSpawnProto[76] = kbProtoUnitGetID("InfestedDenSPC");
   serpUILiveSpawnType[76] = cProtoStatLOS;
   serpUILiveSpawnBase[76] = 16.0;
   serpUILiveSpawnUnit[76] = " m";
   serpUILiveSpawnPrefix[77] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_77");
   serpUILiveSpawnProto[77] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnType[77] = cProtoStatMaxHP;
   serpUILiveSpawnBase[77] = 150.0;
   serpUILiveSpawnPrefix[78] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_78");
   serpUILiveSpawnProto[78] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnType[78] = cProtoStatLOS;
   serpUILiveSpawnBase[78] = 20.0;
   serpUILiveSpawnUnit[78] = " m";
   serpUILiveSpawnPrefix[79] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_79");
   serpUILiveSpawnProto[79] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnType[79] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[79] = 4.3;
}
void serpUILiveLoadCatalog72()
{
   serpUILivePowerNames[72] = "WalkingWoodsSingleTargetHIDDEN";
   serpUILiveTextProto[72] = kbProtoUnitGetID("SerpUICarrier_Power_WalkingWoodsSingleTargetHIDDEN");
   serpUILiveSpawnStart[72] = 80;
   serpUILivePowerNames[73] = "ForestFireHIDDEN";
   serpUILiveBaseDuration[73] = 30.0;
   serpUILiveBaseCost[73] = 125.0;
   serpUILiveDamageProto[73] = kbProtoUnitGetID("ForestFire");
   serpUILiveBaseDamage[295] = 0.6;
   serpUILiveTextProto[73] = kbProtoUnitGetID("SerpUICarrier_Power_ForestFireHIDDEN");
   serpUILiveSpawnStart[73] = 80;
   serpUILivePowerNames[74] = "ImplodeSPC";
   serpUILiveBaseCost[74] = 350.0;
   serpUILiveTextProto[74] = kbProtoUnitGetID("SerpUICarrier_Power_ImplodeSPC");
   serpUILiveSpawnStart[74] = 80;
   serpUILivePowerNames[75] = "ImplodeSPCShorter";
   serpUILiveBaseCost[75] = 350.0;
   serpUILiveTextProto[75] = kbProtoUnitGetID("SerpUICarrier_Power_ImplodeSPCShorter");
   serpUILiveSpawnStart[75] = 80;
   serpUILivePowerNames[76] = "BlazingPrairieSPC";
   serpUILiveBaseCost[76] = 60.0;
   serpUILiveTextProto[76] = kbProtoUnitGetID("SerpUICarrier_Power_BlazingPrairieSPC");
   serpUILiveSpawnStart[76] = 80;
   serpUILivePowerNames[77] = "CurseOfRaCheat";
   serpUILiveHasPhases[77] = 1;
   serpUILiveBaseDuration[77] = 25.0;
   serpUILiveBaseCost[77] = 350.0;
   serpUILiveTextProto[77] = kbProtoUnitGetID("SerpUICarrier_Power_CurseOfRaCheat");
   serpUILiveSpawnStart[77] = 80;
   serpUILiveSpawnPrefix[80] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_80");
   serpUILiveSpawnProto[80] = kbProtoUnitGetID("MummyCurseOfRaCheat");
   serpUILiveSpawnType[80] = cProtoStatMaxHP;
   serpUILiveSpawnBase[80] = 450.0;
   serpUILiveSpawnPrefix[81] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_81");
   serpUILiveSpawnProto[81] = kbProtoUnitGetID("MummyCurseOfRaCheat");
   serpUILiveSpawnType[81] = cProtoStatLOS;
   serpUILiveSpawnBase[81] = 16.0;
   serpUILiveSpawnUnit[81] = " m";
   serpUILiveSpawnPrefix[82] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_82");
   serpUILiveSpawnProto[82] = kbProtoUnitGetID("MummyCurseOfRaCheat");
   serpUILiveSpawnType[82] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[82] = 4.0;
   serpUILiveSpawnPrefix[83] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_83");
   serpUILiveSpawnProto[83] = kbProtoUnitGetID("MinionCurseOfRaCheat");
   serpUILiveSpawnType[83] = cProtoStatMaxHP;
   serpUILiveSpawnBase[83] = 140.0;
   serpUILiveSpawnPrefix[84] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_84");
   serpUILiveSpawnProto[84] = kbProtoUnitGetID("MinionCurseOfRaCheat");
   serpUILiveSpawnType[84] = cProtoStatLOS;
   serpUILiveSpawnBase[84] = 16.0;
   serpUILiveSpawnUnit[84] = " m";
   serpUILiveSpawnPrefix[85] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_85");
   serpUILiveSpawnProto[85] = kbProtoUnitGetID("MinionCurseOfRaCheat");
   serpUILiveSpawnType[85] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[85] = 60.0;
   serpUILiveSpawnUnit[85] = " s";
   serpUILivePowerNames[78] = "AOTGMeteor";
   serpUILiveBaseRadius[78] = 25.0;
   serpUILiveHasPhases[78] = 1;
   serpUILiveBaseDuration[78] = 7.0;
   serpUILiveTextProto[78] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGMeteor");
   serpUILiveSpawnStart[78] = 86;
   serpUILivePowerNames[79] = "AOTGBolt";
   serpUILiveDamageProto[79] = kbProtoUnitGetID("BoltStrike");
   serpUILiveBaseDamage[319] = 10000.0;
   serpUILiveTextProto[79] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGBolt");
   serpUILiveSpawnStart[79] = 86;
}
void serpUILiveLoadCatalog80()
{
   serpUILivePowerNames[80] = "AOTGFrost";
   serpUILiveBaseRadius[80] = 10.0;
   serpUILiveBaseDuration[80] = 10.0;
   serpUILiveTextProto[80] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGFrost");
   serpUILiveSpawnStart[80] = 86;
   serpUILivePowerNames[81] = "AOTGFimbulwinter";
   serpUILiveHasPhases[81] = 1;
   serpUILiveBaseDuration[81] = 36.0;
   serpUILiveTextProto[81] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGFimbulwinter");
   serpUILiveSpawnStart[81] = 86;
   serpUILiveSpawnPrefix[86] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_86");
   serpUILiveSpawnProto[86] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnType[86] = cProtoStatMaxHP;
   serpUILiveSpawnBase[86] = 180.0;
   serpUILiveSpawnPrefix[87] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_87");
   serpUILiveSpawnProto[87] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnType[87] = cProtoStatLOS;
   serpUILiveSpawnBase[87] = 16.0;
   serpUILiveSpawnUnit[87] = " m";
   serpUILiveSpawnPrefix[88] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_88");
   serpUILiveSpawnProto[88] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnType[88] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[88] = 6.0;
   serpUILivePowerNames[82] = "AOTGForestFire";
   serpUILiveBaseDuration[82] = 15.0;
   serpUILiveDamageProto[82] = kbProtoUnitGetID("ForestFire");
   serpUILiveBaseDamage[331] = 0.6;
   serpUILiveTextProto[82] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGForestFire");
   serpUILiveSpawnStart[82] = 89;
   serpUILivePowerNames[83] = "AOTGGaiaForest";
   serpUILiveBaseRadius[83] = 20.0;
   serpUILiveTextProto[83] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGGaiaForest");
   serpUILiveSpawnStart[83] = 89;
   serpUILiveSpawnPrefix[89] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_89");
   serpUILiveSpawnProto[89] = kbProtoUnitGetID("TreeGaia");
   serpUILiveSpawnType[89] = cProtoStatMaxHP;
   serpUILiveSpawnBase[89] = 20.0;
   serpUILivePowerNames[84] = "GauntletChaosMeteor";
   serpUILiveBaseRadius[84] = 25.0;
   serpUILiveHasPhases[84] = 1;
   serpUILiveBaseDuration[84] = 15.0;
   serpUILiveBaseCost[84] = 350.0;
   serpUILiveTextProto[84] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosMeteor");
   serpUILiveSpawnStart[84] = 90;
   serpUILivePowerNames[85] = "GauntletChaosTornado";
   serpUILiveBaseDuration[85] = 20.0;
   serpUILiveBaseCost[85] = 350.0;
   serpUILiveTextProto[85] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosTornado");
   serpUILiveSpawnStart[85] = 90;
   serpUILiveSpawnPrefix[90] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_90");
   serpUILiveSpawnProto[90] = kbProtoUnitGetID("GauntletChaosTornado");
   serpUILiveSpawnType[90] = cProtoStatLOS;
   serpUILiveSpawnBase[90] = 25.0;
   serpUILiveSpawnUnit[90] = " m";
   serpUILiveSpawnPrefix[91] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_91");
   serpUILiveSpawnProto[91] = kbProtoUnitGetID("GauntletChaosTornado");
   serpUILiveSpawnType[91] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[91] = 5.0;
   serpUILivePowerNames[86] = "GauntletChaosEarthquake";
   serpUILiveBaseRadius[86] = 35.0;
   serpUILiveBaseDuration[86] = 12.0;
   serpUILiveBaseCost[86] = 350.0;
   serpUILiveTextProto[86] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosEarthquake");
   serpUILiveSpawnStart[86] = 92;
   serpUILivePowerNames[87] = "GauntletChaosThunderBurst";
   serpUILiveBaseRadius[87] = 20.0;
   serpUILiveBaseDuration[87] = 15.0;
   serpUILiveBaseCost[87] = 200.0;
   serpUILiveTextProto[87] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosThunderBurst");
   serpUILiveSpawnStart[87] = 92;
}
void serpUILiveLoadCatalog88()
{
   serpUILivePowerNames[88] = "GauntletChaosNidhogg";
   serpUILiveBaseCost[88] = 350.0;
   serpUILiveTextProto[88] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosNidhogg");
   serpUILiveSpawnStart[88] = 92;
   serpUILiveSpawnPrefix[92] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_92");
   serpUILiveSpawnProto[92] = kbProtoUnitGetID("GauntletChaosNidhogg");
   serpUILiveSpawnType[92] = cProtoStatMaxHP;
   serpUILiveSpawnBase[92] = 300.0;
   serpUILiveSpawnPrefix[93] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_93");
   serpUILiveSpawnProto[93] = kbProtoUnitGetID("GauntletChaosNidhogg");
   serpUILiveSpawnType[93] = cProtoStatLOS;
   serpUILiveSpawnBase[93] = 20.0;
   serpUILiveSpawnUnit[93] = " m";
   serpUILiveSpawnPrefix[94] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_94");
   serpUILiveSpawnProto[94] = kbProtoUnitGetID("GauntletChaosNidhogg");
   serpUILiveSpawnType[94] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[94] = 5.0;
   serpUILivePowerNames[89] = "GauntletChaosLightningStorm";
   serpUILiveBaseRadius[89] = 40.0;
   serpUILiveHasPhases[89] = 1;
   serpUILiveBaseDuration[89] = 15.0;
   serpUILiveBaseCost[89] = 350.0;
   serpUILiveTextProto[89] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosLightningStorm");
   serpUILiveSpawnStart[89] = 95;
   serpUILivePowerNames[90] = "GauntletChaosSwampland";
   serpUILiveBaseRadius[90] = 18.0;
   serpUILiveBaseDuration[90] = 30.0;
   serpUILiveBaseCost[90] = 100.0;
   serpUILiveTextProto[90] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosSwampland");
   serpUILiveSpawnStart[90] = 95;
   serpUILivePowerNames[91] = "GauntletChaosPestilence";
   serpUILiveBaseRadius[91] = 50.0;
   serpUILiveBaseDuration[91] = 25.0;
   serpUILiveBaseCost[91] = 50.0;
   serpUILiveTextProto[91] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosPestilence");
   serpUILiveSpawnStart[91] = 95;
   serpUILivePowerNames[92] = "FavorStashFortifiedPerimeter";
   serpUILiveBaseCost[92] = 50.0;
   serpUILiveTextProto[92] = kbProtoUnitGetID("SerpUICarrier_Power_FavorStashFortifiedPerimeter");
   serpUILiveSpawnStart[92] = 95;
   serpUILiveSpawnPrefix[95] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_95");
   serpUILiveSpawnProto[95] = kbProtoUnitGetID("FavorStashSentinel");
   serpUILiveSpawnType[95] = cProtoStatMaxHP;
   serpUILiveSpawnBase[95] = 1000.0;
   serpUILiveSpawnPrefix[96] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_96");
   serpUILiveSpawnProto[96] = kbProtoUnitGetID("FavorStashSentinel");
   serpUILiveSpawnType[96] = cProtoStatLOS;
   serpUILiveSpawnBase[96] = 26.0;
   serpUILiveSpawnUnit[96] = " m";
   serpUILivePowerNames[93] = "GauntletChaosEclipse";
   serpUILiveHasPhases[93] = 1;
   serpUILiveBaseDuration[93] = 30.0;
   serpUILiveBaseCost[93] = 90.0;
   serpUILiveTextProto[93] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosEclipse");
   serpUILiveSpawnStart[93] = 97;
   serpUILivePowerNames[94] = "GauntletChaosCeaseFire";
   serpUILiveBaseDuration[94] = 15.0;
   serpUILiveBaseCost[94] = 75.0;
   serpUILiveTextProto[94] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosCeaseFire");
   serpUILiveSpawnStart[94] = 97;
   serpUILivePowerNames[95] = "ThePeachBlossomSpring";
   serpUILiveBaseCost[95] = 100.0;
   serpUILiveTextProto[95] = kbProtoUnitGetID("SerpUICarrier_Power_ThePeachBlossomSpring");
   serpUILiveSpawnStart[95] = 97;
   serpUILiveSpawnPrefix[97] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_97");
   serpUILiveSpawnProto[97] = kbProtoUnitGetID("ThePeachBlossomSpring");
   serpUILiveSpawnType[97] = cProtoStatLOS;
   serpUILiveSpawnBase[97] = 15.0;
   serpUILiveSpawnUnit[97] = " m";
   serpUILiveSpawnPrefix[98] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_98");
   serpUILiveSpawnProto[98] = kbProtoUnitGetID("Panda");
   serpUILiveSpawnType[98] = cProtoStatMaxHP;
   serpUILiveSpawnBase[98] = 99.0;
   serpUILiveSpawnPrefix[99] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_99");
   serpUILiveSpawnProto[99] = kbProtoUnitGetID("Panda");
   serpUILiveSpawnType[99] = cProtoStatLOS;
   serpUILiveSpawnBase[99] = 18.0;
   serpUILiveSpawnUnit[99] = " m";
   serpUILiveSpawnPrefix[100] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_100");
   serpUILiveSpawnProto[100] = kbProtoUnitGetID("Panda");
   serpUILiveSpawnType[100] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[100] = 3.0;
}
void serpUILiveLoadCatalog96()
{
   serpUILivePowerNames[96] = "Creation";
   serpUILiveBaseDuration[96] = 120.0;
   serpUILiveBaseCost[96] = 75.0;
   serpUILiveTextProto[96] = kbProtoUnitGetID("SerpUICarrier_Power_Creation");
   serpUILiveSpawnStart[96] = 101;
   serpUILiveSpawnPrefix[101] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_101");
   serpUILiveSpawnProto[101] = kbProtoUnitGetID("VillagerChineseClay");
   serpUILiveSpawnType[101] = cProtoStatMaxHP;
   serpUILiveSpawnBase[101] = 55.0;
   serpUILiveSpawnPrefix[102] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_102");
   serpUILiveSpawnProto[102] = kbProtoUnitGetID("VillagerChineseClay");
   serpUILiveSpawnType[102] = cProtoStatLOS;
   serpUILiveSpawnBase[102] = 14.0;
   serpUILiveSpawnUnit[102] = " m";
   serpUILiveSpawnPrefix[103] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_103");
   serpUILiveSpawnProto[103] = kbProtoUnitGetID("VillagerChineseClay");
   serpUILiveSpawnType[103] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[103] = 120.0;
   serpUILiveSpawnUnit[103] = " s";
   serpUILivePowerNames[97] = "ProsperousSeeds";
   serpUILiveBaseRadius[97] = 15.0;
   serpUILiveBaseCost[97] = 5.0;
   serpUILiveTextProto[97] = kbProtoUnitGetID("SerpUICarrier_Power_ProsperousSeeds");
   serpUILiveSpawnStart[97] = 104;
   serpUILiveSpawnPrefix[104] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_104");
   serpUILiveSpawnProto[104] = kbProtoUnitGetID("FarmShennong");
   serpUILiveSpawnType[104] = cProtoStatMaxHP;
   serpUILiveSpawnBase[104] = 600.0;
   serpUILiveSpawnPrefix[105] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_105");
   serpUILiveSpawnProto[105] = kbProtoUnitGetID("FarmShennong");
   serpUILiveSpawnType[105] = cProtoStatLOS;
   serpUILiveSpawnBase[105] = 6.0;
   serpUILiveSpawnUnit[105] = " m";
   serpUILivePowerNames[98] = "LightningWeapons";
   serpUILiveBaseDuration[98] = 15.0;
   serpUILiveBaseCost[98] = 75.0;
   serpUILiveTextProto[98] = kbProtoUnitGetID("SerpUICarrier_Power_LightningWeapons");
   serpUILiveSpawnStart[98] = 106;
   serpUILivePowerNames[99] = "EarthWall";
   serpUILiveBaseRadius[99] = 40.0;
   serpUILiveBaseCost[99] = 75.0;
   serpUILiveTextProto[99] = kbProtoUnitGetID("SerpUICarrier_Power_EarthWall");
   serpUILiveSpawnStart[99] = 106;
   serpUILiveSpawnPrefix[106] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_106");
   serpUILiveSpawnProto[106] = kbProtoUnitGetID("EarthWall");
   serpUILiveSpawnType[106] = cProtoStatMaxHP;
   serpUILiveSpawnBase[106] = 600.0;
   serpUILiveSpawnPrefix[107] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_107");
   serpUILiveSpawnProto[107] = kbProtoUnitGetID("EarthWall");
   serpUILiveSpawnType[107] = cProtoStatLOS;
   serpUILiveSpawnBase[107] = 1.0;
   serpUILiveSpawnUnit[107] = " m";
   serpUILivePowerNames[100] = "Vanish";
   serpUILiveBaseRadius[100] = 20.0;
   serpUILiveBaseDuration[100] = 30.0;
   serpUILiveBaseCost[100] = 60.0;
   serpUILiveTextProto[100] = kbProtoUnitGetID("SerpUICarrier_Power_Vanish");
   serpUILiveSpawnStart[100] = 108;
   serpUILivePowerNames[101] = "ForestProtection";
   serpUILiveBaseRadius[101] = 30.0;
   serpUILiveBaseCost[101] = 125.0;
   serpUILiveTextProto[101] = kbProtoUnitGetID("SerpUICarrier_Power_ForestProtection");
   serpUILiveSpawnStart[101] = 108;
   serpUILivePowerNames[102] = "DroughtLand";
   serpUILiveBaseRadius[102] = 30.0;
   serpUILiveBaseDuration[102] = 60.0;
   serpUILiveBaseCost[102] = 125.0;
   serpUILiveTextProto[102] = kbProtoUnitGetID("SerpUICarrier_Power_DroughtLand");
   serpUILiveSpawnStart[102] = 108;
   serpUILivePowerNames[103] = "VenomBeast";
   serpUILiveBaseDuration[103] = 27.5;
   serpUILiveBaseCost[103] = 150.0;
   serpUILiveTextProto[103] = kbProtoUnitGetID("SerpUICarrier_Power_VenomBeast");
   serpUILiveSpawnStart[103] = 108;
   serpUILiveSpawnPrefix[108] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_108");
   serpUILiveSpawnProto[108] = kbProtoUnitGetID("Fei");
   serpUILiveSpawnType[108] = cProtoStatMaxHP;
   serpUILiveSpawnBase[108] = 75.0;
   serpUILiveSpawnPrefix[109] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_109");
   serpUILiveSpawnProto[109] = kbProtoUnitGetID("Fei");
   serpUILiveSpawnType[109] = cProtoStatLOS;
   serpUILiveSpawnBase[109] = 16.0;
   serpUILiveSpawnUnit[109] = " m";
   serpUILiveSpawnPrefix[110] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_110");
   serpUILiveSpawnProto[110] = kbProtoUnitGetID("Fei");
   serpUILiveSpawnType[110] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[110] = 5.0;
}
void serpUILiveLoadCatalog104()
{
   serpUILivePowerNames[104] = "GreatFlood";
   serpUILiveHasPhases[104] = 1;
   serpUILiveBaseDuration[104] = 10.0;
   serpUILiveBaseCost[104] = 350.0;
   serpUILiveTextProto[104] = kbProtoUnitGetID("SerpUICarrier_Power_GreatFlood");
   serpUILiveSpawnStart[104] = 111;
   serpUILivePowerNames[105] = "BlazingPrairie";
   serpUILiveBaseRadius[105] = 25.0;
   serpUILiveHasPhases[105] = 1;
   serpUILiveBaseDuration[105] = 16.0;
   serpUILiveBaseCost[105] = 350.0;
   serpUILiveDamageProto[105] = kbProtoUnitGetID("BlazingPrairieStrike");
   serpUILiveBaseDamage[423] = 10.0;
   serpUILiveTextProto[105] = kbProtoUnitGetID("SerpUICarrier_Power_BlazingPrairie");
   serpUILiveSpawnStart[105] = 111;
   serpUILivePowerNames[106] = "YinglongsWrath";
   serpUILiveBaseCost[106] = 350.0;
   serpUILiveTextProto[106] = kbProtoUnitGetID("SerpUICarrier_Power_YinglongsWrath");
   serpUILiveSpawnStart[106] = 111;
   serpUILiveSpawnPrefix[111] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_111");
   serpUILiveSpawnProto[111] = kbProtoUnitGetID("YingLong");
   serpUILiveSpawnType[111] = cProtoStatMaxHP;
   serpUILiveSpawnBase[111] = 2700.0;
   serpUILiveSpawnPrefix[112] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_112");
   serpUILiveSpawnProto[112] = kbProtoUnitGetID("YingLong");
   serpUILiveSpawnType[112] = cProtoStatLOS;
   serpUILiveSpawnBase[112] = 40.0;
   serpUILiveSpawnUnit[112] = " m";
   serpUILiveSpawnPrefix[113] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_113");
   serpUILiveSpawnProto[113] = kbProtoUnitGetID("YingLong");
   serpUILiveSpawnType[113] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[113] = 4.5;
   serpUILivePowerNames[107] = "GreatFloodSPC";
   serpUILiveHasPhases[107] = 1;
   serpUILiveBaseDuration[107] = 14.5;
   serpUILiveTextProto[107] = kbProtoUnitGetID("SerpUICarrier_Power_GreatFloodSPC");
   serpUILiveSpawnStart[107] = 114;
   serpUILivePowerNames[108] = "RepairPillarSPC";
   serpUILiveBaseRadius[108] = 5.0;
   serpUILiveBaseDuration[108] = 20.0;
   serpUILiveTextProto[108] = kbProtoUnitGetID("SerpUICarrier_Power_RepairPillarSPC");
   serpUILiveSpawnStart[108] = 114;
   serpUILivePowerNames[109] = "Pandatopia";
   serpUILiveBaseCost[109] = 40.0;
   serpUILiveTextProto[109] = kbProtoUnitGetID("SerpUICarrier_Power_Pandatopia");
   serpUILiveSpawnStart[109] = 114;
   serpUILivePowerNames[110] = "SolarShield";
   serpUILiveBaseDuration[110] = 10.0;
   serpUILiveBaseCost[110] = 10.0;
   serpUILiveTextProto[110] = kbProtoUnitGetID("SerpUICarrier_Power_SolarShield");
   serpUILiveSpawnStart[110] = 114;
   serpUILivePowerNames[111] = "Kusanagi";
   serpUILiveBaseDuration[111] = 10.0;
   serpUILiveBaseCost[111] = 25.0;
   serpUILiveTextProto[111] = kbProtoUnitGetID("SerpUICarrier_Power_Kusanagi");
   serpUILiveSpawnStart[111] = 114;
   serpUILiveSpawnPrefix[114] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_114");
   serpUILiveSpawnProto[114] = kbProtoUnitGetID("KusanagiSword");
   serpUILiveSpawnType[114] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[114] = 10.0;
   serpUILiveSpawnUnit[114] = " s";
}
void serpUILiveLoadCatalog112()
{
   serpUILivePowerNames[112] = "NewMoon";
   serpUILiveBaseDuration[112] = 10.0;
   serpUILiveBaseCost[112] = 125.0;
   serpUILiveTextProto[112] = kbProtoUnitGetID("SerpUICarrier_Power_NewMoon");
   serpUILiveSpawnStart[112] = 115;
   serpUILivePowerNames[113] = "ShrineOfTheHunt";
   serpUILiveBaseRadius[113] = 6.0;
   serpUILiveBaseCost[113] = 100.0;
   serpUILiveTextProto[113] = kbProtoUnitGetID("SerpUICarrier_Power_ShrineOfTheHunt");
   serpUILiveSpawnStart[113] = 115;
   serpUILivePowerNames[114] = "Goshinboku";
   serpUILiveBaseCost[114] = 100.0;
   serpUILiveTextProto[114] = kbProtoUnitGetID("SerpUICarrier_Power_Goshinboku");
   serpUILiveSpawnStart[114] = 115;
   serpUILiveSpawnPrefix[115] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_115");
   serpUILiveSpawnProto[115] = kbProtoUnitGetID("Goshinboku");
   serpUILiveSpawnType[115] = cProtoStatLOS;
   serpUILiveSpawnBase[115] = 9.0;
   serpUILiveSpawnUnit[115] = " m";
   serpUILivePowerNames[115] = "Swampland";
   serpUILiveBaseRadius[115] = 18.0;
   serpUILiveBaseDuration[115] = 25.0;
   serpUILiveBaseCost[115] = 100.0;
   serpUILiveTextProto[115] = kbProtoUnitGetID("SerpUICarrier_Power_Swampland");
   serpUILiveSpawnStart[115] = 116;
   serpUILiveSpawnPrefix[116] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_116");
   serpUILiveSpawnProto[116] = kbProtoUnitGetID("KappaSwampland");
   serpUILiveSpawnType[116] = cProtoStatLOS;
   serpUILiveSpawnBase[116] = 10.0;
   serpUILiveSpawnUnit[116] = " m";
   serpUILivePowerNames[116] = "Shogun";
   serpUILiveBaseRadius[116] = 2.0;
   serpUILiveBaseCost[116] = 100.0;
   serpUILiveTextProto[116] = kbProtoUnitGetID("SerpUICarrier_Power_Shogun");
   serpUILiveSpawnStart[116] = 117;
   serpUILivePowerNames[117] = "SmitingGust";
   serpUILiveBaseCost[117] = 75.0;
   serpUILiveTextProto[117] = kbProtoUnitGetID("SerpUICarrier_Power_SmitingGust");
   serpUILiveSpawnStart[117] = 117;
   serpUILivePowerNames[118] = "ThunderBurst";
   serpUILiveBaseRadius[118] = 20.0;
   serpUILiveBaseDuration[118] = 15.0;
   serpUILiveBaseCost[118] = 200.0;
   serpUILiveTextProto[118] = kbProtoUnitGetID("SerpUICarrier_Power_ThunderBurst");
   serpUILiveSpawnStart[118] = 117;
   serpUILivePowerNames[119] = "SacredGate";
   serpUILiveBaseCost[119] = 300.0;
   serpUILiveTextProto[119] = kbProtoUnitGetID("SerpUICarrier_Power_SacredGate");
   serpUILiveSpawnStart[119] = 117;
   serpUILiveSpawnPrefix[117] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_117");
   serpUILiveSpawnProto[117] = kbProtoUnitGetID("SacredGate");
   serpUILiveSpawnType[117] = cProtoStatMaxHP;
   serpUILiveSpawnBase[117] = 1200.0;
   serpUILiveSpawnPrefix[118] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_118");
   serpUILiveSpawnProto[118] = kbProtoUnitGetID("SacredGate");
   serpUILiveSpawnType[118] = cProtoStatLOS;
   serpUILiveSpawnBase[118] = 9.0;
   serpUILiveSpawnUnit[118] = " m";
}
void serpUILiveLoadCatalog120()
{
   serpUILivePowerNames[120] = "DragonTyphoon";
   serpUILiveBaseRadius[120] = 25.0;
   serpUILiveHasPhases[120] = 1;
   serpUILiveBaseDuration[120] = 12.0;
   serpUILiveBaseCost[120] = 350.0;
   serpUILiveTextProto[120] = kbProtoUnitGetID("SerpUICarrier_Power_DragonTyphoon");
   serpUILiveSpawnStart[120] = 119;
   serpUILiveSpawnPrefix[119] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_119");
   serpUILiveSpawnProto[119] = kbProtoUnitGetID("Typhoon");
   serpUILiveSpawnType[119] = cProtoStatLOS;
   serpUILiveSpawnBase[119] = 25.0;
   serpUILiveSpawnUnit[119] = " m";
   serpUILiveSpawnPrefix[120] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_120");
   serpUILiveSpawnProto[120] = kbProtoUnitGetID("Typhoon");
   serpUILiveSpawnType[120] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[120] = 5.0;
   serpUILivePowerNames[121] = "DivineSlash";
   serpUILiveBaseDuration[121] = 10.0;
   serpUILiveBaseCost[121] = 350.0;
   serpUILiveDamageProto[121] = kbProtoUnitGetID("DivineSlashDamage");
   serpUILiveBaseDamage[484] = 200.0;
   serpUILiveBaseDamage[487] = 200.0;
   serpUILiveTextProto[121] = kbProtoUnitGetID("SerpUICarrier_Power_DivineSlash");
   serpUILiveSpawnStart[121] = 121;
   serpUILivePowerNames[122] = "AmeNoUkihashi";
   serpUILiveTextProto[122] = kbProtoUnitGetID("SerpUICarrier_Power_AmeNoUkihashi");
   serpUILiveSpawnStart[122] = 121;
   serpUILivePowerNames[123] = "HachimansBlessing";
   serpUILiveBaseRadius[123] = 2.0;
   serpUILiveBaseCost[123] = 100.0;
   serpUILiveTextProto[123] = kbProtoUnitGetID("SerpUICarrier_Power_HachimansBlessing");
   serpUILiveSpawnStart[123] = 121;
   serpUILivePowerNames[124] = "BloodPact";
   serpUILiveBaseDuration[124] = 30.0;
   serpUILiveBaseCost[124] = 40.0;
   serpUILiveTextProto[124] = kbProtoUnitGetID("SerpUICarrier_Power_BloodPact");
   serpUILiveSpawnStart[124] = 121;
   serpUILivePowerNames[125] = "Tailwind";
   serpUILiveBaseRadius[125] = 20.0;
   serpUILiveBaseDuration[125] = 15.0;
   serpUILiveBaseCost[125] = 50.0;
   serpUILiveTextProto[125] = kbProtoUnitGetID("SerpUICarrier_Power_Tailwind");
   serpUILiveSpawnStart[125] = 121;
   serpUILivePowerNames[126] = "ObsidianMirror";
   serpUILiveBaseCost[126] = 1.0;
   serpUILiveTextProto[126] = kbProtoUnitGetID("SerpUICarrier_Power_ObsidianMirror");
   serpUILiveSpawnStart[126] = 121;
   serpUILivePowerNames[127] = "Lullaby";
   serpUILiveBaseRadius[127] = 10.0;
   serpUILiveBaseDuration[127] = 10.0;
   serpUILiveBaseCost[127] = 125.0;
   serpUILiveTextProto[127] = kbProtoUnitGetID("SerpUICarrier_Power_Lullaby");
   serpUILiveSpawnStart[127] = 121;
}
void serpUILiveLoadCatalog128()
{
   serpUILivePowerNames[128] = "Infestation";
   serpUILiveBaseCost[128] = 100.0;
   serpUILiveTextProto[128] = kbProtoUnitGetID("SerpUICarrier_Power_Infestation");
   serpUILiveSpawnStart[128] = 121;
   serpUILiveSpawnPrefix[121] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_121");
   serpUILiveSpawnProto[121] = kbProtoUnitGetID("InfestedDen");
   serpUILiveSpawnType[121] = cProtoStatMaxHP;
   serpUILiveSpawnBase[121] = 500.0;
   serpUILiveSpawnPrefix[122] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_122");
   serpUILiveSpawnProto[122] = kbProtoUnitGetID("InfestedDen");
   serpUILiveSpawnType[122] = cProtoStatLOS;
   serpUILiveSpawnBase[122] = 16.0;
   serpUILiveSpawnUnit[122] = " m";
   serpUILiveSpawnPrefix[123] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_123");
   serpUILiveSpawnProto[123] = kbProtoUnitGetID("InfestedDen");
   serpUILiveSpawnType[123] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[123] = 240.0;
   serpUILiveSpawnUnit[123] = " s";
   serpUILiveSpawnPrefix[124] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_124");
   serpUILiveSpawnProto[124] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnType[124] = cProtoStatMaxHP;
   serpUILiveSpawnBase[124] = 150.0;
   serpUILiveSpawnPrefix[125] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_125");
   serpUILiveSpawnProto[125] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnType[125] = cProtoStatLOS;
   serpUILiveSpawnBase[125] = 20.0;
   serpUILiveSpawnUnit[125] = " m";
   serpUILiveSpawnPrefix[126] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_126");
   serpUILiveSpawnProto[126] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnType[126] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[126] = 4.3;
   serpUILivePowerNames[129] = "AgaveBloom";
   serpUILiveBaseCost[129] = 150.0;
   serpUILiveTextProto[129] = kbProtoUnitGetID("SerpUICarrier_Power_AgaveBloom");
   serpUILiveSpawnStart[129] = 127;
   serpUILiveSpawnPrefix[127] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_127");
   serpUILiveSpawnProto[127] = kbProtoUnitGetID("AgaveBloom");
   serpUILiveSpawnType[127] = cProtoStatMaxHP;
   serpUILiveSpawnBase[127] = 800.0;
   serpUILiveSpawnPrefix[128] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_128");
   serpUILiveSpawnProto[128] = kbProtoUnitGetID("AgaveBloom");
   serpUILiveSpawnType[128] = cProtoStatLOS;
   serpUILiveSpawnBase[128] = 9.0;
   serpUILiveSpawnUnit[128] = " m";
   serpUILivePowerNames[130] = "EarthMonster";
   serpUILiveBaseRadius[130] = 25.0;
   serpUILiveHasPhases[130] = 1;
   serpUILiveBaseDuration[130] = 22.5;
   serpUILiveBaseCost[130] = 150.0;
   serpUILiveTextProto[130] = kbProtoUnitGetID("SerpUICarrier_Power_EarthMonster");
   serpUILiveSpawnStart[130] = 129;
   serpUILiveSpawnPrefix[129] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_129");
   serpUILiveSpawnProto[129] = kbProtoUnitGetID("EarthMonster");
   serpUILiveSpawnType[129] = cProtoStatLOS;
   serpUILiveSpawnBase[129] = 20.0;
   serpUILiveSpawnUnit[129] = " m";
   serpUILiveSpawnPrefix[130] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_130");
   serpUILiveSpawnProto[130] = kbProtoUnitGetID("EarthMonster");
   serpUILiveSpawnType[130] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[130] = 35.0;
   serpUILiveSpawnUnit[130] = " s";
   serpUILivePowerNames[131] = "Starfall";
   serpUILiveBaseRadius[131] = 17.0;
   serpUILiveHasPhases[131] = 1;
   serpUILiveBaseDuration[131] = 16.0;
   serpUILiveBaseCost[131] = 200.0;
   serpUILiveDamageProto[131] = kbProtoUnitGetID("StarfallStrikeSmall");
   serpUILiveBaseDamage[527] = 6.0;
   serpUILiveTextProto[131] = kbProtoUnitGetID("SerpUICarrier_Power_Starfall");
   serpUILiveSpawnStart[131] = 131;
   serpUILivePowerNames[132] = "Purge";
   serpUILiveBaseRadius[132] = 20.0;
   serpUILiveBaseDuration[132] = 6.0;
   serpUILiveBaseCost[132] = 150.0;
   serpUILiveTextProto[132] = kbProtoUnitGetID("SerpUICarrier_Power_Purge");
   serpUILiveSpawnStart[132] = 131;
   serpUILivePowerNames[133] = "CorruptedGround";
   serpUILiveBaseRadius[133] = 30.0;
   serpUILiveBaseDuration[133] = 20.0;
   serpUILiveBaseCost[133] = 350.0;
   serpUILiveTextProto[133] = kbProtoUnitGetID("SerpUICarrier_Power_CorruptedGround");
   serpUILiveSpawnStart[133] = 131;
   serpUILiveSpawnPrefix[131] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_131");
   serpUILiveSpawnProto[131] = kbProtoUnitGetID("TlacanexquimilliCG");
   serpUILiveSpawnType[131] = cProtoStatMaxHP;
   serpUILiveSpawnBase[131] = 175.0;
   serpUILiveSpawnPrefix[132] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_132");
   serpUILiveSpawnProto[132] = kbProtoUnitGetID("TlacanexquimilliCG");
   serpUILiveSpawnType[132] = cProtoStatLOS;
   serpUILiveSpawnBase[132] = 16.0;
   serpUILiveSpawnUnit[132] = " m";
   serpUILiveSpawnPrefix[133] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_133");
   serpUILiveSpawnProto[133] = kbProtoUnitGetID("TlacanexquimilliCG");
   serpUILiveSpawnType[133] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[133] = 5.3;
   serpUILivePowerNames[134] = "MonolithOfTlaloc";
   serpUILiveBaseRadius[134] = 4.0;
   serpUILiveBaseCost[134] = 350.0;
   serpUILiveTextProto[134] = kbProtoUnitGetID("SerpUICarrier_Power_MonolithOfTlaloc");
   serpUILiveSpawnStart[134] = 134;
   serpUILiveSpawnPrefix[134] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_134");
   serpUILiveSpawnProto[134] = kbProtoUnitGetID("MonolithOfTlaloc");
   serpUILiveSpawnType[134] = cProtoStatMaxHP;
   serpUILiveSpawnBase[134] = 2400.0;
   serpUILiveSpawnPrefix[135] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_135");
   serpUILiveSpawnProto[135] = kbProtoUnitGetID("MonolithOfTlaloc");
   serpUILiveSpawnType[135] = cProtoStatLOS;
   serpUILiveSpawnBase[135] = 25.0;
   serpUILiveSpawnUnit[135] = " m";
   serpUILivePowerNames[135] = "Volcano";
   serpUILiveBaseRadius[135] = 6.0;
   serpUILiveBaseDuration[135] = 20.0;
   serpUILiveBaseCost[135] = 350.0;
   serpUILiveTextProto[135] = kbProtoUnitGetID("SerpUICarrier_Power_Volcano");
   serpUILiveSpawnStart[135] = 136;
   serpUILiveSpawnPrefix[136] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_136");
   serpUILiveSpawnProto[136] = kbProtoUnitGetID("Volcano");
   serpUILiveSpawnType[136] = cProtoStatLOS;
   serpUILiveSpawnBase[136] = 25.0;
   serpUILiveSpawnUnit[136] = " m";
   serpUILiveSpawnPrefix[137] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_137");
   serpUILiveSpawnProto[137] = kbProtoUnitGetID("Volcano");
   serpUILiveSpawnType[137] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[137] = 20.0;
   serpUILiveSpawnUnit[137] = " s";
}
void serpUILiveLoadCatalog136()
{
   serpUILivePowerNames[136] = "AnimalSacrifice";
   serpUILiveBaseDuration[136] = 15.0;
   serpUILiveTextProto[136] = kbProtoUnitGetID("SerpUICarrier_Power_AnimalSacrifice");
   serpUILiveSpawnStart[136] = 138;
   serpUILivePowerNames[137] = "Valor_Other_Serp";
   serpUILiveBaseRadius[137] = 0.1;
   serpUILiveBaseCost[137] = 1.0;
   serpUILiveTextProto[137] = kbProtoUnitGetID("SerpUICarrier_Power_Valor_Other_Serp");
   serpUILiveSpawnStart[137] = 138;
   serpUILiveSpawnStart[138] = 138;
}
void serpUILiveInit()
{
   const int playerCount = cNumberPlayersPlusNature;
   int cellCount = playerCount * cSerpUILivePowerCount;
   int damageCellCount = cSerpUILivePowerCount * cSerpUILiveDamageCount;
   int spawnStartCount = cSerpUILivePowerCount + 1;
   int slotCellCount = playerCount * cSerpUILiveSlotCount;
   serpUILivePowerNames = new string(cSerpUILivePowerCount, "");
   serpUILivePowerIDs = new int(cSerpUILivePowerCount, -1);
   serpUILiveTextProto = new int(cSerpUILivePowerCount, -1);
   serpUILiveSpawnPrefix = new int(cSerpUILiveSpawnStatCount, -1);
   serpUILiveSpawnTail = new int(cSerpUILivePowerCount, -1);
   serpUILiveSpawnStart = new int(spawnStartCount, 0);
   serpUILiveSpawnProto = new int(cSerpUILiveSpawnStatCount, -1);
   serpUILiveSpawnType = new int(cSerpUILiveSpawnStatCount, -1);
   serpUILiveSpawnBase = new float(cSerpUILiveSpawnStatCount, 0.0);
   serpUILiveSpawnUnit = new string(cSerpUILiveSpawnStatCount, "");
   serpUILiveBaseRadius = new float(cSerpUILivePowerCount, -1.0);
   serpUILiveBaseDuration = new float(cSerpUILivePowerCount, -1.0);
   serpUILiveHasPhases = new int(cSerpUILivePowerCount, 0);
   serpUILiveBaseCost = new float(cSerpUILivePowerCount, -1.0);
   serpUILiveDamageProto = new int(cSerpUILivePowerCount, -1);
   serpUILiveBaseDamage = new float(damageCellCount, -1.0);
   serpUILiveDamageTypes = new int(cSerpUILiveDamageCount, -1);
   serpUILiveDamageTypes[0] = cXSDamageTypeHack;
   serpUILiveDamageTypes[1] = cXSDamageTypePierce;
   serpUILiveDamageTypes[2] = cXSDamageTypeCrush;
   serpUILiveDamageTypes[3] = cXSDamageTypeDivine;
   serpUILiveLoadLabels();
   serpUILiveDamageLabels = new string(cSerpUILiveDamageCount, "");
   serpUILiveDamageLabels[0] = serpUITextDamageHack;
   serpUILiveDamageLabels[1] = serpUITextDamagePierce;
   serpUILiveDamageLabels[2] = serpUITextDamageCrush;
   serpUILiveDamageLabels[3] = serpUITextDamageDivine;

   serpUILiveLoadCatalog0();
   serpUILiveLoadCatalog8();
   serpUILiveLoadCatalog16();
   serpUILiveLoadCatalog24();
   serpUILiveLoadCatalog32();
   serpUILiveLoadCatalog40();
   serpUILiveLoadCatalog48();
   serpUILiveLoadCatalog56();
   serpUILiveLoadCatalog64();
   serpUILiveLoadCatalog72();
   serpUILiveLoadCatalog80();
   serpUILiveLoadCatalog88();
   serpUILiveLoadCatalog96();
   serpUILiveLoadCatalog104();
   serpUILiveLoadCatalog112();
   serpUILiveLoadCatalog120();
   serpUILiveLoadCatalog128();
   serpUILiveLoadCatalog136();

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

string serpUILiveSpawnNumber(float value = 0.0)
{
   string number = serpUILiveNumber(value);
   if (serpUITextDecimalSeparator == ",")
   {
      int decimalPosition = xsStringFindFirst(number, ".", 0, true);
      if (decimalPosition > 0)
      {
         int fraction = decimalPosition + 1;
         int end = xsStringLength(number) - 1;
         int wholeEnd = decimalPosition - 1;
         return(xsStringSubstring(number, 0, wholeEnd) + serpUITextDecimalSeparator + xsStringSubstring(number, fraction, end));
      }
   }
   return(number);
}

string serpUILiveResolveSpawnDetails(int player = -1, int power = -1, string fallback = "")
{
   int start = serpUILiveSpawnStart[power];
   int stop = serpUILiveSpawnStart[power + 1];
   if (stop <= start)
   {
      return(fallback);
   }
   string details = "";
   for (int stat = start; stat < stop; stat++)
   {
      int prefixID = serpUILiveSpawnPrefix[stat];
      if (prefixID < 0)
      {
         return(fallback);
      }
      string prefix = kbProtoUnitGetLongRollover(player, prefixID);
      if (prefix == "")
      {
         return(fallback);
      }
      int proto = serpUILiveSpawnProto[stat];
      float value = -1.0;
      if (proto >= 0)
      {
         int statType = serpUILiveSpawnType[stat];
         value = kbPlayerGetProtoStatFloat(player, proto, statType);
      }
      string suffix = "";
      if (value < 0.0)
      {
         value = serpUILiveSpawnBase[stat];
         suffix = serpUITextBaseSuffix;
      }
      details = details + prefix + serpUILiveSpawnNumber(value) + serpUILiveSpawnUnit[stat] + suffix;
   }
   int tailID = serpUILiveSpawnTail[power];
   if (tailID >= 0)
   {
      details = details + kbProtoUnitGetLongRollover(player, tailID);
   }
   return(details);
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
            tooltip = serpUILiveAppend(tooltip, "- " + serpUILiveDamageLabels[damage] + ": " + serpUILiveNumber(liveDamage));
            continue;
         }
      }
      tooltip = serpUILiveAppend(tooltip, "- " + serpUILiveDamageLabels[damage] + ": " + serpUILiveNumber(amount) + serpUITextBaseSuffix);
   }

   float baseRadius = serpUILiveBaseRadius[power];
   if (baseRadius > 0.0)
   {
      float radius = kbGodPowerGetRadius(powerID, player);
      if (radius > 0.0)
      {
         tooltip = serpUILiveAppend(tooltip, "- " + serpUITextRadius + ": " + serpUILiveNumber(radius) + " m");
      }
      else
      {
         tooltip = serpUILiveAppend(tooltip, "- " + serpUITextRadius + ": " + serpUILiveNumber(baseRadius) + " m" + serpUITextBaseSuffix);
      }
   }

   int observed = -1;
   if (cell >= 0)
   {
      observed = serpUILiveDuration[cell];
   }
   if (observed > 0)
   {
      tooltip = serpUILiveAppend(tooltip, "- " + serpUITextObserved + ": " + observed + " ms");
   }
   else if (serpUILiveBaseDuration[power] > 0.0 && serpUILiveHasPhases[power] == 0)
   {
      tooltip = serpUILiveAppend(tooltip, "- " + serpUITextConfigured + ": " + serpUILiveNumber(serpUILiveBaseDuration[power]) + " s" + serpUITextBaseSuffix);
   }

   float recastCost = kbGodPowerGetDataCost(powerID, player);
   string recastSuffix = "";
   if (recastCost < 0.0)
   {
      recastCost = serpUILiveBaseCost[power];
      recastSuffix = serpUITextBaseSuffix;
   }
   if (recastCost >= 0.0)
   {
      tooltip = serpUILiveAppend(tooltip, "- " + serpUITextRecast + ": " + serpUILiveNumber(recastCost) + serpUITextFavor + recastSuffix);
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
      string details = serpUILiveResolveSpawnDetails(player, power, baseDetails);
      if (details != "")
      {
         tooltip = serpUILiveAppend(tooltip, details);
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
               text = serpUILiveAppend("- " + serpUITextStatueOtherValor, text);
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

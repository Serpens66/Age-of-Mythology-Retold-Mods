// Retold 100.19.18883.0, Steam 26901076.
const int cSerpUILivePowerCount = 138;
const string cSerpUILiveBoltStrike = "BoltStrike";
string serpUITextBaseSuffix = " (base value)";
string serpUITextDecimalSeparator = ".";
const int cSerpUIStatRadius = 1;
string serpUITextRadius = "Radius";
const int cSerpUIStatObserved = 2;
string serpUITextObserved = "Last observed active time";
const int cSerpUIStatConfigured = 3;
string serpUITextConfigured = "Configured duration";
const int cSerpUIStatRecast = 4;
string serpUITextRecast = "First recast cost";
string serpUITextFavor = " favor";
string serpUITextStatueOtherValor = "Non-Atlantean variant: improves the target's stats.";
const int cSerpUIStatDamageHack = 5;
string serpUITextDamageHack = "Hack damage per hit";
const int cSerpUIStatDamagePierce = 6;
string serpUITextDamagePierce = "Pierce damage per hit";
const int cSerpUIStatDamageCrush = 7;
string serpUITextDamageCrush = "Crush damage per hit";
const int cSerpUIStatDamageDivine = 8;
string serpUITextDamageDivine = "Divine damage per hit";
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
const int cSerpUILiveSpawnStatCount = 406;
const int cSerpUILiveSpawnCardCount = 72;
const int cSerpUILiveMaxSpawnCards = 4;
const int cSerpUILiveSpawnLineCount = 116;
const int cSerpUILiveMaxSpawnLines = 6;
bool serpUILiveInitialized = false;
int serpUILiveNextSample = 0;
int serpUILiveNextPublish = 0;
int serpUILivePromptEpoch = -1;
int serpUILiveBoltStrike = -1;
int serpUILiveMaxPowerID = -1;
const int cSerpUILiveSlotCount = 4;
const int cSerpUIStatueSlots = 24;
const int cSerpUILiveSpawnSinglePrompts = 3;
const int cSerpUILiveDamageCount = 4;
const int cSerpUISpawnArmor = 1;
const int cSerpUISpawnDamage = 2;
const int cSerpUISpawnActionFloat = 3;
const int cSerpUISpawnRange = 4;
const int cSerpUISpawnActionInt = 5;
const float cSerpUILivePromptSlotX = -19421.0;
const float cSerpUILivePromptMarkerZ = -19420.0;
const int cSerpUIStatMarkerZ = 40000;
const int cSerpUIStatMainY = 1024;
const int cSerpUIStatDetailY = 2048;
const int cSerpUIStatDetailTileOffset = 4096;
const int cSerpUIStatDetailLineStride = 128;
const int cSerpUIMainTileCacheSize = 24;
const int cSerpUIPromptRefreshInterval = 10000;
const string cSerpUIStatSeparator = "~|~";

string[] serpUILivePowerNames = default;
int[] serpUILivePowerIDs = default;
int[] serpUILiveIndexByID = default;
int[] serpUILiveTextProto = default;
int[] serpUILivePowerCardStart = default;
int[] serpUILiveSpawnSummary = default;
string[] serpUILiveSpawnPortrait = default;
int[] serpUILiveSpawnAge = default;
int[] serpUILiveSpawnLineStart = default;
int[] serpUILiveSpawnLineText = default;
int[] serpUILiveSpawnLineTileCount = default;
int[] serpUILiveSpawnDescription = default;
int[] serpUILiveSpawnPrefix = default;
int[] serpUILiveSpawnTail = default;
int[] serpUILiveSpawnGetter = default;
string[] serpUILiveSpawnAction = default;
int[] serpUILiveVisibleCardCount = default;
string[] serpUILiveSlotPromptText = default;
string[] serpUILiveCardPromptText = default;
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
string[] serpUILiveStatIcons = default;
int[] serpUILiveDamageStyles = default;
int[] serpUILiveMainTileCount = default;
int[] serpUILiveCardTileCount = default;
int serpUILiveDetailTileCacheSize = 0;
int serpUILiveMainTileCacheCells = 0;
string[] serpUILiveTileText = default;
int[] serpUILiveTileY = default;
int[] serpUILiveTileStyle = default;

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
   serpUILivePowerCardStart[0] = 0;
   serpUILivePowerNames[1] = "Sentinel";
   serpUILiveBaseCost[1] = 60.0;
   serpUILiveTextProto[1] = kbProtoUnitGetID("SerpUICarrier_Power_Sentinel");
   serpUILivePowerCardStart[1] = 0;
   serpUILiveSpawnLineStart[0] = 0;
   serpUILiveSpawnDescription[0] = kbProtoUnitGetID("Sentinel");
   serpUILiveSpawnSummary[0] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_0");
   serpUILiveSpawnPortrait[0] = "/resources/greek/player_color/units/sentinel_icon.png";
   serpUILiveSpawnLineText[0] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_0");
   serpUILiveSpawnStart[0] = 0;
   serpUILiveSpawnLineTileCount[0] = 5;
   serpUILiveSpawnPrefix[0] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_0");
   serpUILiveSpawnProto[0] = kbProtoUnitGetID("Sentinel");
   serpUILiveSpawnType[0] = cProtoStatMaxHP;
   serpUILiveSpawnBase[0] = 250.0;
   serpUILiveSpawnPrefix[1] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_1");
   serpUILiveSpawnProto[1] = kbProtoUnitGetID("Sentinel");
   serpUILiveSpawnType[1] = cProtoStatLOS;
   serpUILiveSpawnBase[1] = 26.0;
   serpUILiveSpawnUnit[1] = " m";
   serpUILiveSpawnPrefix[2] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_2");
   serpUILiveSpawnProto[2] = kbProtoUnitGetID("Sentinel");
   serpUILiveSpawnGetter[2] = cSerpUISpawnArmor;
   serpUILiveSpawnType[2] = cProtoStatArmorHack;
   serpUILiveSpawnBase[2] = 50.0;
   serpUILiveSpawnUnit[2] = "%";
   serpUILiveSpawnPrefix[3] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_3");
   serpUILiveSpawnProto[3] = kbProtoUnitGetID("Sentinel");
   serpUILiveSpawnGetter[3] = cSerpUISpawnArmor;
   serpUILiveSpawnType[3] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[3] = 90.0;
   serpUILiveSpawnUnit[3] = "%";
   serpUILiveSpawnPrefix[4] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_4");
   serpUILiveSpawnProto[4] = kbProtoUnitGetID("Sentinel");
   serpUILiveSpawnGetter[4] = cSerpUISpawnArmor;
   serpUILiveSpawnType[4] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[4] = 10.0;
   serpUILiveSpawnUnit[4] = "%";
   serpUILiveSpawnTail[0] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_0");
   serpUILiveSpawnLineText[1] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_1");
   serpUILiveSpawnStart[1] = 5;
   serpUILiveSpawnLineTileCount[1] = 4;
   serpUILiveSpawnPrefix[5] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_5");
   serpUILiveSpawnProto[5] = kbProtoUnitGetID("Sentinel");
   serpUILiveSpawnGetter[5] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[5] = "RangedAttack";
   serpUILiveSpawnType[5] = cXSDamageTypePierce;
   serpUILiveSpawnBase[5] = 20.0;
   serpUILiveSpawnPrefix[6] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_6");
   serpUILiveSpawnProto[6] = kbProtoUnitGetID("Sentinel");
   serpUILiveSpawnGetter[6] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[6] = "RangedAttack";
   serpUILiveSpawnType[6] = cActionStatROF;
   serpUILiveSpawnBase[6] = 2.0;
   serpUILiveSpawnUnit[6] = " s";
   serpUILiveSpawnPrefix[7] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_7");
   serpUILiveSpawnProto[7] = kbProtoUnitGetID("Sentinel");
   serpUILiveSpawnGetter[7] = cSerpUISpawnRange;
   serpUILiveSpawnAction[7] = "RangedAttack";
   serpUILiveSpawnType[7] = -1;
   serpUILiveSpawnBase[7] = 18.0;
   serpUILiveSpawnUnit[7] = " m";
   serpUILiveSpawnTail[1] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_1");
   serpUILivePowerNames[2] = "Lure";
   serpUILiveBaseCost[2] = 20.0;
   serpUILiveTextProto[2] = kbProtoUnitGetID("SerpUICarrier_Power_Lure");
   serpUILivePowerCardStart[2] = 1;
   serpUILiveSpawnLineStart[1] = 2;
   serpUILiveSpawnDescription[1] = kbProtoUnitGetID("Lure");
   serpUILiveSpawnSummary[1] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_1");
   serpUILiveSpawnPortrait[1] = "/resources/greek/static_color/buildings/lure_icon.png";
   serpUILiveSpawnLineText[2] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_2");
   serpUILiveSpawnStart[2] = 8;
   serpUILiveSpawnLineTileCount[2] = 5;
   serpUILiveSpawnPrefix[8] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_8");
   serpUILiveSpawnProto[8] = kbProtoUnitGetID("Lure");
   serpUILiveSpawnType[8] = cProtoStatMaxHP;
   serpUILiveSpawnBase[8] = 400.0;
   serpUILiveSpawnPrefix[9] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_9");
   serpUILiveSpawnProto[9] = kbProtoUnitGetID("Lure");
   serpUILiveSpawnType[9] = cProtoStatLOS;
   serpUILiveSpawnBase[9] = 15.0;
   serpUILiveSpawnUnit[9] = " m";
   serpUILiveSpawnPrefix[10] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_10");
   serpUILiveSpawnProto[10] = kbProtoUnitGetID("Lure");
   serpUILiveSpawnGetter[10] = cSerpUISpawnArmor;
   serpUILiveSpawnType[10] = cProtoStatArmorHack;
   serpUILiveSpawnBase[10] = 30.0;
   serpUILiveSpawnUnit[10] = "%";
   serpUILiveSpawnPrefix[11] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_11");
   serpUILiveSpawnProto[11] = kbProtoUnitGetID("Lure");
   serpUILiveSpawnGetter[11] = cSerpUISpawnArmor;
   serpUILiveSpawnType[11] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[11] = 50.0;
   serpUILiveSpawnUnit[11] = "%";
   serpUILiveSpawnPrefix[12] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_12");
   serpUILiveSpawnProto[12] = kbProtoUnitGetID("Lure");
   serpUILiveSpawnGetter[12] = cSerpUISpawnArmor;
   serpUILiveSpawnType[12] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[12] = 5.0;
   serpUILiveSpawnUnit[12] = "%";
   serpUILiveSpawnTail[2] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_2");
   serpUILiveSpawnLineStart[2] = 3;
   serpUILiveSpawnDescription[2] = kbProtoUnitGetID("Chicken");
   serpUILiveSpawnSummary[2] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_2");
   serpUILiveSpawnPortrait[2] = "/resources/nature/animals/land/chicken_icon.png";
   serpUILiveSpawnLineText[3] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_3");
   serpUILiveSpawnStart[3] = 13;
   serpUILiveSpawnLineTileCount[3] = 7;
   serpUILiveSpawnPrefix[13] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_13");
   serpUILiveSpawnProto[13] = kbProtoUnitGetID("Chicken");
   serpUILiveSpawnType[13] = cProtoStatMaxHP;
   serpUILiveSpawnBase[13] = 4.0;
   serpUILiveSpawnPrefix[14] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_14");
   serpUILiveSpawnProto[14] = kbProtoUnitGetID("Chicken");
   serpUILiveSpawnType[14] = cProtoStatLOS;
   serpUILiveSpawnBase[14] = 10.0;
   serpUILiveSpawnUnit[14] = " m";
   serpUILiveSpawnPrefix[15] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_15");
   serpUILiveSpawnProto[15] = kbProtoUnitGetID("Chicken");
   serpUILiveSpawnType[15] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[15] = 1.8;
   serpUILiveSpawnPrefix[16] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_16");
   serpUILiveSpawnProto[16] = kbProtoUnitGetID("Chicken");
   serpUILiveSpawnGetter[16] = cSerpUISpawnArmor;
   serpUILiveSpawnType[16] = cProtoStatArmorHack;
   serpUILiveSpawnBase[16] = 10.0;
   serpUILiveSpawnUnit[16] = "%";
   serpUILiveSpawnPrefix[17] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_17");
   serpUILiveSpawnProto[17] = kbProtoUnitGetID("Chicken");
   serpUILiveSpawnGetter[17] = cSerpUISpawnArmor;
   serpUILiveSpawnType[17] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[17] = 0.0;
   serpUILiveSpawnUnit[17] = "%";
   serpUILiveSpawnPrefix[18] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_18");
   serpUILiveSpawnProto[18] = kbProtoUnitGetID("Chicken");
   serpUILiveSpawnGetter[18] = cSerpUISpawnArmor;
   serpUILiveSpawnType[18] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[18] = 99.0;
   serpUILiveSpawnUnit[18] = "%";
   serpUILiveSpawnTail[3] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_3");
   serpUILivePowerNames[3] = "Restoration";
   serpUILiveBaseRadius[3] = 25.0;
   serpUILiveBaseDuration[3] = 6.0;
   serpUILiveBaseCost[3] = 125.0;
   serpUILiveTextProto[3] = kbProtoUnitGetID("SerpUICarrier_Power_Restoration");
   serpUILivePowerCardStart[3] = 3;
   serpUILivePowerNames[4] = "CeaseFire";
   serpUILiveBaseDuration[4] = 30.0;
   serpUILiveBaseCost[4] = 75.0;
   serpUILiveTextProto[4] = kbProtoUnitGetID("SerpUICarrier_Power_CeaseFire");
   serpUILivePowerCardStart[4] = 3;
   serpUILivePowerNames[5] = "Pestilence";
   serpUILiveBaseRadius[5] = 50.0;
   serpUILiveBaseDuration[5] = 60.0;
   serpUILiveBaseCost[5] = 50.0;
   serpUILiveTextProto[5] = kbProtoUnitGetID("SerpUICarrier_Power_Pestilence");
   serpUILivePowerCardStart[5] = 3;
   serpUILivePowerNames[6] = "UnderworldInvasion";
   serpUILiveBaseDuration[6] = 180.0;
   serpUILiveBaseCost[6] = 350.0;
   serpUILiveTextProto[6] = kbProtoUnitGetID("SerpUICarrier_Power_UnderworldInvasion");
   serpUILivePowerCardStart[6] = 3;
   serpUILiveSpawnLineStart[3] = 4;
   serpUILiveSpawnSummary[3] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_3");
   serpUILiveSpawnPortrait[3] = "/resources/greek_demeter/static_color/god_powers/underworld_invasion_icon.png";
   serpUILivePowerNames[7] = "Bronze";
   serpUILiveBaseRadius[7] = 30.0;
   serpUILiveBaseDuration[7] = 40.0;
   serpUILiveBaseCost[7] = 150.0;
   serpUILiveTextProto[7] = kbProtoUnitGetID("SerpUICarrier_Power_Bronze");
   serpUILivePowerCardStart[7] = 4;
}
void serpUILiveLoadCatalog8()
{
   serpUILivePowerNames[8] = "Curse";
   serpUILiveBaseRadius[8] = 20.0;
   serpUILiveBaseCost[8] = 125.0;
   serpUILiveTextProto[8] = kbProtoUnitGetID("SerpUICarrier_Power_Curse");
   serpUILivePowerCardStart[8] = 4;
   serpUILivePowerNames[9] = "UnderworldPassage";
   serpUILiveBaseCost[9] = 200.0;
   serpUILiveTextProto[9] = kbProtoUnitGetID("SerpUICarrier_Power_UnderworldPassage");
   serpUILivePowerCardStart[9] = 4;
   serpUILiveSpawnLineStart[4] = 4;
   serpUILiveSpawnDescription[4] = kbProtoUnitGetID("UnderworldPassage");
   serpUILiveSpawnSummary[4] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_4");
   serpUILiveSpawnPortrait[4] = "/resources/greek/static_color/god_powers/underworld_passage_icon.png";
   serpUILiveSpawnLineText[4] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_4");
   serpUILiveSpawnStart[4] = 19;
   serpUILiveSpawnLineTileCount[4] = 5;
   serpUILiveSpawnPrefix[19] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_19");
   serpUILiveSpawnProto[19] = kbProtoUnitGetID("UnderworldPassage");
   serpUILiveSpawnType[19] = cProtoStatMaxHP;
   serpUILiveSpawnBase[19] = 1800.0;
   serpUILiveSpawnPrefix[20] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_20");
   serpUILiveSpawnProto[20] = kbProtoUnitGetID("UnderworldPassage");
   serpUILiveSpawnType[20] = cProtoStatLOS;
   serpUILiveSpawnBase[20] = 18.0;
   serpUILiveSpawnUnit[20] = " m";
   serpUILiveSpawnPrefix[21] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_21");
   serpUILiveSpawnProto[21] = kbProtoUnitGetID("UnderworldPassage");
   serpUILiveSpawnGetter[21] = cSerpUISpawnArmor;
   serpUILiveSpawnType[21] = cProtoStatArmorHack;
   serpUILiveSpawnBase[21] = 40.0;
   serpUILiveSpawnUnit[21] = "%";
   serpUILiveSpawnPrefix[22] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_22");
   serpUILiveSpawnProto[22] = kbProtoUnitGetID("UnderworldPassage");
   serpUILiveSpawnGetter[22] = cSerpUISpawnArmor;
   serpUILiveSpawnType[22] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[22] = 80.0;
   serpUILiveSpawnUnit[22] = "%";
   serpUILiveSpawnPrefix[23] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_23");
   serpUILiveSpawnProto[23] = kbProtoUnitGetID("UnderworldPassage");
   serpUILiveSpawnGetter[23] = cSerpUISpawnArmor;
   serpUILiveSpawnType[23] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[23] = 5.0;
   serpUILiveSpawnUnit[23] = "%";
   serpUILiveSpawnTail[4] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_4");
   serpUILivePowerNames[10] = "PlentyVault";
   serpUILiveBaseCost[10] = 300.0;
   serpUILiveTextProto[10] = kbProtoUnitGetID("SerpUICarrier_Power_PlentyVault");
   serpUILivePowerCardStart[10] = 5;
   serpUILiveSpawnLineStart[5] = 5;
   serpUILiveSpawnDescription[5] = kbProtoUnitGetID("PlentyVault");
   serpUILiveSpawnSummary[5] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_5");
   serpUILiveSpawnPortrait[5] = "/resources/greek/static_color/god_powers/plenty_vault_icon.png";
   serpUILiveSpawnLineText[5] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_5");
   serpUILiveSpawnStart[5] = 24;
   serpUILiveSpawnLineTileCount[5] = 1;
   serpUILiveSpawnPrefix[24] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_24");
   serpUILiveSpawnProto[24] = kbProtoUnitGetID("PlentyVault");
   serpUILiveSpawnType[24] = cProtoStatLOS;
   serpUILiveSpawnBase[24] = 9.0;
   serpUILiveSpawnUnit[24] = " m";
   serpUILiveSpawnTail[5] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_5");
   serpUILivePowerNames[11] = "LightningStorm";
   serpUILiveBaseRadius[11] = 40.0;
   serpUILiveHasPhases[11] = 1;
   serpUILiveBaseDuration[11] = 15.0;
   serpUILiveBaseCost[11] = 350.0;
   serpUILiveDamageProto[11] = kbProtoUnitGetID("LightningStrike");
   serpUILiveBaseDamage[47] = 100.0;
   serpUILiveTextProto[11] = kbProtoUnitGetID("SerpUICarrier_Power_LightningStorm");
   serpUILivePowerCardStart[11] = 6;
   serpUILivePowerNames[12] = "Earthquake";
   serpUILiveBaseRadius[12] = 35.0;
   serpUILiveBaseDuration[12] = 12.0;
   serpUILiveBaseCost[12] = 350.0;
   serpUILiveDamageProto[12] = kbProtoUnitGetID("Earthquake");
   serpUILiveBaseDamage[50] = 55.0;
   serpUILiveTextProto[12] = kbProtoUnitGetID("SerpUICarrier_Power_Earthquake");
   serpUILivePowerCardStart[12] = 6;
   serpUILivePowerNames[13] = "Wither";
   serpUILiveBaseDuration[13] = 60.0;
   serpUILiveBaseCost[13] = 100.0;
   serpUILiveTextProto[13] = kbProtoUnitGetID("SerpUICarrier_Power_Wither");
   serpUILivePowerCardStart[13] = 6;
   serpUILivePowerNames[14] = "ArcadianMeadow";
   serpUILiveBaseRadius[14] = 25.0;
   serpUILiveBaseDuration[14] = 75.0;
   serpUILiveBaseCost[14] = 100.0;
   serpUILiveTextProto[14] = kbProtoUnitGetID("SerpUICarrier_Power_ArcadianMeadow");
   serpUILivePowerCardStart[14] = 6;
   serpUILivePowerNames[15] = "CommunalHearth";
   serpUILiveBaseCost[15] = 125.0;
   serpUILiveTextProto[15] = kbProtoUnitGetID("SerpUICarrier_Power_CommunalHearth");
   serpUILivePowerCardStart[15] = 6;
   serpUILiveSpawnLineStart[6] = 6;
   serpUILiveSpawnDescription[6] = kbProtoUnitGetID("CommunalHearth");
   serpUILiveSpawnSummary[6] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_6");
   serpUILiveSpawnPortrait[6] = "/resources/greek_demeter/static_color/god_powers/communal_hearth_icon.png";
   serpUILiveSpawnLineText[6] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_6");
   serpUILiveSpawnStart[6] = 25;
   serpUILiveSpawnLineTileCount[6] = 5;
   serpUILiveSpawnPrefix[25] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_25");
   serpUILiveSpawnProto[25] = kbProtoUnitGetID("CommunalHearth");
   serpUILiveSpawnType[25] = cProtoStatMaxHP;
   serpUILiveSpawnBase[25] = 900.0;
   serpUILiveSpawnPrefix[26] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_26");
   serpUILiveSpawnProto[26] = kbProtoUnitGetID("CommunalHearth");
   serpUILiveSpawnType[26] = cProtoStatLOS;
   serpUILiveSpawnBase[26] = 24.0;
   serpUILiveSpawnUnit[26] = " m";
   serpUILiveSpawnPrefix[27] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_27");
   serpUILiveSpawnProto[27] = kbProtoUnitGetID("CommunalHearth");
   serpUILiveSpawnGetter[27] = cSerpUISpawnArmor;
   serpUILiveSpawnType[27] = cProtoStatArmorHack;
   serpUILiveSpawnBase[27] = 50.0;
   serpUILiveSpawnUnit[27] = "%";
   serpUILiveSpawnPrefix[28] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_28");
   serpUILiveSpawnProto[28] = kbProtoUnitGetID("CommunalHearth");
   serpUILiveSpawnGetter[28] = cSerpUISpawnArmor;
   serpUILiveSpawnType[28] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[28] = 90.0;
   serpUILiveSpawnUnit[28] = "%";
   serpUILiveSpawnPrefix[29] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_29");
   serpUILiveSpawnProto[29] = kbProtoUnitGetID("CommunalHearth");
   serpUILiveSpawnGetter[29] = cSerpUISpawnArmor;
   serpUILiveSpawnType[29] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[29] = 10.0;
   serpUILiveSpawnUnit[29] = "%";
   serpUILiveSpawnTail[6] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_6");
}
void serpUILiveLoadCatalog16()
{
   serpUILivePowerNames[16] = "Rain";
   serpUILiveBaseRadius[16] = 12.0;
   serpUILiveBaseDuration[16] = 50.0;
   serpUILiveBaseCost[16] = 30.0;
   serpUILiveTextProto[16] = kbProtoUnitGetID("SerpUICarrier_Power_Rain");
   serpUILivePowerCardStart[16] = 7;
   serpUILivePowerNames[17] = "Prosperity";
   serpUILiveBaseRadius[17] = 12.0;
   serpUILiveBaseDuration[17] = 75.0;
   serpUILiveBaseCost[17] = 60.0;
   serpUILiveTextProto[17] = kbProtoUnitGetID("SerpUICarrier_Power_Prosperity");
   serpUILivePowerCardStart[17] = 7;
   serpUILivePowerNames[18] = "Vision";
   serpUILiveBaseDuration[18] = 20.0;
   serpUILiveBaseCost[18] = 40.0;
   serpUILiveTextProto[18] = kbProtoUnitGetID("SerpUICarrier_Power_Vision");
   serpUILivePowerCardStart[18] = 7;
   serpUILiveSpawnLineStart[7] = 7;
   serpUILiveSpawnSummary[7] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_7");
   serpUILiveSpawnPortrait[7] = "/resources/egyptian/static_color/god_powers/vision_icon.png";
   serpUILiveSpawnLineText[7] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_7");
   serpUILiveSpawnStart[7] = 30;
   serpUILiveSpawnLineTileCount[7] = 2;
   serpUILiveSpawnPrefix[30] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_30");
   serpUILiveSpawnProto[30] = kbProtoUnitGetID("VisionRevealer");
   serpUILiveSpawnType[30] = cProtoStatLOS;
   serpUILiveSpawnBase[30] = 10.0;
   serpUILiveSpawnUnit[30] = " m";
   serpUILiveSpawnTail[7] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_7");
   serpUILivePowerNames[19] = "Eclipse";
   serpUILiveHasPhases[19] = 1;
   serpUILiveBaseDuration[19] = 49.0;
   serpUILiveBaseCost[19] = 90.0;
   serpUILiveTextProto[19] = kbProtoUnitGetID("SerpUICarrier_Power_Eclipse");
   serpUILivePowerCardStart[19] = 8;
   serpUILivePowerNames[20] = "ShiftingSands";
   serpUILiveBaseRadius[20] = 10.0;
   serpUILiveBaseCost[20] = 40.0;
   serpUILiveTextProto[20] = kbProtoUnitGetID("SerpUICarrier_Power_ShiftingSands");
   serpUILivePowerCardStart[20] = 8;
   serpUILivePowerNames[21] = "PlagueOfSerpents";
   serpUILiveBaseDuration[21] = 18.0;
   serpUILiveBaseCost[21] = 60.0;
   serpUILiveTextProto[21] = kbProtoUnitGetID("SerpUICarrier_Power_PlagueOfSerpents");
   serpUILivePowerCardStart[21] = 8;
   serpUILiveSpawnLineStart[8] = 8;
   serpUILiveSpawnDescription[8] = kbProtoUnitGetID("Serpent");
   serpUILiveSpawnSummary[8] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_8");
   serpUILiveSpawnPortrait[8] = "/resources/egyptian/player_color/units/serpent_icon.png";
   serpUILiveSpawnLineText[8] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_8");
   serpUILiveSpawnStart[8] = 31;
   serpUILiveSpawnLineTileCount[8] = 6;
   serpUILiveSpawnPrefix[31] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_31");
   serpUILiveSpawnProto[31] = kbProtoUnitGetID("Serpent");
   serpUILiveSpawnType[31] = cProtoStatMaxHP;
   serpUILiveSpawnBase[31] = 50.0;
   serpUILiveSpawnPrefix[32] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_32");
   serpUILiveSpawnProto[32] = kbProtoUnitGetID("Serpent");
   serpUILiveSpawnType[32] = cProtoStatLOS;
   serpUILiveSpawnBase[32] = 16.0;
   serpUILiveSpawnUnit[32] = " m";
   serpUILiveSpawnPrefix[33] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_33");
   serpUILiveSpawnProto[33] = kbProtoUnitGetID("Serpent");
   serpUILiveSpawnType[33] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[33] = 4.0;
   serpUILiveSpawnPrefix[34] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_34");
   serpUILiveSpawnProto[34] = kbProtoUnitGetID("Serpent");
   serpUILiveSpawnGetter[34] = cSerpUISpawnArmor;
   serpUILiveSpawnType[34] = cProtoStatArmorHack;
   serpUILiveSpawnBase[34] = 15.0;
   serpUILiveSpawnUnit[34] = "%";
   serpUILiveSpawnPrefix[35] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_35");
   serpUILiveSpawnProto[35] = kbProtoUnitGetID("Serpent");
   serpUILiveSpawnGetter[35] = cSerpUISpawnArmor;
   serpUILiveSpawnType[35] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[35] = 10.0;
   serpUILiveSpawnUnit[35] = "%";
   serpUILiveSpawnPrefix[36] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_36");
   serpUILiveSpawnProto[36] = kbProtoUnitGetID("Serpent");
   serpUILiveSpawnGetter[36] = cSerpUISpawnArmor;
   serpUILiveSpawnType[36] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[36] = 99.0;
   serpUILiveSpawnUnit[36] = "%";
   serpUILiveSpawnTail[8] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_8");
   serpUILiveSpawnLineText[9] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_9");
   serpUILiveSpawnStart[9] = 37;
   serpUILiveSpawnLineTileCount[9] = 6;
   serpUILiveSpawnPrefix[37] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_37");
   serpUILiveSpawnProto[37] = kbProtoUnitGetID("Serpent");
   serpUILiveSpawnGetter[37] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[37] = "HandAttack";
   serpUILiveSpawnType[37] = cXSDamageTypeHack;
   serpUILiveSpawnBase[37] = 5.0;
   serpUILiveSpawnPrefix[38] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_38");
   serpUILiveSpawnProto[38] = kbProtoUnitGetID("Serpent");
   serpUILiveSpawnGetter[38] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[38] = "HandAttack";
   serpUILiveSpawnType[38] = cActionStatROF;
   serpUILiveSpawnBase[38] = 1.2;
   serpUILiveSpawnUnit[38] = " s";
   serpUILiveSpawnPrefix[39] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_39");
   serpUILiveSpawnProto[39] = kbProtoUnitGetID("Serpent");
   serpUILiveSpawnGetter[39] = cSerpUISpawnRange;
   serpUILiveSpawnAction[39] = "HandAttack";
   serpUILiveSpawnType[39] = -1;
   serpUILiveSpawnBase[39] = 0.75;
   serpUILiveSpawnUnit[39] = " m";
   serpUILiveSpawnTail[9] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_9");
   serpUILiveSpawnLineStart[9] = 10;
   serpUILiveSpawnDescription[9] = kbProtoUnitGetID("SeaSnake");
   serpUILiveSpawnSummary[9] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_9");
   serpUILiveSpawnPortrait[9] = "/resources/egyptian/player_color/units/sea_snake_icon.png";
   serpUILiveSpawnLineText[10] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_10");
   serpUILiveSpawnStart[10] = 40;
   serpUILiveSpawnLineTileCount[10] = 6;
   serpUILiveSpawnPrefix[40] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_40");
   serpUILiveSpawnProto[40] = kbProtoUnitGetID("SeaSnake");
   serpUILiveSpawnType[40] = cProtoStatMaxHP;
   serpUILiveSpawnBase[40] = 50.0;
   serpUILiveSpawnPrefix[41] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_41");
   serpUILiveSpawnProto[41] = kbProtoUnitGetID("SeaSnake");
   serpUILiveSpawnType[41] = cProtoStatLOS;
   serpUILiveSpawnBase[41] = 16.0;
   serpUILiveSpawnUnit[41] = " m";
   serpUILiveSpawnPrefix[42] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_42");
   serpUILiveSpawnProto[42] = kbProtoUnitGetID("SeaSnake");
   serpUILiveSpawnType[42] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[42] = 5.3;
   serpUILiveSpawnPrefix[43] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_43");
   serpUILiveSpawnProto[43] = kbProtoUnitGetID("SeaSnake");
   serpUILiveSpawnGetter[43] = cSerpUISpawnArmor;
   serpUILiveSpawnType[43] = cProtoStatArmorHack;
   serpUILiveSpawnBase[43] = 5.0;
   serpUILiveSpawnUnit[43] = "%";
   serpUILiveSpawnPrefix[44] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_44");
   serpUILiveSpawnProto[44] = kbProtoUnitGetID("SeaSnake");
   serpUILiveSpawnGetter[44] = cSerpUISpawnArmor;
   serpUILiveSpawnType[44] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[44] = 20.0;
   serpUILiveSpawnUnit[44] = "%";
   serpUILiveSpawnPrefix[45] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_45");
   serpUILiveSpawnProto[45] = kbProtoUnitGetID("SeaSnake");
   serpUILiveSpawnGetter[45] = cSerpUISpawnArmor;
   serpUILiveSpawnType[45] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[45] = 50.0;
   serpUILiveSpawnUnit[45] = "%";
   serpUILiveSpawnTail[10] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_10");
   serpUILiveSpawnLineText[11] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_11");
   serpUILiveSpawnStart[11] = 46;
   serpUILiveSpawnLineTileCount[11] = 4;
   serpUILiveSpawnPrefix[46] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_46");
   serpUILiveSpawnProto[46] = kbProtoUnitGetID("SeaSnake");
   serpUILiveSpawnGetter[46] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[46] = "HandAttack";
   serpUILiveSpawnType[46] = cXSDamageTypeHack;
   serpUILiveSpawnBase[46] = 9.0;
   serpUILiveSpawnPrefix[47] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_47");
   serpUILiveSpawnProto[47] = kbProtoUnitGetID("SeaSnake");
   serpUILiveSpawnGetter[47] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[47] = "HandAttack";
   serpUILiveSpawnType[47] = cActionStatROF;
   serpUILiveSpawnBase[47] = 1.3;
   serpUILiveSpawnUnit[47] = " s";
   serpUILiveSpawnPrefix[48] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_48");
   serpUILiveSpawnProto[48] = kbProtoUnitGetID("SeaSnake");
   serpUILiveSpawnGetter[48] = cSerpUISpawnRange;
   serpUILiveSpawnAction[48] = "HandAttack";
   serpUILiveSpawnType[48] = -1;
   serpUILiveSpawnBase[48] = 3.0;
   serpUILiveSpawnUnit[48] = " m";
   serpUILiveSpawnTail[11] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_11");
   serpUILivePowerNames[22] = "LocustSwarm";
   serpUILiveBaseDuration[22] = 20.0;
   serpUILiveBaseCost[22] = 75.0;
   serpUILiveTextProto[22] = kbProtoUnitGetID("SerpUICarrier_Power_LocustSwarm");
   serpUILivePowerCardStart[22] = 10;
   serpUILiveSpawnLineStart[10] = 12;
   serpUILiveSpawnSummary[10] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_10");
   serpUILiveSpawnPortrait[10] = "/resources/egyptian/static_color/god_powers/locust_swarm_icon.png";
   serpUILiveSpawnLineText[12] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_12");
   serpUILiveSpawnStart[12] = 49;
   serpUILiveSpawnLineTileCount[12] = 2;
   serpUILiveSpawnPrefix[49] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_49");
   serpUILiveSpawnProto[49] = kbProtoUnitGetID("LocustSwarm");
   serpUILiveSpawnType[49] = cProtoStatLOS;
   serpUILiveSpawnBase[49] = 6.0;
   serpUILiveSpawnUnit[49] = " m";
   serpUILiveSpawnPrefix[50] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_50");
   serpUILiveSpawnProto[50] = kbProtoUnitGetID("LocustSwarm");
   serpUILiveSpawnType[50] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[50] = 3.0;
   serpUILiveSpawnTail[12] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_12");
   serpUILivePowerNames[23] = "Ancestors";
   serpUILiveBaseDuration[23] = 55.0;
   serpUILiveBaseCost[23] = 100.0;
   serpUILiveTextProto[23] = kbProtoUnitGetID("SerpUICarrier_Power_Ancestors");
   serpUILivePowerCardStart[23] = 11;
   serpUILiveSpawnLineStart[11] = 13;
   serpUILiveSpawnDescription[11] = kbProtoUnitGetID("Minion");
   serpUILiveSpawnSummary[11] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_11");
   serpUILiveSpawnPortrait[11] = "/resources/egyptian/player_color/units/minion_icon.png";
   serpUILiveSpawnLineText[13] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_13");
   serpUILiveSpawnStart[13] = 51;
   serpUILiveSpawnLineTileCount[13] = 7;
   serpUILiveSpawnPrefix[51] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_51");
   serpUILiveSpawnProto[51] = kbProtoUnitGetID("Minion");
   serpUILiveSpawnType[51] = cProtoStatMaxHP;
   serpUILiveSpawnBase[51] = 140.0;
   serpUILiveSpawnPrefix[52] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_52");
   serpUILiveSpawnProto[52] = kbProtoUnitGetID("Minion");
   serpUILiveSpawnType[52] = cProtoStatLOS;
   serpUILiveSpawnBase[52] = 16.0;
   serpUILiveSpawnUnit[52] = " m";
   serpUILiveSpawnPrefix[53] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_53");
   serpUILiveSpawnProto[53] = kbProtoUnitGetID("Minion");
   serpUILiveSpawnType[53] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[53] = 60.0;
   serpUILiveSpawnUnit[53] = " s";
   serpUILiveSpawnPrefix[54] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_54");
   serpUILiveSpawnProto[54] = kbProtoUnitGetID("Minion");
   serpUILiveSpawnType[54] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[54] = 4.75;
   serpUILiveSpawnPrefix[55] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_55");
   serpUILiveSpawnProto[55] = kbProtoUnitGetID("Minion");
   serpUILiveSpawnGetter[55] = cSerpUISpawnArmor;
   serpUILiveSpawnType[55] = cProtoStatArmorHack;
   serpUILiveSpawnBase[55] = 35.0;
   serpUILiveSpawnUnit[55] = "%";
   serpUILiveSpawnPrefix[56] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_56");
   serpUILiveSpawnProto[56] = kbProtoUnitGetID("Minion");
   serpUILiveSpawnGetter[56] = cSerpUISpawnArmor;
   serpUILiveSpawnType[56] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[56] = 40.0;
   serpUILiveSpawnUnit[56] = "%";
   serpUILiveSpawnPrefix[57] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_57");
   serpUILiveSpawnProto[57] = kbProtoUnitGetID("Minion");
   serpUILiveSpawnGetter[57] = cSerpUISpawnArmor;
   serpUILiveSpawnType[57] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[57] = 80.0;
   serpUILiveSpawnUnit[57] = "%";
   serpUILiveSpawnTail[13] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_13");
   serpUILiveSpawnLineText[14] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_14");
   serpUILiveSpawnStart[14] = 58;
   serpUILiveSpawnLineTileCount[14] = 6;
   serpUILiveSpawnPrefix[58] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_58");
   serpUILiveSpawnProto[58] = kbProtoUnitGetID("Minion");
   serpUILiveSpawnGetter[58] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[58] = "HandAttack";
   serpUILiveSpawnType[58] = cXSDamageTypeHack;
   serpUILiveSpawnBase[58] = 10.0;
   serpUILiveSpawnPrefix[59] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_59");
   serpUILiveSpawnProto[59] = kbProtoUnitGetID("Minion");
   serpUILiveSpawnGetter[59] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[59] = "HandAttack";
   serpUILiveSpawnType[59] = cActionStatROF;
   serpUILiveSpawnBase[59] = 0.9;
   serpUILiveSpawnUnit[59] = " s";
   serpUILiveSpawnPrefix[60] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_60");
   serpUILiveSpawnProto[60] = kbProtoUnitGetID("Minion");
   serpUILiveSpawnGetter[60] = cSerpUISpawnRange;
   serpUILiveSpawnAction[60] = "HandAttack";
   serpUILiveSpawnType[60] = -1;
   serpUILiveSpawnBase[60] = 0.5;
   serpUILiveSpawnUnit[60] = " m";
   serpUILiveSpawnTail[14] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_14");
   serpUILiveSpawnLineStart[12] = 15;
   serpUILiveSpawnDescription[12] = kbProtoUnitGetID("LostShip");
   serpUILiveSpawnSummary[12] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_12");
   serpUILiveSpawnPortrait[12] = "/resources/egyptian/player_color/units/lost_ship_icon.png";
   serpUILiveSpawnLineText[15] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_15");
   serpUILiveSpawnStart[15] = 61;
   serpUILiveSpawnLineTileCount[15] = 7;
   serpUILiveSpawnPrefix[61] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_61");
   serpUILiveSpawnProto[61] = kbProtoUnitGetID("LostShip");
   serpUILiveSpawnType[61] = cProtoStatMaxHP;
   serpUILiveSpawnBase[61] = 200.0;
   serpUILiveSpawnPrefix[62] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_62");
   serpUILiveSpawnProto[62] = kbProtoUnitGetID("LostShip");
   serpUILiveSpawnType[62] = cProtoStatLOS;
   serpUILiveSpawnBase[62] = 24.0;
   serpUILiveSpawnUnit[62] = " m";
   serpUILiveSpawnPrefix[63] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_63");
   serpUILiveSpawnProto[63] = kbProtoUnitGetID("LostShip");
   serpUILiveSpawnType[63] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[63] = 60.0;
   serpUILiveSpawnUnit[63] = " s";
   serpUILiveSpawnPrefix[64] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_64");
   serpUILiveSpawnProto[64] = kbProtoUnitGetID("LostShip");
   serpUILiveSpawnType[64] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[64] = 6.0;
   serpUILiveSpawnPrefix[65] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_65");
   serpUILiveSpawnProto[65] = kbProtoUnitGetID("LostShip");
   serpUILiveSpawnGetter[65] = cSerpUISpawnArmor;
   serpUILiveSpawnType[65] = cProtoStatArmorHack;
   serpUILiveSpawnBase[65] = 25.0;
   serpUILiveSpawnUnit[65] = "%";
   serpUILiveSpawnPrefix[66] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_66");
   serpUILiveSpawnProto[66] = kbProtoUnitGetID("LostShip");
   serpUILiveSpawnGetter[66] = cSerpUISpawnArmor;
   serpUILiveSpawnType[66] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[66] = 15.0;
   serpUILiveSpawnUnit[66] = "%";
   serpUILiveSpawnPrefix[67] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_67");
   serpUILiveSpawnProto[67] = kbProtoUnitGetID("LostShip");
   serpUILiveSpawnGetter[67] = cSerpUISpawnArmor;
   serpUILiveSpawnType[67] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[67] = 5.0;
   serpUILiveSpawnUnit[67] = "%";
   serpUILiveSpawnTail[15] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_15");
   serpUILiveSpawnLineText[16] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_16");
   serpUILiveSpawnStart[16] = 68;
   serpUILiveSpawnLineTileCount[16] = 5;
   serpUILiveSpawnPrefix[68] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_68");
   serpUILiveSpawnProto[68] = kbProtoUnitGetID("LostShip");
   serpUILiveSpawnGetter[68] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[68] = "RangedAttack";
   serpUILiveSpawnType[68] = cXSDamageTypePierce;
   serpUILiveSpawnBase[68] = 8.0;
   serpUILiveSpawnPrefix[69] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_69");
   serpUILiveSpawnProto[69] = kbProtoUnitGetID("LostShip");
   serpUILiveSpawnGetter[69] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[69] = "RangedAttack";
   serpUILiveSpawnType[69] = cActionStatROF;
   serpUILiveSpawnBase[69] = 1.5;
   serpUILiveSpawnUnit[69] = " s";
   serpUILiveSpawnPrefix[70] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_70");
   serpUILiveSpawnProto[70] = kbProtoUnitGetID("LostShip");
   serpUILiveSpawnGetter[70] = cSerpUISpawnRange;
   serpUILiveSpawnAction[70] = "RangedAttack";
   serpUILiveSpawnType[70] = -1;
   serpUILiveSpawnBase[70] = 12.0;
   serpUILiveSpawnUnit[70] = " m";
   serpUILiveSpawnPrefix[71] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_71");
   serpUILiveSpawnProto[71] = kbProtoUnitGetID("LostShip");
   serpUILiveSpawnGetter[71] = cSerpUISpawnActionInt;
   serpUILiveSpawnAction[71] = "RangedAttack";
   serpUILiveSpawnType[71] = cActionStatNumberProjectiles;
   serpUILiveSpawnBase[71] = 3.0;
   serpUILiveSpawnTail[16] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_16");
}
void serpUILiveLoadCatalog24()
{
   serpUILivePowerNames[24] = "Citadel";
   serpUILiveBaseRadius[24] = 3.0;
   serpUILiveBaseCost[24] = 150.0;
   serpUILiveTextProto[24] = kbProtoUnitGetID("SerpUICarrier_Power_Citadel");
   serpUILivePowerCardStart[24] = 13;
   serpUILivePowerNames[25] = "SonOfOsiris";
   serpUILiveBaseRadius[25] = 2.0;
   serpUILiveBaseCost[25] = 350.0;
   serpUILiveTextProto[25] = kbProtoUnitGetID("SerpUICarrier_Power_SonOfOsiris");
   serpUILivePowerCardStart[25] = 13;
   serpUILivePowerNames[26] = "Meteor";
   serpUILiveBaseRadius[26] = 25.0;
   serpUILiveHasPhases[26] = 1;
   serpUILiveBaseDuration[26] = 15.0;
   serpUILiveBaseCost[26] = 350.0;
   serpUILiveTextProto[26] = kbProtoUnitGetID("SerpUICarrier_Power_Meteor");
   serpUILivePowerCardStart[26] = 13;
   serpUILivePowerNames[27] = "Tornado";
   serpUILiveBaseDuration[27] = 20.0;
   serpUILiveBaseCost[27] = 350.0;
   serpUILiveTextProto[27] = kbProtoUnitGetID("SerpUICarrier_Power_Tornado");
   serpUILivePowerCardStart[27] = 13;
   serpUILiveSpawnLineStart[13] = 17;
   serpUILiveSpawnSummary[13] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_13");
   serpUILiveSpawnPortrait[13] = "/resources/egyptian/static_color/god_powers/tornado_icon.png";
   serpUILiveSpawnLineText[17] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_17");
   serpUILiveSpawnStart[17] = 72;
   serpUILiveSpawnLineTileCount[17] = 2;
   serpUILiveSpawnPrefix[72] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_72");
   serpUILiveSpawnProto[72] = kbProtoUnitGetID("Tornado");
   serpUILiveSpawnType[72] = cProtoStatLOS;
   serpUILiveSpawnBase[72] = 25.0;
   serpUILiveSpawnUnit[72] = " m";
   serpUILiveSpawnPrefix[73] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_73");
   serpUILiveSpawnProto[73] = kbProtoUnitGetID("Tornado");
   serpUILiveSpawnType[73] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[73] = 5.0;
   serpUILiveSpawnTail[17] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_17");
   serpUILivePowerNames[28] = "DwarvenMine";
   serpUILiveBaseCost[28] = 75.0;
   serpUILiveTextProto[28] = kbProtoUnitGetID("SerpUICarrier_Power_DwarvenMine");
   serpUILivePowerCardStart[28] = 14;
   serpUILiveSpawnLineStart[14] = 18;
   serpUILiveSpawnDescription[14] = kbProtoUnitGetID("MineDwarvenLarge");
   serpUILiveSpawnSummary[14] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_14");
   serpUILiveSpawnPortrait[14] = "/resources/norse/static_color/god_powers/dwarven_mine_icon.png";
   serpUILiveSpawnLineText[18] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_18");
   serpUILiveSpawnStart[18] = 74;
   serpUILiveSpawnLineTileCount[18] = 2;
   serpUILiveSpawnPrefix[74] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_74");
   serpUILiveSpawnProto[74] = kbProtoUnitGetID("MineDwarvenLarge");
   serpUILiveSpawnType[74] = cProtoStatLOS;
   serpUILiveSpawnBase[74] = 18.0;
   serpUILiveSpawnUnit[74] = " m";
   serpUILiveSpawnTail[18] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_18");
   serpUILivePowerNames[29] = "Spy";
   serpUILiveBaseCost[29] = 30.0;
   serpUILiveTextProto[29] = kbProtoUnitGetID("SerpUICarrier_Power_Spy");
   serpUILivePowerCardStart[29] = 15;
   serpUILiveSpawnLineStart[15] = 19;
   serpUILiveSpawnSummary[15] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_15");
   serpUILiveSpawnPortrait[15] = "/resources/norse/static_color/god_powers/spy_icon.png";
   serpUILiveSpawnLineText[19] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_19");
   serpUILiveSpawnStart[19] = 75;
   serpUILiveSpawnLineTileCount[19] = 1;
   serpUILiveSpawnPrefix[75] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_75");
   serpUILiveSpawnProto[75] = kbProtoUnitGetID("SpyEye");
   serpUILiveSpawnType[75] = cProtoStatLOS;
   serpUILiveSpawnBase[75] = 27.0;
   serpUILiveSpawnUnit[75] = " m";
   serpUILiveSpawnTail[19] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_19");
   serpUILivePowerNames[30] = "GreatHunt";
   serpUILiveBaseRadius[30] = 10.0;
   serpUILiveBaseCost[30] = 25.0;
   serpUILiveTextProto[30] = kbProtoUnitGetID("SerpUICarrier_Power_GreatHunt");
   serpUILivePowerCardStart[30] = 16;
   serpUILiveSpawnLineStart[16] = 20;
   serpUILiveSpawnDescription[16] = kbProtoUnitGetID("Elk");
   serpUILiveSpawnSummary[16] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_16");
   serpUILiveSpawnPortrait[16] = "/resources/nature/animals/land/elk_icon.png";
   serpUILiveSpawnLineText[20] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_20");
   serpUILiveSpawnStart[20] = 76;
   serpUILiveSpawnLineTileCount[20] = 7;
   serpUILiveSpawnPrefix[76] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_76");
   serpUILiveSpawnProto[76] = kbProtoUnitGetID("Elk");
   serpUILiveSpawnType[76] = cProtoStatMaxHP;
   serpUILiveSpawnBase[76] = 20.0;
   serpUILiveSpawnPrefix[77] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_77");
   serpUILiveSpawnProto[77] = kbProtoUnitGetID("Elk");
   serpUILiveSpawnType[77] = cProtoStatLOS;
   serpUILiveSpawnBase[77] = 16.0;
   serpUILiveSpawnUnit[77] = " m";
   serpUILiveSpawnPrefix[78] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_78");
   serpUILiveSpawnProto[78] = kbProtoUnitGetID("Elk");
   serpUILiveSpawnType[78] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[78] = 2.2;
   serpUILiveSpawnPrefix[79] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_79");
   serpUILiveSpawnProto[79] = kbProtoUnitGetID("Elk");
   serpUILiveSpawnGetter[79] = cSerpUISpawnArmor;
   serpUILiveSpawnType[79] = cProtoStatArmorHack;
   serpUILiveSpawnBase[79] = 35.0;
   serpUILiveSpawnUnit[79] = "%";
   serpUILiveSpawnPrefix[80] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_80");
   serpUILiveSpawnProto[80] = kbProtoUnitGetID("Elk");
   serpUILiveSpawnGetter[80] = cSerpUISpawnArmor;
   serpUILiveSpawnType[80] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[80] = 0.0;
   serpUILiveSpawnUnit[80] = "%";
   serpUILiveSpawnPrefix[81] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_81");
   serpUILiveSpawnProto[81] = kbProtoUnitGetID("Elk");
   serpUILiveSpawnGetter[81] = cSerpUISpawnArmor;
   serpUILiveSpawnType[81] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[81] = 99.0;
   serpUILiveSpawnUnit[81] = "%";
   serpUILiveSpawnTail[20] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_20");
   serpUILivePowerNames[31] = "Gullinbursti";
   serpUILiveBaseRadius[31] = 25.0;
   serpUILiveBaseCost[31] = 300.0;
   serpUILiveTextProto[31] = kbProtoUnitGetID("SerpUICarrier_Power_Gullinbursti");
   serpUILivePowerCardStart[31] = 17;
   serpUILiveSpawnLineStart[17] = 21;
   serpUILiveSpawnAge[17] = 0;
   serpUILiveSpawnDescription[17] = kbProtoUnitGetID("GullinBurstiArchaic");
   serpUILiveSpawnSummary[17] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_17");
   serpUILiveSpawnPortrait[17] = "/resources/norse_freyr/player_color/units/gullinbursti_icon.png";
   serpUILiveSpawnLineText[21] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_21");
   serpUILiveSpawnStart[21] = 82;
   serpUILiveSpawnLineTileCount[21] = 7;
   serpUILiveSpawnPrefix[82] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_82");
   serpUILiveSpawnProto[82] = kbProtoUnitGetID("GullinBurstiArchaic");
   serpUILiveSpawnType[82] = cProtoStatMaxHP;
   serpUILiveSpawnBase[82] = 350.0;
   serpUILiveSpawnPrefix[83] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_83");
   serpUILiveSpawnProto[83] = kbProtoUnitGetID("GullinBurstiArchaic");
   serpUILiveSpawnType[83] = cProtoStatLOS;
   serpUILiveSpawnBase[83] = 16.0;
   serpUILiveSpawnUnit[83] = " m";
   serpUILiveSpawnPrefix[84] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_84");
   serpUILiveSpawnProto[84] = kbProtoUnitGetID("GullinBurstiArchaic");
   serpUILiveSpawnType[84] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[84] = 40.0;
   serpUILiveSpawnUnit[84] = " s";
   serpUILiveSpawnPrefix[85] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_85");
   serpUILiveSpawnProto[85] = kbProtoUnitGetID("GullinBurstiArchaic");
   serpUILiveSpawnType[85] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[85] = 6.5;
   serpUILiveSpawnPrefix[86] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_86");
   serpUILiveSpawnProto[86] = kbProtoUnitGetID("GullinBurstiArchaic");
   serpUILiveSpawnGetter[86] = cSerpUISpawnArmor;
   serpUILiveSpawnType[86] = cProtoStatArmorHack;
   serpUILiveSpawnBase[86] = 35.0;
   serpUILiveSpawnUnit[86] = "%";
   serpUILiveSpawnPrefix[87] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_87");
   serpUILiveSpawnProto[87] = kbProtoUnitGetID("GullinBurstiArchaic");
   serpUILiveSpawnGetter[87] = cSerpUISpawnArmor;
   serpUILiveSpawnType[87] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[87] = 50.0;
   serpUILiveSpawnUnit[87] = "%";
   serpUILiveSpawnPrefix[88] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_88");
   serpUILiveSpawnProto[88] = kbProtoUnitGetID("GullinBurstiArchaic");
   serpUILiveSpawnGetter[88] = cSerpUISpawnArmor;
   serpUILiveSpawnType[88] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[88] = 99.0;
   serpUILiveSpawnUnit[88] = "%";
   serpUILiveSpawnTail[21] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_21");
   serpUILiveSpawnLineText[22] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_22");
   serpUILiveSpawnStart[22] = 89;
   serpUILiveSpawnLineTileCount[22] = 8;
   serpUILiveSpawnPrefix[89] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_89");
   serpUILiveSpawnProto[89] = kbProtoUnitGetID("GullinBurstiArchaic");
   serpUILiveSpawnGetter[89] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[89] = "HandAttack";
   serpUILiveSpawnType[89] = cXSDamageTypeHack;
   serpUILiveSpawnBase[89] = 15.0;
   serpUILiveSpawnPrefix[90] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_90");
   serpUILiveSpawnProto[90] = kbProtoUnitGetID("GullinBurstiArchaic");
   serpUILiveSpawnGetter[90] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[90] = "HandAttack";
   serpUILiveSpawnType[90] = cXSDamageTypeCrush;
   serpUILiveSpawnBase[90] = 5.0;
   serpUILiveSpawnPrefix[91] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_91");
   serpUILiveSpawnProto[91] = kbProtoUnitGetID("GullinBurstiArchaic");
   serpUILiveSpawnGetter[91] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[91] = "HandAttack";
   serpUILiveSpawnType[91] = cActionStatROF;
   serpUILiveSpawnBase[91] = 0.9;
   serpUILiveSpawnUnit[91] = " s";
   serpUILiveSpawnPrefix[92] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_92");
   serpUILiveSpawnProto[92] = kbProtoUnitGetID("GullinBurstiArchaic");
   serpUILiveSpawnGetter[92] = cSerpUISpawnRange;
   serpUILiveSpawnAction[92] = "HandAttack";
   serpUILiveSpawnType[92] = -1;
   serpUILiveSpawnBase[92] = 1.0;
   serpUILiveSpawnUnit[92] = " m";
   serpUILiveSpawnPrefix[93] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_93");
   serpUILiveSpawnProto[93] = kbProtoUnitGetID("GullinBurstiArchaic");
   serpUILiveSpawnGetter[93] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[93] = "HandAttack";
   serpUILiveSpawnType[93] = cActionStatDamageArea;
   serpUILiveSpawnBase[93] = 2.5;
   serpUILiveSpawnUnit[93] = " m";
   serpUILiveSpawnTail[22] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_22");
   serpUILiveSpawnLineStart[18] = 23;
   serpUILiveSpawnAge[18] = 1;
   serpUILiveSpawnDescription[18] = kbProtoUnitGetID("GullinBurstiClassical");
   serpUILiveSpawnSummary[18] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_18");
   serpUILiveSpawnPortrait[18] = "/resources/norse_freyr/player_color/units/gullinbursti_icon.png";
   serpUILiveSpawnLineText[23] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_23");
   serpUILiveSpawnStart[23] = 94;
   serpUILiveSpawnLineTileCount[23] = 7;
   serpUILiveSpawnPrefix[94] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_94");
   serpUILiveSpawnProto[94] = kbProtoUnitGetID("GullinBurstiClassical");
   serpUILiveSpawnType[94] = cProtoStatMaxHP;
   serpUILiveSpawnBase[94] = 400.0;
   serpUILiveSpawnPrefix[95] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_95");
   serpUILiveSpawnProto[95] = kbProtoUnitGetID("GullinBurstiClassical");
   serpUILiveSpawnType[95] = cProtoStatLOS;
   serpUILiveSpawnBase[95] = 16.0;
   serpUILiveSpawnUnit[95] = " m";
   serpUILiveSpawnPrefix[96] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_96");
   serpUILiveSpawnProto[96] = kbProtoUnitGetID("GullinBurstiClassical");
   serpUILiveSpawnType[96] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[96] = 40.0;
   serpUILiveSpawnUnit[96] = " s";
   serpUILiveSpawnPrefix[97] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_97");
   serpUILiveSpawnProto[97] = kbProtoUnitGetID("GullinBurstiClassical");
   serpUILiveSpawnType[97] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[97] = 6.5;
   serpUILiveSpawnPrefix[98] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_98");
   serpUILiveSpawnProto[98] = kbProtoUnitGetID("GullinBurstiClassical");
   serpUILiveSpawnGetter[98] = cSerpUISpawnArmor;
   serpUILiveSpawnType[98] = cProtoStatArmorHack;
   serpUILiveSpawnBase[98] = 35.0;
   serpUILiveSpawnUnit[98] = "%";
   serpUILiveSpawnPrefix[99] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_99");
   serpUILiveSpawnProto[99] = kbProtoUnitGetID("GullinBurstiClassical");
   serpUILiveSpawnGetter[99] = cSerpUISpawnArmor;
   serpUILiveSpawnType[99] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[99] = 50.0;
   serpUILiveSpawnUnit[99] = "%";
   serpUILiveSpawnPrefix[100] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_100");
   serpUILiveSpawnProto[100] = kbProtoUnitGetID("GullinBurstiClassical");
   serpUILiveSpawnGetter[100] = cSerpUISpawnArmor;
   serpUILiveSpawnType[100] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[100] = 99.0;
   serpUILiveSpawnUnit[100] = "%";
   serpUILiveSpawnTail[23] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_23");
   serpUILiveSpawnLineText[24] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_24");
   serpUILiveSpawnStart[24] = 101;
   serpUILiveSpawnLineTileCount[24] = 8;
   serpUILiveSpawnPrefix[101] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_101");
   serpUILiveSpawnProto[101] = kbProtoUnitGetID("GullinBurstiClassical");
   serpUILiveSpawnGetter[101] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[101] = "HandAttack";
   serpUILiveSpawnType[101] = cXSDamageTypeHack;
   serpUILiveSpawnBase[101] = 30.0;
   serpUILiveSpawnPrefix[102] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_102");
   serpUILiveSpawnProto[102] = kbProtoUnitGetID("GullinBurstiClassical");
   serpUILiveSpawnGetter[102] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[102] = "HandAttack";
   serpUILiveSpawnType[102] = cXSDamageTypeCrush;
   serpUILiveSpawnBase[102] = 10.0;
   serpUILiveSpawnPrefix[103] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_103");
   serpUILiveSpawnProto[103] = kbProtoUnitGetID("GullinBurstiClassical");
   serpUILiveSpawnGetter[103] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[103] = "HandAttack";
   serpUILiveSpawnType[103] = cActionStatROF;
   serpUILiveSpawnBase[103] = 0.9;
   serpUILiveSpawnUnit[103] = " s";
   serpUILiveSpawnPrefix[104] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_104");
   serpUILiveSpawnProto[104] = kbProtoUnitGetID("GullinBurstiClassical");
   serpUILiveSpawnGetter[104] = cSerpUISpawnRange;
   serpUILiveSpawnAction[104] = "HandAttack";
   serpUILiveSpawnType[104] = -1;
   serpUILiveSpawnBase[104] = 1.0;
   serpUILiveSpawnUnit[104] = " m";
   serpUILiveSpawnPrefix[105] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_105");
   serpUILiveSpawnProto[105] = kbProtoUnitGetID("GullinBurstiClassical");
   serpUILiveSpawnGetter[105] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[105] = "HandAttack";
   serpUILiveSpawnType[105] = cActionStatDamageArea;
   serpUILiveSpawnBase[105] = 2.5;
   serpUILiveSpawnUnit[105] = " m";
   serpUILiveSpawnTail[24] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_24");
   serpUILiveSpawnLineStart[19] = 25;
   serpUILiveSpawnAge[19] = 2;
   serpUILiveSpawnDescription[19] = kbProtoUnitGetID("GullinBurstiHeroic");
   serpUILiveSpawnSummary[19] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_19");
   serpUILiveSpawnPortrait[19] = "/resources/norse_freyr/player_color/units/gullinbursti_icon.png";
   serpUILiveSpawnLineText[25] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_25");
   serpUILiveSpawnStart[25] = 106;
   serpUILiveSpawnLineTileCount[25] = 7;
   serpUILiveSpawnPrefix[106] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_106");
   serpUILiveSpawnProto[106] = kbProtoUnitGetID("GullinBurstiHeroic");
   serpUILiveSpawnType[106] = cProtoStatMaxHP;
   serpUILiveSpawnBase[106] = 500.0;
   serpUILiveSpawnPrefix[107] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_107");
   serpUILiveSpawnProto[107] = kbProtoUnitGetID("GullinBurstiHeroic");
   serpUILiveSpawnType[107] = cProtoStatLOS;
   serpUILiveSpawnBase[107] = 16.0;
   serpUILiveSpawnUnit[107] = " m";
   serpUILiveSpawnPrefix[108] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_108");
   serpUILiveSpawnProto[108] = kbProtoUnitGetID("GullinBurstiHeroic");
   serpUILiveSpawnType[108] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[108] = 45.0;
   serpUILiveSpawnUnit[108] = " s";
   serpUILiveSpawnPrefix[109] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_109");
   serpUILiveSpawnProto[109] = kbProtoUnitGetID("GullinBurstiHeroic");
   serpUILiveSpawnType[109] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[109] = 6.5;
   serpUILiveSpawnPrefix[110] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_110");
   serpUILiveSpawnProto[110] = kbProtoUnitGetID("GullinBurstiHeroic");
   serpUILiveSpawnGetter[110] = cSerpUISpawnArmor;
   serpUILiveSpawnType[110] = cProtoStatArmorHack;
   serpUILiveSpawnBase[110] = 40.0;
   serpUILiveSpawnUnit[110] = "%";
   serpUILiveSpawnPrefix[111] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_111");
   serpUILiveSpawnProto[111] = kbProtoUnitGetID("GullinBurstiHeroic");
   serpUILiveSpawnGetter[111] = cSerpUISpawnArmor;
   serpUILiveSpawnType[111] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[111] = 60.0;
   serpUILiveSpawnUnit[111] = "%";
   serpUILiveSpawnPrefix[112] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_112");
   serpUILiveSpawnProto[112] = kbProtoUnitGetID("GullinBurstiHeroic");
   serpUILiveSpawnGetter[112] = cSerpUISpawnArmor;
   serpUILiveSpawnType[112] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[112] = 99.0;
   serpUILiveSpawnUnit[112] = "%";
   serpUILiveSpawnTail[25] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_25");
   serpUILiveSpawnLineText[26] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_26");
   serpUILiveSpawnStart[26] = 113;
   serpUILiveSpawnLineTileCount[26] = 8;
   serpUILiveSpawnPrefix[113] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_113");
   serpUILiveSpawnProto[113] = kbProtoUnitGetID("GullinBurstiHeroic");
   serpUILiveSpawnGetter[113] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[113] = "HandAttack";
   serpUILiveSpawnType[113] = cXSDamageTypeHack;
   serpUILiveSpawnBase[113] = 45.0;
   serpUILiveSpawnPrefix[114] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_114");
   serpUILiveSpawnProto[114] = kbProtoUnitGetID("GullinBurstiHeroic");
   serpUILiveSpawnGetter[114] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[114] = "HandAttack";
   serpUILiveSpawnType[114] = cXSDamageTypeCrush;
   serpUILiveSpawnBase[114] = 15.0;
   serpUILiveSpawnPrefix[115] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_115");
   serpUILiveSpawnProto[115] = kbProtoUnitGetID("GullinBurstiHeroic");
   serpUILiveSpawnGetter[115] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[115] = "HandAttack";
   serpUILiveSpawnType[115] = cActionStatROF;
   serpUILiveSpawnBase[115] = 0.9;
   serpUILiveSpawnUnit[115] = " s";
   serpUILiveSpawnPrefix[116] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_116");
   serpUILiveSpawnProto[116] = kbProtoUnitGetID("GullinBurstiHeroic");
   serpUILiveSpawnGetter[116] = cSerpUISpawnRange;
   serpUILiveSpawnAction[116] = "HandAttack";
   serpUILiveSpawnType[116] = -1;
   serpUILiveSpawnBase[116] = 1.0;
   serpUILiveSpawnUnit[116] = " m";
   serpUILiveSpawnPrefix[117] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_117");
   serpUILiveSpawnProto[117] = kbProtoUnitGetID("GullinBurstiHeroic");
   serpUILiveSpawnGetter[117] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[117] = "HandAttack";
   serpUILiveSpawnType[117] = cActionStatDamageArea;
   serpUILiveSpawnBase[117] = 2.5;
   serpUILiveSpawnUnit[117] = " m";
   serpUILiveSpawnTail[26] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_26");
   serpUILiveSpawnLineStart[20] = 27;
   serpUILiveSpawnAge[20] = 3;
   serpUILiveSpawnDescription[20] = kbProtoUnitGetID("GullinBurstiMythic");
   serpUILiveSpawnSummary[20] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_20");
   serpUILiveSpawnPortrait[20] = "/resources/norse_freyr/player_color/units/gullinbursti_icon.png";
   serpUILiveSpawnLineText[27] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_27");
   serpUILiveSpawnStart[27] = 118;
   serpUILiveSpawnLineTileCount[27] = 7;
   serpUILiveSpawnPrefix[118] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_118");
   serpUILiveSpawnProto[118] = kbProtoUnitGetID("GullinBurstiMythic");
   serpUILiveSpawnType[118] = cProtoStatMaxHP;
   serpUILiveSpawnBase[118] = 600.0;
   serpUILiveSpawnPrefix[119] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_119");
   serpUILiveSpawnProto[119] = kbProtoUnitGetID("GullinBurstiMythic");
   serpUILiveSpawnType[119] = cProtoStatLOS;
   serpUILiveSpawnBase[119] = 16.0;
   serpUILiveSpawnUnit[119] = " m";
   serpUILiveSpawnPrefix[120] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_120");
   serpUILiveSpawnProto[120] = kbProtoUnitGetID("GullinBurstiMythic");
   serpUILiveSpawnType[120] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[120] = 50.0;
   serpUILiveSpawnUnit[120] = " s";
   serpUILiveSpawnPrefix[121] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_121");
   serpUILiveSpawnProto[121] = kbProtoUnitGetID("GullinBurstiMythic");
   serpUILiveSpawnType[121] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[121] = 6.5;
   serpUILiveSpawnPrefix[122] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_122");
   serpUILiveSpawnProto[122] = kbProtoUnitGetID("GullinBurstiMythic");
   serpUILiveSpawnGetter[122] = cSerpUISpawnArmor;
   serpUILiveSpawnType[122] = cProtoStatArmorHack;
   serpUILiveSpawnBase[122] = 50.0;
   serpUILiveSpawnUnit[122] = "%";
   serpUILiveSpawnPrefix[123] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_123");
   serpUILiveSpawnProto[123] = kbProtoUnitGetID("GullinBurstiMythic");
   serpUILiveSpawnGetter[123] = cSerpUISpawnArmor;
   serpUILiveSpawnType[123] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[123] = 65.0;
   serpUILiveSpawnUnit[123] = "%";
   serpUILiveSpawnPrefix[124] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_124");
   serpUILiveSpawnProto[124] = kbProtoUnitGetID("GullinBurstiMythic");
   serpUILiveSpawnGetter[124] = cSerpUISpawnArmor;
   serpUILiveSpawnType[124] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[124] = 99.0;
   serpUILiveSpawnUnit[124] = "%";
   serpUILiveSpawnTail[27] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_27");
   serpUILiveSpawnLineText[28] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_28");
   serpUILiveSpawnStart[28] = 125;
   serpUILiveSpawnLineTileCount[28] = 8;
   serpUILiveSpawnPrefix[125] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_125");
   serpUILiveSpawnProto[125] = kbProtoUnitGetID("GullinBurstiMythic");
   serpUILiveSpawnGetter[125] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[125] = "HandAttack";
   serpUILiveSpawnType[125] = cXSDamageTypeHack;
   serpUILiveSpawnBase[125] = 60.0;
   serpUILiveSpawnPrefix[126] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_126");
   serpUILiveSpawnProto[126] = kbProtoUnitGetID("GullinBurstiMythic");
   serpUILiveSpawnGetter[126] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[126] = "HandAttack";
   serpUILiveSpawnType[126] = cXSDamageTypeCrush;
   serpUILiveSpawnBase[126] = 20.0;
   serpUILiveSpawnPrefix[127] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_127");
   serpUILiveSpawnProto[127] = kbProtoUnitGetID("GullinBurstiMythic");
   serpUILiveSpawnGetter[127] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[127] = "HandAttack";
   serpUILiveSpawnType[127] = cActionStatROF;
   serpUILiveSpawnBase[127] = 0.9;
   serpUILiveSpawnUnit[127] = " s";
   serpUILiveSpawnPrefix[128] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_128");
   serpUILiveSpawnProto[128] = kbProtoUnitGetID("GullinBurstiMythic");
   serpUILiveSpawnGetter[128] = cSerpUISpawnRange;
   serpUILiveSpawnAction[128] = "HandAttack";
   serpUILiveSpawnType[128] = -1;
   serpUILiveSpawnBase[128] = 1.0;
   serpUILiveSpawnUnit[128] = " m";
   serpUILiveSpawnPrefix[129] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_129");
   serpUILiveSpawnProto[129] = kbProtoUnitGetID("GullinBurstiMythic");
   serpUILiveSpawnGetter[129] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[129] = "HandAttack";
   serpUILiveSpawnType[129] = cActionStatDamageArea;
   serpUILiveSpawnBase[129] = 2.5;
   serpUILiveSpawnUnit[129] = " m";
   serpUILiveSpawnTail[28] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_28");
}
void serpUILiveLoadCatalog32()
{
   serpUILivePowerNames[32] = "ForestFire";
   serpUILiveBaseDuration[32] = 30.0;
   serpUILiveBaseCost[32] = 125.0;
   serpUILiveDamageProto[32] = kbProtoUnitGetID("ForestFire");
   serpUILiveBaseDamage[131] = 0.6;
   serpUILiveTextProto[32] = kbProtoUnitGetID("SerpUICarrier_Power_ForestFire");
   serpUILivePowerCardStart[32] = 21;
   serpUILivePowerNames[33] = "HealingSpring";
   serpUILiveBaseCost[33] = 100.0;
   serpUILiveTextProto[33] = kbProtoUnitGetID("SerpUICarrier_Power_HealingSpring");
   serpUILivePowerCardStart[33] = 21;
   serpUILiveSpawnLineStart[21] = 29;
   serpUILiveSpawnDescription[21] = kbProtoUnitGetID("HealingSpring");
   serpUILiveSpawnSummary[21] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_21");
   serpUILiveSpawnPortrait[21] = "/resources/norse/static_color/buildings/healing_spring_icon.png";
   serpUILiveSpawnLineText[29] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_29");
   serpUILiveSpawnStart[29] = 130;
   serpUILiveSpawnLineTileCount[29] = 2;
   serpUILiveSpawnPrefix[130] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_130");
   serpUILiveSpawnProto[130] = kbProtoUnitGetID("HealingSpring");
   serpUILiveSpawnType[130] = cProtoStatMaxHP;
   serpUILiveSpawnBase[130] = 2000.0;
   serpUILiveSpawnPrefix[131] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_131");
   serpUILiveSpawnProto[131] = kbProtoUnitGetID("HealingSpring");
   serpUILiveSpawnType[131] = cProtoStatLOS;
   serpUILiveSpawnBase[131] = 5.0;
   serpUILiveSpawnUnit[131] = " m";
   serpUILiveSpawnTail[29] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_29");
   serpUILivePowerNames[34] = "Undermine";
   serpUILiveBaseDuration[34] = 15.0;
   serpUILiveBaseCost[34] = 50.0;
   serpUILiveDamageProto[34] = kbProtoUnitGetID("UndermineDamage");
   serpUILiveBaseDamage[138] = 10.0;
   serpUILiveTextProto[34] = kbProtoUnitGetID("SerpUICarrier_Power_Undermine");
   serpUILivePowerCardStart[34] = 22;
   serpUILiveSpawnLineStart[22] = 30;
   serpUILiveSpawnSummary[22] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_22");
   serpUILiveSpawnPortrait[22] = "/resources/in_game/serpui_stat_multiplier.png";
   serpUILiveSpawnLineText[30] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_30");
   serpUILiveSpawnStart[30] = 132;
   serpUILiveSpawnLineTileCount[30] = 3;
   serpUILiveSpawnLineText[31] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_31");
   serpUILiveSpawnStart[31] = 132;
   serpUILiveSpawnLineTileCount[31] = 2;
   serpUILivePowerNames[35] = "AsgardianBastion";
   serpUILiveBaseCost[35] = 100.0;
   serpUILiveTextProto[35] = kbProtoUnitGetID("SerpUICarrier_Power_AsgardianBastion");
   serpUILivePowerCardStart[35] = 23;
   serpUILiveSpawnLineStart[23] = 32;
   serpUILiveSpawnDescription[23] = kbProtoUnitGetID("AsgardianHillFort");
   serpUILiveSpawnSummary[23] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_23");
   serpUILiveSpawnPortrait[23] = "/resources/norse_freyr/static_color/buildings/asgardian_hill_fort_icon.png";
   serpUILiveSpawnLineText[32] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_32");
   serpUILiveSpawnStart[32] = 132;
   serpUILiveSpawnLineTileCount[32] = 5;
   serpUILiveSpawnPrefix[132] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_132");
   serpUILiveSpawnProto[132] = kbProtoUnitGetID("AsgardianHillFort");
   serpUILiveSpawnType[132] = cProtoStatMaxHP;
   serpUILiveSpawnBase[132] = 2700.0;
   serpUILiveSpawnPrefix[133] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_133");
   serpUILiveSpawnProto[133] = kbProtoUnitGetID("AsgardianHillFort");
   serpUILiveSpawnType[133] = cProtoStatLOS;
   serpUILiveSpawnBase[133] = 26.0;
   serpUILiveSpawnUnit[133] = " m";
   serpUILiveSpawnPrefix[134] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_134");
   serpUILiveSpawnProto[134] = kbProtoUnitGetID("AsgardianHillFort");
   serpUILiveSpawnGetter[134] = cSerpUISpawnArmor;
   serpUILiveSpawnType[134] = cProtoStatArmorHack;
   serpUILiveSpawnBase[134] = 50.0;
   serpUILiveSpawnUnit[134] = "%";
   serpUILiveSpawnPrefix[135] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_135");
   serpUILiveSpawnProto[135] = kbProtoUnitGetID("AsgardianHillFort");
   serpUILiveSpawnGetter[135] = cSerpUISpawnArmor;
   serpUILiveSpawnType[135] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[135] = 90.0;
   serpUILiveSpawnUnit[135] = "%";
   serpUILiveSpawnPrefix[136] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_136");
   serpUILiveSpawnProto[136] = kbProtoUnitGetID("AsgardianHillFort");
   serpUILiveSpawnGetter[136] = cSerpUISpawnArmor;
   serpUILiveSpawnType[136] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[136] = 5.0;
   serpUILiveSpawnUnit[136] = "%";
   serpUILiveSpawnTail[32] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_32");
   serpUILiveSpawnLineText[33] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_33");
   serpUILiveSpawnStart[33] = 137;
   serpUILiveSpawnLineTileCount[33] = 7;
   serpUILiveSpawnPrefix[137] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_137");
   serpUILiveSpawnProto[137] = kbProtoUnitGetID("AsgardianHillFort");
   serpUILiveSpawnGetter[137] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[137] = "RangedAttack";
   serpUILiveSpawnType[137] = cXSDamageTypePierce;
   serpUILiveSpawnBase[137] = 10.0;
   serpUILiveSpawnPrefix[138] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_138");
   serpUILiveSpawnProto[138] = kbProtoUnitGetID("AsgardianHillFort");
   serpUILiveSpawnGetter[138] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[138] = "RangedAttack";
   serpUILiveSpawnType[138] = cActionStatROF;
   serpUILiveSpawnBase[138] = 1.0;
   serpUILiveSpawnUnit[138] = " s";
   serpUILiveSpawnPrefix[139] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_139");
   serpUILiveSpawnProto[139] = kbProtoUnitGetID("AsgardianHillFort");
   serpUILiveSpawnGetter[139] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[139] = "RangedAttack";
   serpUILiveSpawnType[139] = cActionStatMinimumRange;
   serpUILiveSpawnBase[139] = 4.0;
   serpUILiveSpawnUnit[139] = " m";
   serpUILiveSpawnPrefix[140] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_140");
   serpUILiveSpawnProto[140] = kbProtoUnitGetID("AsgardianHillFort");
   serpUILiveSpawnGetter[140] = cSerpUISpawnRange;
   serpUILiveSpawnAction[140] = "RangedAttack";
   serpUILiveSpawnType[140] = -1;
   serpUILiveSpawnBase[140] = 22.0;
   serpUILiveSpawnUnit[140] = " m";
   serpUILiveSpawnTail[33] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_33");
   serpUILiveSpawnLineText[34] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_34");
   serpUILiveSpawnStart[34] = 141;
   serpUILiveSpawnLineTileCount[34] = 5;
   serpUILiveSpawnPrefix[141] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_141");
   serpUILiveSpawnProto[141] = kbProtoUnitGetID("AsgardianHillFort");
   serpUILiveSpawnGetter[141] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[141] = "HandAttack";
   serpUILiveSpawnType[141] = cXSDamageTypePierce;
   serpUILiveSpawnBase[141] = 30.0;
   serpUILiveSpawnPrefix[142] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_142");
   serpUILiveSpawnProto[142] = kbProtoUnitGetID("AsgardianHillFort");
   serpUILiveSpawnGetter[142] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[142] = "HandAttack";
   serpUILiveSpawnType[142] = cActionStatROF;
   serpUILiveSpawnBase[142] = 1.0;
   serpUILiveSpawnUnit[142] = " s";
   serpUILiveSpawnPrefix[143] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_143");
   serpUILiveSpawnProto[143] = kbProtoUnitGetID("AsgardianHillFort");
   serpUILiveSpawnGetter[143] = cSerpUISpawnRange;
   serpUILiveSpawnAction[143] = "HandAttack";
   serpUILiveSpawnType[143] = -1;
   serpUILiveSpawnBase[143] = 4.0;
   serpUILiveSpawnUnit[143] = " m";
   serpUILiveSpawnTail[34] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_34");
   serpUILiveSpawnLineText[35] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_35");
   serpUILiveSpawnStart[35] = 144;
   serpUILiveSpawnLineTileCount[35] = 6;
   serpUILiveSpawnPrefix[144] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_144");
   serpUILiveSpawnProto[144] = kbProtoUnitGetID("AsgardianHillFort");
   serpUILiveSpawnGetter[144] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[144] = "FlyingUnitAttack";
   serpUILiveSpawnType[144] = cXSDamageTypePierce;
   serpUILiveSpawnBase[144] = 10.0;
   serpUILiveSpawnPrefix[145] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_145");
   serpUILiveSpawnProto[145] = kbProtoUnitGetID("AsgardianHillFort");
   serpUILiveSpawnGetter[145] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[145] = "FlyingUnitAttack";
   serpUILiveSpawnType[145] = cActionStatROF;
   serpUILiveSpawnBase[145] = 1.0;
   serpUILiveSpawnUnit[145] = " s";
   serpUILiveSpawnPrefix[146] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_146");
   serpUILiveSpawnProto[146] = kbProtoUnitGetID("AsgardianHillFort");
   serpUILiveSpawnGetter[146] = cSerpUISpawnRange;
   serpUILiveSpawnAction[146] = "FlyingUnitAttack";
   serpUILiveSpawnType[146] = -1;
   serpUILiveSpawnBase[146] = 22.0;
   serpUILiveSpawnUnit[146] = " m";
   serpUILiveSpawnTail[35] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_35");
   serpUILivePowerNames[36] = "Frost";
   serpUILiveBaseRadius[36] = 23.0;
   serpUILiveBaseDuration[36] = 45.0;
   serpUILiveBaseCost[36] = 200.0;
   serpUILiveTextProto[36] = kbProtoUnitGetID("SerpUICarrier_Power_Frost");
   serpUILivePowerCardStart[36] = 24;
   serpUILivePowerNames[37] = "FlamingWeapons";
   serpUILiveBaseDuration[37] = 45.0;
   serpUILiveBaseCost[37] = 250.0;
   serpUILiveTextProto[37] = kbProtoUnitGetID("SerpUICarrier_Power_FlamingWeapons");
   serpUILivePowerCardStart[37] = 24;
   serpUILivePowerNames[38] = "WalkingWoods";
   serpUILiveBaseRadius[38] = 8.0;
   serpUILiveBaseCost[38] = 100.0;
   serpUILiveTextProto[38] = kbProtoUnitGetID("SerpUICarrier_Power_WalkingWoods");
   serpUILivePowerCardStart[38] = 24;
   serpUILivePowerNames[39] = "Tempest";
   serpUILiveBaseRadius[39] = 17.0;
   serpUILiveHasPhases[39] = 1;
   serpUILiveBaseDuration[39] = 20.0;
   serpUILiveBaseCost[39] = 200.0;
   serpUILiveDamageProto[39] = kbProtoUnitGetID("TempestStrike");
   serpUILiveBaseDamage[157] = 5.0;
   serpUILiveBaseDamage[159] = 5.0;
   serpUILiveTextProto[39] = kbProtoUnitGetID("SerpUICarrier_Power_Tempest");
   serpUILivePowerCardStart[39] = 24;
}
void serpUILiveLoadCatalog40()
{
   serpUILivePowerNames[40] = "Ragnarok";
   serpUILiveBaseCost[40] = 250.0;
   serpUILiveTextProto[40] = kbProtoUnitGetID("SerpUICarrier_Power_Ragnarok");
   serpUILivePowerCardStart[40] = 24;
   serpUILivePowerNames[41] = "Fimbulwinter";
   serpUILiveHasPhases[41] = 1;
   serpUILiveBaseDuration[41] = 25.0;
   serpUILiveBaseCost[41] = 350.0;
   serpUILiveTextProto[41] = kbProtoUnitGetID("SerpUICarrier_Power_Fimbulwinter");
   serpUILivePowerCardStart[41] = 24;
   serpUILiveSpawnLineStart[24] = 36;
   serpUILiveSpawnDescription[24] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnSummary[24] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_24");
   serpUILiveSpawnPortrait[24] = "/resources/norse/player_color/units/fimbulwinter_wolf_icon.png";
   serpUILiveSpawnLineText[36] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_36");
   serpUILiveSpawnStart[36] = 147;
   serpUILiveSpawnLineTileCount[36] = 6;
   serpUILiveSpawnPrefix[147] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_147");
   serpUILiveSpawnProto[147] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnType[147] = cProtoStatMaxHP;
   serpUILiveSpawnBase[147] = 180.0;
   serpUILiveSpawnPrefix[148] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_148");
   serpUILiveSpawnProto[148] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnType[148] = cProtoStatLOS;
   serpUILiveSpawnBase[148] = 16.0;
   serpUILiveSpawnUnit[148] = " m";
   serpUILiveSpawnPrefix[149] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_149");
   serpUILiveSpawnProto[149] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnType[149] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[149] = 6.0;
   serpUILiveSpawnPrefix[150] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_150");
   serpUILiveSpawnProto[150] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnGetter[150] = cSerpUISpawnArmor;
   serpUILiveSpawnType[150] = cProtoStatArmorHack;
   serpUILiveSpawnBase[150] = 20.0;
   serpUILiveSpawnUnit[150] = "%";
   serpUILiveSpawnPrefix[151] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_151");
   serpUILiveSpawnProto[151] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnGetter[151] = cSerpUISpawnArmor;
   serpUILiveSpawnType[151] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[151] = 40.0;
   serpUILiveSpawnUnit[151] = "%";
   serpUILiveSpawnPrefix[152] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_152");
   serpUILiveSpawnProto[152] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnGetter[152] = cSerpUISpawnArmor;
   serpUILiveSpawnType[152] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[152] = 80.0;
   serpUILiveSpawnUnit[152] = "%";
   serpUILiveSpawnTail[36] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_36");
   serpUILiveSpawnLineText[37] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_37");
   serpUILiveSpawnStart[37] = 153;
   serpUILiveSpawnLineTileCount[37] = 5;
   serpUILiveSpawnPrefix[153] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_153");
   serpUILiveSpawnProto[153] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnGetter[153] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[153] = "HandAttack";
   serpUILiveSpawnType[153] = cXSDamageTypeHack;
   serpUILiveSpawnBase[153] = 21.0;
   serpUILiveSpawnPrefix[154] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_154");
   serpUILiveSpawnProto[154] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnGetter[154] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[154] = "HandAttack";
   serpUILiveSpawnType[154] = cActionStatROF;
   serpUILiveSpawnBase[154] = 1.5;
   serpUILiveSpawnUnit[154] = " s";
   serpUILiveSpawnPrefix[155] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_155");
   serpUILiveSpawnProto[155] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnGetter[155] = cSerpUISpawnRange;
   serpUILiveSpawnAction[155] = "HandAttack";
   serpUILiveSpawnType[155] = -1;
   serpUILiveSpawnBase[155] = 0.5;
   serpUILiveSpawnUnit[155] = " m";
   serpUILiveSpawnTail[37] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_37");
   serpUILivePowerNames[42] = "Nidhogg";
   serpUILiveBaseCost[42] = 350.0;
   serpUILiveTextProto[42] = kbProtoUnitGetID("SerpUICarrier_Power_Nidhogg");
   serpUILivePowerCardStart[42] = 25;
   serpUILiveSpawnLineStart[25] = 38;
   serpUILiveSpawnDescription[25] = kbProtoUnitGetID("Nidhogg");
   serpUILiveSpawnSummary[25] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_25");
   serpUILiveSpawnPortrait[25] = "/resources/norse/player_color/units/nidhogg_icon.png";
   serpUILiveSpawnLineText[38] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_38");
   serpUILiveSpawnStart[38] = 156;
   serpUILiveSpawnLineTileCount[38] = 6;
   serpUILiveSpawnPrefix[156] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_156");
   serpUILiveSpawnProto[156] = kbProtoUnitGetID("Nidhogg");
   serpUILiveSpawnType[156] = cProtoStatMaxHP;
   serpUILiveSpawnBase[156] = 3200.0;
   serpUILiveSpawnPrefix[157] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_157");
   serpUILiveSpawnProto[157] = kbProtoUnitGetID("Nidhogg");
   serpUILiveSpawnType[157] = cProtoStatLOS;
   serpUILiveSpawnBase[157] = 40.0;
   serpUILiveSpawnUnit[157] = " m";
   serpUILiveSpawnPrefix[158] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_158");
   serpUILiveSpawnProto[158] = kbProtoUnitGetID("Nidhogg");
   serpUILiveSpawnType[158] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[158] = 4.3;
   serpUILiveSpawnPrefix[159] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_159");
   serpUILiveSpawnProto[159] = kbProtoUnitGetID("Nidhogg");
   serpUILiveSpawnGetter[159] = cSerpUISpawnArmor;
   serpUILiveSpawnType[159] = cProtoStatArmorHack;
   serpUILiveSpawnBase[159] = 50.0;
   serpUILiveSpawnUnit[159] = "%";
   serpUILiveSpawnPrefix[160] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_160");
   serpUILiveSpawnProto[160] = kbProtoUnitGetID("Nidhogg");
   serpUILiveSpawnGetter[160] = cSerpUISpawnArmor;
   serpUILiveSpawnType[160] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[160] = 50.0;
   serpUILiveSpawnUnit[160] = "%";
   serpUILiveSpawnPrefix[161] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_161");
   serpUILiveSpawnProto[161] = kbProtoUnitGetID("Nidhogg");
   serpUILiveSpawnGetter[161] = cSerpUISpawnArmor;
   serpUILiveSpawnType[161] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[161] = 80.0;
   serpUILiveSpawnUnit[161] = "%";
   serpUILiveSpawnTail[38] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_38");
   serpUILiveSpawnLineText[39] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_39");
   serpUILiveSpawnStart[39] = 162;
   serpUILiveSpawnLineTileCount[39] = 7;
   serpUILiveSpawnPrefix[162] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_162");
   serpUILiveSpawnProto[162] = kbProtoUnitGetID("Nidhogg");
   serpUILiveSpawnGetter[162] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[162] = "RangedAttack";
   serpUILiveSpawnType[162] = cXSDamageTypeHack;
   serpUILiveSpawnBase[162] = 40.0;
   serpUILiveSpawnPrefix[163] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_163");
   serpUILiveSpawnProto[163] = kbProtoUnitGetID("Nidhogg");
   serpUILiveSpawnGetter[163] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[163] = "RangedAttack";
   serpUILiveSpawnType[163] = cXSDamageTypeCrush;
   serpUILiveSpawnBase[163] = 50.0;
   serpUILiveSpawnPrefix[164] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_164");
   serpUILiveSpawnProto[164] = kbProtoUnitGetID("Nidhogg");
   serpUILiveSpawnGetter[164] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[164] = "RangedAttack";
   serpUILiveSpawnType[164] = cActionStatROF;
   serpUILiveSpawnBase[164] = 2.0;
   serpUILiveSpawnUnit[164] = " s";
   serpUILiveSpawnPrefix[165] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_165");
   serpUILiveSpawnProto[165] = kbProtoUnitGetID("Nidhogg");
   serpUILiveSpawnGetter[165] = cSerpUISpawnRange;
   serpUILiveSpawnAction[165] = "RangedAttack";
   serpUILiveSpawnType[165] = -1;
   serpUILiveSpawnBase[165] = 4.0;
   serpUILiveSpawnUnit[165] = " m";
   serpUILiveSpawnPrefix[166] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_166");
   serpUILiveSpawnProto[166] = kbProtoUnitGetID("Nidhogg");
   serpUILiveSpawnGetter[166] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[166] = "RangedAttack";
   serpUILiveSpawnType[166] = cActionStatDamageArea;
   serpUILiveSpawnBase[166] = 8.0;
   serpUILiveSpawnUnit[166] = " m";
   serpUILiveSpawnTail[39] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_39");
   serpUILivePowerNames[43] = "Inferno";
   serpUILiveHasPhases[43] = 1;
   serpUILiveBaseCost[43] = 350.0;
   serpUILiveTextProto[43] = kbProtoUnitGetID("SerpUICarrier_Power_Inferno");
   serpUILivePowerCardStart[43] = 26;
   serpUILiveSpawnLineStart[26] = 40;
   serpUILiveSpawnSummary[26] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_26");
   serpUILiveSpawnPortrait[26] = "/resources/norse_freyr/static_color/god_powers/inferno_icon.png";
   serpUILiveSpawnLineText[40] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_40");
   serpUILiveSpawnStart[40] = 167;
   serpUILiveSpawnLineTileCount[40] = 2;
   serpUILiveSpawnPrefix[167] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_167");
   serpUILiveSpawnProto[167] = kbProtoUnitGetID("Fenrir");
   serpUILiveSpawnType[167] = cProtoStatLOS;
   serpUILiveSpawnBase[167] = 20.0;
   serpUILiveSpawnUnit[167] = " m";
   serpUILiveSpawnPrefix[168] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_168");
   serpUILiveSpawnProto[168] = kbProtoUnitGetID("Fenrir");
   serpUILiveSpawnType[168] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[168] = 8.0;
   serpUILiveSpawnTail[40] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_40");
   serpUILivePowerNames[44] = "Deconstruction";
   serpUILiveBaseCost[44] = 10.0;
   serpUILiveTextProto[44] = kbProtoUnitGetID("SerpUICarrier_Power_Deconstruction");
   serpUILivePowerCardStart[44] = 27;
   serpUILivePowerNames[45] = "Shockwave";
   serpUILiveBaseRadius[45] = 5.0;
   serpUILiveBaseCost[45] = 20.0;
   serpUILiveTextProto[45] = kbProtoUnitGetID("SerpUICarrier_Power_Shockwave");
   serpUILivePowerCardStart[45] = 27;
   serpUILivePowerNames[46] = "GaiaForest";
   serpUILiveBaseRadius[46] = 30.0;
   serpUILiveBaseCost[46] = 0.0;
   serpUILiveTextProto[46] = kbProtoUnitGetID("SerpUICarrier_Power_GaiaForest");
   serpUILivePowerCardStart[46] = 27;
   serpUILiveSpawnLineStart[27] = 41;
   serpUILiveSpawnDescription[27] = kbProtoUnitGetID("TreeGaia");
   serpUILiveSpawnSummary[27] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_27");
   serpUILiveSpawnPortrait[27] = "/resources/nature/trees/tree_gaia_icon.png";
   serpUILiveSpawnLineText[41] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_41");
   serpUILiveSpawnStart[41] = 169;
   serpUILiveSpawnLineTileCount[41] = 3;
   serpUILiveSpawnPrefix[169] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_169");
   serpUILiveSpawnProto[169] = kbProtoUnitGetID("TreeGaia");
   serpUILiveSpawnType[169] = cProtoStatMaxHP;
   serpUILiveSpawnBase[169] = 20.0;
   serpUILiveSpawnTail[41] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_41");
   serpUILivePowerNames[47] = "Carnivora";
   serpUILiveBaseCost[47] = 20.0;
   serpUILiveTextProto[47] = kbProtoUnitGetID("SerpUICarrier_Power_Carnivora");
   serpUILivePowerCardStart[47] = 28;
   serpUILiveSpawnLineStart[28] = 42;
   serpUILiveSpawnDescription[28] = kbProtoUnitGetID("Carnivora");
   serpUILiveSpawnSummary[28] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_28");
   serpUILiveSpawnPortrait[28] = "/resources/atlantean/player_color/units/carnivora_icon.png";
   serpUILiveSpawnLineText[42] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_42");
   serpUILiveSpawnStart[42] = 170;
   serpUILiveSpawnLineTileCount[42] = 5;
   serpUILiveSpawnPrefix[170] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_170");
   serpUILiveSpawnProto[170] = kbProtoUnitGetID("Carnivora");
   serpUILiveSpawnType[170] = cProtoStatMaxHP;
   serpUILiveSpawnBase[170] = 600.0;
   serpUILiveSpawnPrefix[171] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_171");
   serpUILiveSpawnProto[171] = kbProtoUnitGetID("Carnivora");
   serpUILiveSpawnType[171] = cProtoStatLOS;
   serpUILiveSpawnBase[171] = 16.0;
   serpUILiveSpawnUnit[171] = " m";
   serpUILiveSpawnPrefix[172] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_172");
   serpUILiveSpawnProto[172] = kbProtoUnitGetID("Carnivora");
   serpUILiveSpawnGetter[172] = cSerpUISpawnArmor;
   serpUILiveSpawnType[172] = cProtoStatArmorHack;
   serpUILiveSpawnBase[172] = 35.0;
   serpUILiveSpawnUnit[172] = "%";
   serpUILiveSpawnPrefix[173] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_173");
   serpUILiveSpawnProto[173] = kbProtoUnitGetID("Carnivora");
   serpUILiveSpawnGetter[173] = cSerpUISpawnArmor;
   serpUILiveSpawnType[173] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[173] = 20.0;
   serpUILiveSpawnUnit[173] = "%";
   serpUILiveSpawnPrefix[174] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_174");
   serpUILiveSpawnProto[174] = kbProtoUnitGetID("Carnivora");
   serpUILiveSpawnGetter[174] = cSerpUISpawnArmor;
   serpUILiveSpawnType[174] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[174] = 80.0;
   serpUILiveSpawnUnit[174] = "%";
   serpUILiveSpawnTail[42] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_42");
   serpUILiveSpawnLineText[43] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_43");
   serpUILiveSpawnStart[43] = 175;
   serpUILiveSpawnLineTileCount[43] = 6;
   serpUILiveSpawnPrefix[175] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_175");
   serpUILiveSpawnProto[175] = kbProtoUnitGetID("Carnivora");
   serpUILiveSpawnGetter[175] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[175] = "HandAttack";
   serpUILiveSpawnType[175] = cXSDamageTypeHack;
   serpUILiveSpawnBase[175] = 20.0;
   serpUILiveSpawnPrefix[176] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_176");
   serpUILiveSpawnProto[176] = kbProtoUnitGetID("Carnivora");
   serpUILiveSpawnGetter[176] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[176] = "HandAttack";
   serpUILiveSpawnType[176] = cActionStatROF;
   serpUILiveSpawnBase[176] = 1.0;
   serpUILiveSpawnUnit[176] = " s";
   serpUILiveSpawnPrefix[177] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_177");
   serpUILiveSpawnProto[177] = kbProtoUnitGetID("Carnivora");
   serpUILiveSpawnGetter[177] = cSerpUISpawnRange;
   serpUILiveSpawnAction[177] = "HandAttack";
   serpUILiveSpawnType[177] = -1;
   serpUILiveSpawnBase[177] = 3.0;
   serpUILiveSpawnUnit[177] = " m";
   serpUILiveSpawnTail[43] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_43");
   serpUILiveSpawnLineStart[29] = 44;
   serpUILiveSpawnDescription[29] = kbProtoUnitGetID("WaterCarnivora");
   serpUILiveSpawnSummary[29] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_29");
   serpUILiveSpawnPortrait[29] = "/resources/atlantean/player_color/units/water_carnivora_icon.png";
   serpUILiveSpawnLineText[44] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_44");
   serpUILiveSpawnStart[44] = 178;
   serpUILiveSpawnLineTileCount[44] = 5;
   serpUILiveSpawnPrefix[178] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_178");
   serpUILiveSpawnProto[178] = kbProtoUnitGetID("WaterCarnivora");
   serpUILiveSpawnType[178] = cProtoStatMaxHP;
   serpUILiveSpawnBase[178] = 550.0;
   serpUILiveSpawnPrefix[179] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_179");
   serpUILiveSpawnProto[179] = kbProtoUnitGetID("WaterCarnivora");
   serpUILiveSpawnType[179] = cProtoStatLOS;
   serpUILiveSpawnBase[179] = 16.0;
   serpUILiveSpawnUnit[179] = " m";
   serpUILiveSpawnPrefix[180] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_180");
   serpUILiveSpawnProto[180] = kbProtoUnitGetID("WaterCarnivora");
   serpUILiveSpawnGetter[180] = cSerpUISpawnArmor;
   serpUILiveSpawnType[180] = cProtoStatArmorHack;
   serpUILiveSpawnBase[180] = 35.0;
   serpUILiveSpawnUnit[180] = "%";
   serpUILiveSpawnPrefix[181] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_181");
   serpUILiveSpawnProto[181] = kbProtoUnitGetID("WaterCarnivora");
   serpUILiveSpawnGetter[181] = cSerpUISpawnArmor;
   serpUILiveSpawnType[181] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[181] = 30.0;
   serpUILiveSpawnUnit[181] = "%";
   serpUILiveSpawnPrefix[182] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_182");
   serpUILiveSpawnProto[182] = kbProtoUnitGetID("WaterCarnivora");
   serpUILiveSpawnGetter[182] = cSerpUISpawnArmor;
   serpUILiveSpawnType[182] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[182] = 30.0;
   serpUILiveSpawnUnit[182] = "%";
   serpUILiveSpawnTail[44] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_44");
   serpUILiveSpawnLineText[45] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_45");
   serpUILiveSpawnStart[45] = 183;
   serpUILiveSpawnLineTileCount[45] = 6;
   serpUILiveSpawnPrefix[183] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_183");
   serpUILiveSpawnProto[183] = kbProtoUnitGetID("WaterCarnivora");
   serpUILiveSpawnGetter[183] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[183] = "HandAttack";
   serpUILiveSpawnType[183] = cXSDamageTypeHack;
   serpUILiveSpawnBase[183] = 30.0;
   serpUILiveSpawnPrefix[184] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_184");
   serpUILiveSpawnProto[184] = kbProtoUnitGetID("WaterCarnivora");
   serpUILiveSpawnGetter[184] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[184] = "HandAttack";
   serpUILiveSpawnType[184] = cActionStatROF;
   serpUILiveSpawnBase[184] = 1.0;
   serpUILiveSpawnUnit[184] = " s";
   serpUILiveSpawnPrefix[185] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_185");
   serpUILiveSpawnProto[185] = kbProtoUnitGetID("WaterCarnivora");
   serpUILiveSpawnGetter[185] = cSerpUISpawnRange;
   serpUILiveSpawnAction[185] = "HandAttack";
   serpUILiveSpawnType[185] = -1;
   serpUILiveSpawnBase[185] = 3.0;
   serpUILiveSpawnUnit[185] = " m";
   serpUILiveSpawnTail[45] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_45");
}
void serpUILiveLoadCatalog48()
{
   serpUILivePowerNames[48] = "Valor";
   serpUILiveBaseCost[48] = 1.0;
   serpUILiveTextProto[48] = kbProtoUnitGetID("SerpUICarrier_Power_Valor");
   serpUILivePowerCardStart[48] = 30;
   serpUILivePowerNames[49] = "SpiderLair";
   serpUILiveBaseCost[49] = 4.0;
   serpUILiveTextProto[49] = kbProtoUnitGetID("SerpUICarrier_Power_SpiderLair");
   serpUILivePowerCardStart[49] = 30;
   serpUILiveSpawnLineStart[30] = 46;
   serpUILiveSpawnDescription[30] = kbProtoUnitGetID("SpiderEgg");
   serpUILiveSpawnSummary[30] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_30");
   serpUILiveSpawnPortrait[30] = "/resources/atlantean/player_color/units/spider_egg_icon.png";
   serpUILiveSpawnLineText[46] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_46");
   serpUILiveSpawnStart[46] = 186;
   serpUILiveSpawnLineTileCount[46] = 5;
   serpUILiveSpawnPrefix[186] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_186");
   serpUILiveSpawnProto[186] = kbProtoUnitGetID("SpiderEgg");
   serpUILiveSpawnType[186] = cProtoStatMaxHP;
   serpUILiveSpawnBase[186] = 20.0;
   serpUILiveSpawnPrefix[187] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_187");
   serpUILiveSpawnProto[187] = kbProtoUnitGetID("SpiderEgg");
   serpUILiveSpawnType[187] = cProtoStatLOS;
   serpUILiveSpawnBase[187] = 10.0;
   serpUILiveSpawnUnit[187] = " m";
   serpUILiveSpawnPrefix[188] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_188");
   serpUILiveSpawnProto[188] = kbProtoUnitGetID("SpiderEgg");
   serpUILiveSpawnGetter[188] = cSerpUISpawnArmor;
   serpUILiveSpawnType[188] = cProtoStatArmorHack;
   serpUILiveSpawnBase[188] = 10.0;
   serpUILiveSpawnUnit[188] = "%";
   serpUILiveSpawnPrefix[189] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_189");
   serpUILiveSpawnProto[189] = kbProtoUnitGetID("SpiderEgg");
   serpUILiveSpawnGetter[189] = cSerpUISpawnArmor;
   serpUILiveSpawnType[189] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[189] = 10.0;
   serpUILiveSpawnUnit[189] = "%";
   serpUILiveSpawnPrefix[190] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_190");
   serpUILiveSpawnProto[190] = kbProtoUnitGetID("SpiderEgg");
   serpUILiveSpawnGetter[190] = cSerpUISpawnArmor;
   serpUILiveSpawnType[190] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[190] = 80.0;
   serpUILiveSpawnUnit[190] = "%";
   serpUILiveSpawnTail[46] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_46");
   serpUILiveSpawnLineStart[31] = 47;
   serpUILiveSpawnDescription[31] = kbProtoUnitGetID("Spider");
   serpUILiveSpawnSummary[31] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_31");
   serpUILiveSpawnPortrait[31] = "/resources/atlantean/static_color/god_powers/spider_lair_icon.png";
   serpUILiveSpawnLineText[47] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_47");
   serpUILiveSpawnStart[47] = 191;
   serpUILiveSpawnLineTileCount[47] = 2;
   serpUILiveSpawnPrefix[191] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_191");
   serpUILiveSpawnProto[191] = kbProtoUnitGetID("Spider");
   serpUILiveSpawnType[191] = cProtoStatLOS;
   serpUILiveSpawnBase[191] = 10.0;
   serpUILiveSpawnUnit[191] = " m";
   serpUILiveSpawnTail[47] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_47");
   serpUILivePowerNames[50] = "Traitor";
   serpUILiveBaseCost[50] = 15.0;
   serpUILiveTextProto[50] = kbProtoUnitGetID("SerpUICarrier_Power_Traitor");
   serpUILivePowerCardStart[50] = 32;
   serpUILivePowerNames[51] = "Chaos";
   serpUILiveBaseRadius[51] = 10.0;
   serpUILiveBaseCost[51] = 60.0;
   serpUILiveTextProto[51] = kbProtoUnitGetID("SerpUICarrier_Power_Chaos");
   serpUILivePowerCardStart[51] = 32;
   serpUILivePowerNames[52] = "HesperidesTree";
   serpUILiveBaseCost[52] = 0.0;
   serpUILiveTextProto[52] = kbProtoUnitGetID("SerpUICarrier_Power_HesperidesTree");
   serpUILivePowerCardStart[52] = 32;
   serpUILiveSpawnLineStart[32] = 48;
   serpUILiveSpawnDescription[32] = kbProtoUnitGetID("HesperidesTree");
   serpUILiveSpawnSummary[32] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_32");
   serpUILiveSpawnPortrait[32] = "/resources/atlantean/static_color/buildings/hesperides_tree_icon.png";
   serpUILiveSpawnLineText[48] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_48");
   serpUILiveSpawnStart[48] = 192;
   serpUILiveSpawnLineTileCount[48] = 2;
   serpUILiveSpawnPrefix[192] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_192");
   serpUILiveSpawnProto[192] = kbProtoUnitGetID("HesperidesTree");
   serpUILiveSpawnType[192] = cProtoStatMaxHP;
   serpUILiveSpawnBase[192] = 720.0;
   serpUILiveSpawnPrefix[193] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_193");
   serpUILiveSpawnProto[193] = kbProtoUnitGetID("HesperidesTree");
   serpUILiveSpawnType[193] = cProtoStatLOS;
   serpUILiveSpawnBase[193] = 9.0;
   serpUILiveSpawnUnit[193] = " m";
   serpUILiveSpawnTail[48] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_48");
   serpUILiveSpawnLineStart[33] = 49;
   serpUILiveSpawnDescription[33] = kbProtoUnitGetID("Dryad");
   serpUILiveSpawnSummary[33] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_33");
   serpUILiveSpawnPortrait[33] = "/resources/atlantean/player_color/units/dryad_icon.png";
   serpUILiveSpawnLineText[49] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_49");
   serpUILiveSpawnStart[49] = 194;
   serpUILiveSpawnLineTileCount[49] = 6;
   serpUILiveSpawnPrefix[194] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_194");
   serpUILiveSpawnProto[194] = kbProtoUnitGetID("Dryad");
   serpUILiveSpawnType[194] = cProtoStatMaxHP;
   serpUILiveSpawnBase[194] = 275.0;
   serpUILiveSpawnPrefix[195] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_195");
   serpUILiveSpawnProto[195] = kbProtoUnitGetID("Dryad");
   serpUILiveSpawnType[195] = cProtoStatLOS;
   serpUILiveSpawnBase[195] = 16.0;
   serpUILiveSpawnUnit[195] = " m";
   serpUILiveSpawnPrefix[196] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_196");
   serpUILiveSpawnProto[196] = kbProtoUnitGetID("Dryad");
   serpUILiveSpawnType[196] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[196] = 4.5;
   serpUILiveSpawnPrefix[197] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_197");
   serpUILiveSpawnProto[197] = kbProtoUnitGetID("Dryad");
   serpUILiveSpawnGetter[197] = cSerpUISpawnArmor;
   serpUILiveSpawnType[197] = cProtoStatArmorHack;
   serpUILiveSpawnBase[197] = 40.0;
   serpUILiveSpawnUnit[197] = "%";
   serpUILiveSpawnPrefix[198] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_198");
   serpUILiveSpawnProto[198] = kbProtoUnitGetID("Dryad");
   serpUILiveSpawnGetter[198] = cSerpUISpawnArmor;
   serpUILiveSpawnType[198] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[198] = 50.0;
   serpUILiveSpawnUnit[198] = "%";
   serpUILiveSpawnPrefix[199] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_199");
   serpUILiveSpawnProto[199] = kbProtoUnitGetID("Dryad");
   serpUILiveSpawnGetter[199] = cSerpUISpawnArmor;
   serpUILiveSpawnType[199] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[199] = 80.0;
   serpUILiveSpawnUnit[199] = "%";
   serpUILiveSpawnTail[49] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_49");
   serpUILiveSpawnLineText[50] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_50");
   serpUILiveSpawnStart[50] = 200;
   serpUILiveSpawnLineTileCount[50] = 5;
   serpUILiveSpawnPrefix[200] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_200");
   serpUILiveSpawnProto[200] = kbProtoUnitGetID("Dryad");
   serpUILiveSpawnGetter[200] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[200] = "HandAttack";
   serpUILiveSpawnType[200] = cXSDamageTypeHack;
   serpUILiveSpawnBase[200] = 22.0;
   serpUILiveSpawnPrefix[201] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_201");
   serpUILiveSpawnProto[201] = kbProtoUnitGetID("Dryad");
   serpUILiveSpawnGetter[201] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[201] = "HandAttack";
   serpUILiveSpawnType[201] = cActionStatROF;
   serpUILiveSpawnBase[201] = 1.5;
   serpUILiveSpawnUnit[201] = " s";
   serpUILiveSpawnPrefix[202] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_202");
   serpUILiveSpawnProto[202] = kbProtoUnitGetID("Dryad");
   serpUILiveSpawnGetter[202] = cSerpUISpawnRange;
   serpUILiveSpawnAction[202] = "HandAttack";
   serpUILiveSpawnType[202] = -1;
   serpUILiveSpawnBase[202] = 0.5;
   serpUILiveSpawnUnit[202] = " m";
   serpUILiveSpawnTail[50] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_50");
   serpUILivePowerNames[53] = "Vortex";
   serpUILiveBaseRadius[53] = 20.0;
   serpUILiveBaseCost[53] = 0.0;
   serpUILiveTextProto[53] = kbProtoUnitGetID("SerpUICarrier_Power_Vortex");
   serpUILivePowerCardStart[53] = 34;
   serpUILivePowerNames[54] = "TartarianGate";
   serpUILiveBaseRadius[54] = 4.0;
   serpUILiveBaseCost[54] = 300.0;
   serpUILiveTextProto[54] = kbProtoUnitGetID("SerpUICarrier_Power_TartarianGate");
   serpUILivePowerCardStart[54] = 34;
   serpUILiveSpawnLineStart[34] = 51;
   serpUILiveSpawnDescription[34] = kbProtoUnitGetID("TartarianGate");
   serpUILiveSpawnSummary[34] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_34");
   serpUILiveSpawnPortrait[34] = "/resources/atlantean/static_color/buildings/tartarian_gate_icon.png";
   serpUILiveSpawnLineText[51] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_51");
   serpUILiveSpawnStart[51] = 203;
   serpUILiveSpawnLineTileCount[51] = 5;
   serpUILiveSpawnPrefix[203] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_203");
   serpUILiveSpawnProto[203] = kbProtoUnitGetID("TartarianGate");
   serpUILiveSpawnType[203] = cProtoStatMaxHP;
   serpUILiveSpawnBase[203] = 3000.0;
   serpUILiveSpawnPrefix[204] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_204");
   serpUILiveSpawnProto[204] = kbProtoUnitGetID("TartarianGate");
   serpUILiveSpawnType[204] = cProtoStatLOS;
   serpUILiveSpawnBase[204] = 10.0;
   serpUILiveSpawnUnit[204] = " m";
   serpUILiveSpawnPrefix[205] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_205");
   serpUILiveSpawnProto[205] = kbProtoUnitGetID("TartarianGate");
   serpUILiveSpawnGetter[205] = cSerpUISpawnArmor;
   serpUILiveSpawnType[205] = cProtoStatArmorHack;
   serpUILiveSpawnBase[205] = 40.0;
   serpUILiveSpawnUnit[205] = "%";
   serpUILiveSpawnPrefix[206] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_206");
   serpUILiveSpawnProto[206] = kbProtoUnitGetID("TartarianGate");
   serpUILiveSpawnGetter[206] = cSerpUISpawnArmor;
   serpUILiveSpawnType[206] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[206] = 80.0;
   serpUILiveSpawnUnit[206] = "%";
   serpUILiveSpawnPrefix[207] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_207");
   serpUILiveSpawnProto[207] = kbProtoUnitGetID("TartarianGate");
   serpUILiveSpawnGetter[207] = cSerpUISpawnArmor;
   serpUILiveSpawnType[207] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[207] = 5.0;
   serpUILiveSpawnUnit[207] = "%";
   serpUILiveSpawnTail[51] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_51");
   serpUILiveSpawnLineStart[35] = 52;
   serpUILiveSpawnDescription[35] = kbProtoUnitGetID("TartarianSpawn");
   serpUILiveSpawnSummary[35] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_35");
   serpUILiveSpawnPortrait[35] = "/resources/atlantean/player_color/units/tartarian_spawn_icon.png";
   serpUILiveSpawnLineText[52] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_52");
   serpUILiveSpawnStart[52] = 208;
   serpUILiveSpawnLineTileCount[52] = 6;
   serpUILiveSpawnPrefix[208] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_208");
   serpUILiveSpawnProto[208] = kbProtoUnitGetID("TartarianSpawn");
   serpUILiveSpawnType[208] = cProtoStatMaxHP;
   serpUILiveSpawnBase[208] = 350.0;
   serpUILiveSpawnPrefix[209] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_209");
   serpUILiveSpawnProto[209] = kbProtoUnitGetID("TartarianSpawn");
   serpUILiveSpawnType[209] = cProtoStatLOS;
   serpUILiveSpawnBase[209] = 25.0;
   serpUILiveSpawnUnit[209] = " m";
   serpUILiveSpawnPrefix[210] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_210");
   serpUILiveSpawnProto[210] = kbProtoUnitGetID("TartarianSpawn");
   serpUILiveSpawnType[210] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[210] = 3.75;
   serpUILiveSpawnPrefix[211] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_211");
   serpUILiveSpawnProto[211] = kbProtoUnitGetID("TartarianSpawn");
   serpUILiveSpawnGetter[211] = cSerpUISpawnArmor;
   serpUILiveSpawnType[211] = cProtoStatArmorHack;
   serpUILiveSpawnBase[211] = 40.0;
   serpUILiveSpawnUnit[211] = "%";
   serpUILiveSpawnPrefix[212] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_212");
   serpUILiveSpawnProto[212] = kbProtoUnitGetID("TartarianSpawn");
   serpUILiveSpawnGetter[212] = cSerpUISpawnArmor;
   serpUILiveSpawnType[212] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[212] = 40.0;
   serpUILiveSpawnUnit[212] = "%";
   serpUILiveSpawnPrefix[213] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_213");
   serpUILiveSpawnProto[213] = kbProtoUnitGetID("TartarianSpawn");
   serpUILiveSpawnGetter[213] = cSerpUISpawnArmor;
   serpUILiveSpawnType[213] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[213] = 80.0;
   serpUILiveSpawnUnit[213] = "%";
   serpUILiveSpawnTail[52] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_52");
   serpUILiveSpawnLineText[53] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_53");
   serpUILiveSpawnStart[53] = 214;
   serpUILiveSpawnLineTileCount[53] = 7;
   serpUILiveSpawnPrefix[214] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_214");
   serpUILiveSpawnProto[214] = kbProtoUnitGetID("TartarianSpawn");
   serpUILiveSpawnGetter[214] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[214] = "HandAttack";
   serpUILiveSpawnType[214] = cXSDamageTypeHack;
   serpUILiveSpawnBase[214] = 20.0;
   serpUILiveSpawnPrefix[215] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_215");
   serpUILiveSpawnProto[215] = kbProtoUnitGetID("TartarianSpawn");
   serpUILiveSpawnGetter[215] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[215] = "HandAttack";
   serpUILiveSpawnType[215] = cXSDamageTypeCrush;
   serpUILiveSpawnBase[215] = 25.0;
   serpUILiveSpawnPrefix[216] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_216");
   serpUILiveSpawnProto[216] = kbProtoUnitGetID("TartarianSpawn");
   serpUILiveSpawnGetter[216] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[216] = "HandAttack";
   serpUILiveSpawnType[216] = cActionStatROF;
   serpUILiveSpawnBase[216] = 1.0;
   serpUILiveSpawnUnit[216] = " s";
   serpUILiveSpawnPrefix[217] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_217");
   serpUILiveSpawnProto[217] = kbProtoUnitGetID("TartarianSpawn");
   serpUILiveSpawnGetter[217] = cSerpUISpawnRange;
   serpUILiveSpawnAction[217] = "HandAttack";
   serpUILiveSpawnType[217] = -1;
   serpUILiveSpawnBase[217] = 0.5;
   serpUILiveSpawnUnit[217] = " m";
   serpUILiveSpawnTail[53] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_53");
   serpUILivePowerNames[55] = "Implode";
   serpUILiveBaseCost[55] = 350.0;
   serpUILiveTextProto[55] = kbProtoUnitGetID("SerpUICarrier_Power_Implode");
   serpUILivePowerCardStart[55] = 36;
   serpUILiveSpawnLineStart[36] = 54;
   serpUILiveSpawnSummary[36] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_36");
   serpUILiveSpawnPortrait[36] = "/resources/atlantean/static_color/god_powers/implode_icon.png";
   serpUILiveSpawnLineText[54] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_54");
   serpUILiveSpawnStart[54] = 218;
   serpUILiveSpawnLineTileCount[54] = 1;
   serpUILiveSpawnPrefix[218] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_218");
   serpUILiveSpawnProto[218] = kbProtoUnitGetID("ImplodeSphere");
   serpUILiveSpawnType[218] = cProtoStatLOS;
   serpUILiveSpawnBase[218] = 30.0;
   serpUILiveSpawnUnit[218] = " m";
   serpUILiveSpawnTail[54] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_54");
}
void serpUILiveLoadCatalog56()
{
   serpUILivePowerNames[56] = "TitanGate";
   serpUILiveTextProto[56] = kbProtoUnitGetID("SerpUICarrier_Power_TitanGate");
   serpUILivePowerCardStart[56] = 37;
   serpUILiveSpawnLineStart[37] = 55;
   serpUILiveSpawnDescription[37] = kbProtoUnitGetID("TitanGate");
   serpUILiveSpawnSummary[37] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_37");
   serpUILiveSpawnPortrait[37] = "/resources/shared/static_color/buildings/titan_gate_icon.png";
   serpUILiveSpawnLineText[55] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_55");
   serpUILiveSpawnStart[55] = 219;
   serpUILiveSpawnLineTileCount[55] = 5;
   serpUILiveSpawnPrefix[219] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_219");
   serpUILiveSpawnProto[219] = kbProtoUnitGetID("TitanGate");
   serpUILiveSpawnType[219] = cProtoStatMaxHP;
   serpUILiveSpawnBase[219] = 15000.0;
   serpUILiveSpawnPrefix[220] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_220");
   serpUILiveSpawnProto[220] = kbProtoUnitGetID("TitanGate");
   serpUILiveSpawnType[220] = cProtoStatLOS;
   serpUILiveSpawnBase[220] = 5.0;
   serpUILiveSpawnUnit[220] = " m";
   serpUILiveSpawnPrefix[221] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_221");
   serpUILiveSpawnProto[221] = kbProtoUnitGetID("TitanGate");
   serpUILiveSpawnGetter[221] = cSerpUISpawnArmor;
   serpUILiveSpawnType[221] = cProtoStatArmorHack;
   serpUILiveSpawnBase[221] = 50.0;
   serpUILiveSpawnUnit[221] = "%";
   serpUILiveSpawnPrefix[222] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_222");
   serpUILiveSpawnProto[222] = kbProtoUnitGetID("TitanGate");
   serpUILiveSpawnGetter[222] = cSerpUISpawnArmor;
   serpUILiveSpawnType[222] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[222] = 90.0;
   serpUILiveSpawnUnit[222] = "%";
   serpUILiveSpawnPrefix[223] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_223");
   serpUILiveSpawnProto[223] = kbProtoUnitGetID("TitanGate");
   serpUILiveSpawnGetter[223] = cSerpUISpawnArmor;
   serpUILiveSpawnType[223] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[223] = 15.0;
   serpUILiveSpawnUnit[223] = "%";
   serpUILiveSpawnTail[55] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_55");
   serpUILivePowerNames[57] = "WalkingBerryBushes";
   serpUILiveBaseRadius[57] = 10.0;
   serpUILiveBaseCost[57] = 10.0;
   serpUILiveTextProto[57] = kbProtoUnitGetID("SerpUICarrier_Power_WalkingBerryBushes");
   serpUILivePowerCardStart[57] = 38;
   serpUILivePowerNames[58] = "Goatunheim";
   serpUILiveBaseCost[58] = 40.0;
   serpUILiveTextProto[58] = kbProtoUnitGetID("SerpUICarrier_Power_Goatunheim");
   serpUILivePowerCardStart[58] = 38;
   serpUILivePowerNames[59] = "CeaseFire3Minutes";
   serpUILiveBaseDuration[59] = 180.0;
   serpUILiveTextProto[59] = kbProtoUnitGetID("SerpUICarrier_Power_CeaseFire3Minutes");
   serpUILivePowerCardStart[59] = 38;
   serpUILivePowerNames[60] = "WalkingWoodsSingleTarget";
   serpUILiveTextProto[60] = kbProtoUnitGetID("SerpUICarrier_Power_WalkingWoodsSingleTarget");
   serpUILivePowerCardStart[60] = 38;
   serpUILivePowerNames[61] = "CheatMeteor";
   serpUILiveBaseRadius[61] = 25.0;
   serpUILiveHasPhases[61] = 1;
   serpUILiveBaseDuration[61] = 7.0;
   serpUILiveTextProto[61] = kbProtoUnitGetID("SerpUICarrier_Power_CheatMeteor");
   serpUILivePowerCardStart[61] = 38;
   serpUILivePowerNames[62] = "BlessingOfZeus";
   serpUILiveTextProto[62] = kbProtoUnitGetID("SerpUICarrier_Power_BlessingOfZeus");
   serpUILivePowerCardStart[62] = 38;
   serpUILivePowerNames[63] = "LightningStormSPC";
   serpUILiveBaseRadius[63] = 45.0;
   serpUILiveHasPhases[63] = 1;
   serpUILiveBaseDuration[63] = 15.0;
   serpUILiveDamageProto[63] = kbProtoUnitGetID("LightningStrike");
   serpUILiveBaseDamage[255] = 100.0;
   serpUILiveTextProto[63] = kbProtoUnitGetID("SerpUICarrier_Power_LightningStormSPC");
   serpUILivePowerCardStart[63] = 38;
}
void serpUILiveLoadCatalog64()
{
   serpUILivePowerNames[64] = "DeconstructWonder";
   serpUILiveTextProto[64] = kbProtoUnitGetID("SerpUICarrier_Power_DeconstructWonder");
   serpUILivePowerCardStart[64] = 38;
   serpUILivePowerNames[65] = "SeedofGaia";
   serpUILiveTextProto[65] = kbProtoUnitGetID("SerpUICarrier_Power_SeedofGaia");
   serpUILivePowerCardStart[65] = 38;
   serpUILivePowerNames[66] = "TempestSPC";
   serpUILiveBaseRadius[66] = 17.0;
   serpUILiveHasPhases[66] = 1;
   serpUILiveBaseDuration[66] = 4.0;
   serpUILiveBaseCost[66] = 200.0;
   serpUILiveDamageProto[66] = kbProtoUnitGetID("TempestStrike");
   serpUILiveBaseDamage[265] = 5.0;
   serpUILiveBaseDamage[267] = 5.0;
   serpUILiveTextProto[66] = kbProtoUnitGetID("SerpUICarrier_Power_TempestSPC");
   serpUILivePowerCardStart[66] = 38;
   serpUILivePowerNames[67] = "WolfPack";
   serpUILiveBaseCost[67] = 60.0;
   serpUILiveTextProto[67] = kbProtoUnitGetID("SerpUICarrier_Power_WolfPack");
   serpUILivePowerCardStart[67] = 38;
   serpUILiveSpawnLineStart[38] = 56;
   serpUILiveSpawnDescription[38] = kbProtoUnitGetID("FenrisWolfBrood");
   serpUILiveSpawnSummary[38] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_38");
   serpUILiveSpawnPortrait[38] = "/resources/norse/player_color/units/fenris_wolf_brood_icon.png";
   serpUILiveSpawnLineText[56] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_56");
   serpUILiveSpawnStart[56] = 224;
   serpUILiveSpawnLineTileCount[56] = 6;
   serpUILiveSpawnPrefix[224] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_224");
   serpUILiveSpawnProto[224] = kbProtoUnitGetID("FenrisWolfBrood");
   serpUILiveSpawnType[224] = cProtoStatMaxHP;
   serpUILiveSpawnBase[224] = 600.0;
   serpUILiveSpawnPrefix[225] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_225");
   serpUILiveSpawnProto[225] = kbProtoUnitGetID("FenrisWolfBrood");
   serpUILiveSpawnType[225] = cProtoStatLOS;
   serpUILiveSpawnBase[225] = 16.0;
   serpUILiveSpawnUnit[225] = " m";
   serpUILiveSpawnPrefix[226] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_226");
   serpUILiveSpawnProto[226] = kbProtoUnitGetID("FenrisWolfBrood");
   serpUILiveSpawnType[226] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[226] = 5.5;
   serpUILiveSpawnPrefix[227] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_227");
   serpUILiveSpawnProto[227] = kbProtoUnitGetID("FenrisWolfBrood");
   serpUILiveSpawnGetter[227] = cSerpUISpawnArmor;
   serpUILiveSpawnType[227] = cProtoStatArmorHack;
   serpUILiveSpawnBase[227] = 40.0;
   serpUILiveSpawnUnit[227] = "%";
   serpUILiveSpawnPrefix[228] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_228");
   serpUILiveSpawnProto[228] = kbProtoUnitGetID("FenrisWolfBrood");
   serpUILiveSpawnGetter[228] = cSerpUISpawnArmor;
   serpUILiveSpawnType[228] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[228] = 55.0;
   serpUILiveSpawnUnit[228] = "%";
   serpUILiveSpawnPrefix[229] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_229");
   serpUILiveSpawnProto[229] = kbProtoUnitGetID("FenrisWolfBrood");
   serpUILiveSpawnGetter[229] = cSerpUISpawnArmor;
   serpUILiveSpawnType[229] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[229] = 80.0;
   serpUILiveSpawnUnit[229] = "%";
   serpUILiveSpawnTail[56] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_56");
   serpUILiveSpawnLineText[57] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_57");
   serpUILiveSpawnStart[57] = 230;
   serpUILiveSpawnLineTileCount[57] = 6;
   serpUILiveSpawnPrefix[230] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_230");
   serpUILiveSpawnProto[230] = kbProtoUnitGetID("FenrisWolfBrood");
   serpUILiveSpawnGetter[230] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[230] = "HandAttack";
   serpUILiveSpawnType[230] = cXSDamageTypeHack;
   serpUILiveSpawnBase[230] = 40.0;
   serpUILiveSpawnPrefix[231] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_231");
   serpUILiveSpawnProto[231] = kbProtoUnitGetID("FenrisWolfBrood");
   serpUILiveSpawnGetter[231] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[231] = "HandAttack";
   serpUILiveSpawnType[231] = cActionStatROF;
   serpUILiveSpawnBase[231] = 1.5;
   serpUILiveSpawnUnit[231] = " s";
   serpUILiveSpawnPrefix[232] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_232");
   serpUILiveSpawnProto[232] = kbProtoUnitGetID("FenrisWolfBrood");
   serpUILiveSpawnGetter[232] = cSerpUISpawnRange;
   serpUILiveSpawnAction[232] = "HandAttack";
   serpUILiveSpawnType[232] = -1;
   serpUILiveSpawnBase[232] = 1.0;
   serpUILiveSpawnUnit[232] = " m";
   serpUILiveSpawnTail[57] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_57");
   serpUILiveSpawnLineStart[39] = 58;
   serpUILiveSpawnDescription[39] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnSummary[39] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_39");
   serpUILiveSpawnPortrait[39] = "/resources/norse/player_color/units/fimbulwinter_wolf_icon.png";
   serpUILiveSpawnLineText[58] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_58");
   serpUILiveSpawnStart[58] = 233;
   serpUILiveSpawnLineTileCount[58] = 6;
   serpUILiveSpawnPrefix[233] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_233");
   serpUILiveSpawnProto[233] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnType[233] = cProtoStatMaxHP;
   serpUILiveSpawnBase[233] = 180.0;
   serpUILiveSpawnPrefix[234] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_234");
   serpUILiveSpawnProto[234] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnType[234] = cProtoStatLOS;
   serpUILiveSpawnBase[234] = 16.0;
   serpUILiveSpawnUnit[234] = " m";
   serpUILiveSpawnPrefix[235] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_235");
   serpUILiveSpawnProto[235] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnType[235] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[235] = 6.0;
   serpUILiveSpawnPrefix[236] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_236");
   serpUILiveSpawnProto[236] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnGetter[236] = cSerpUISpawnArmor;
   serpUILiveSpawnType[236] = cProtoStatArmorHack;
   serpUILiveSpawnBase[236] = 20.0;
   serpUILiveSpawnUnit[236] = "%";
   serpUILiveSpawnPrefix[237] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_237");
   serpUILiveSpawnProto[237] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnGetter[237] = cSerpUISpawnArmor;
   serpUILiveSpawnType[237] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[237] = 40.0;
   serpUILiveSpawnUnit[237] = "%";
   serpUILiveSpawnPrefix[238] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_238");
   serpUILiveSpawnProto[238] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnGetter[238] = cSerpUISpawnArmor;
   serpUILiveSpawnType[238] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[238] = 80.0;
   serpUILiveSpawnUnit[238] = "%";
   serpUILiveSpawnTail[58] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_58");
   serpUILiveSpawnLineText[59] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_59");
   serpUILiveSpawnStart[59] = 239;
   serpUILiveSpawnLineTileCount[59] = 5;
   serpUILiveSpawnPrefix[239] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_239");
   serpUILiveSpawnProto[239] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnGetter[239] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[239] = "HandAttack";
   serpUILiveSpawnType[239] = cXSDamageTypeHack;
   serpUILiveSpawnBase[239] = 21.0;
   serpUILiveSpawnPrefix[240] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_240");
   serpUILiveSpawnProto[240] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnGetter[240] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[240] = "HandAttack";
   serpUILiveSpawnType[240] = cActionStatROF;
   serpUILiveSpawnBase[240] = 1.5;
   serpUILiveSpawnUnit[240] = " s";
   serpUILiveSpawnPrefix[241] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_241");
   serpUILiveSpawnProto[241] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnGetter[241] = cSerpUISpawnRange;
   serpUILiveSpawnAction[241] = "HandAttack";
   serpUILiveSpawnType[241] = -1;
   serpUILiveSpawnBase[241] = 0.5;
   serpUILiveSpawnUnit[241] = " m";
   serpUILiveSpawnTail[59] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_59");
   serpUILivePowerNames[68] = "ShockwaveAbility";
   serpUILiveBaseRadius[68] = 5.0;
   serpUILiveBaseCost[68] = 15.0;
   serpUILiveTextProto[68] = kbProtoUnitGetID("SerpUICarrier_Power_ShockwaveAbility");
   serpUILivePowerCardStart[68] = 40;
   serpUILivePowerNames[69] = "ExplosionWeakerSPC";
   serpUILiveBaseCost[69] = 100.0;
   serpUILiveTextProto[69] = kbProtoUnitGetID("SerpUICarrier_Power_ExplosionWeakerSPC");
   serpUILivePowerCardStart[69] = 40;
   serpUILivePowerNames[70] = "FrostSPC";
   serpUILiveBaseRadius[70] = 3.0;
   serpUILiveBaseDuration[70] = 15.0;
   serpUILiveBaseCost[70] = 200.0;
   serpUILiveTextProto[70] = kbProtoUnitGetID("SerpUICarrier_Power_FrostSPC");
   serpUILivePowerCardStart[70] = 40;
   serpUILivePowerNames[71] = "InfestationSPC";
   serpUILiveBaseCost[71] = 100.0;
   serpUILiveTextProto[71] = kbProtoUnitGetID("SerpUICarrier_Power_InfestationSPC");
   serpUILivePowerCardStart[71] = 40;
   serpUILiveSpawnLineStart[40] = 60;
   serpUILiveSpawnDescription[40] = kbProtoUnitGetID("InfestedDenSPC");
   serpUILiveSpawnSummary[40] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_40");
   serpUILiveSpawnPortrait[40] = "/resources/aztec/static_color/god_powers/infested_den_icon.png";
   serpUILiveSpawnLineText[60] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_60");
   serpUILiveSpawnStart[60] = 242;
   serpUILiveSpawnLineTileCount[60] = 5;
   serpUILiveSpawnPrefix[242] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_242");
   serpUILiveSpawnProto[242] = kbProtoUnitGetID("InfestedDenSPC");
   serpUILiveSpawnType[242] = cProtoStatMaxHP;
   serpUILiveSpawnBase[242] = 600.0;
   serpUILiveSpawnPrefix[243] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_243");
   serpUILiveSpawnProto[243] = kbProtoUnitGetID("InfestedDenSPC");
   serpUILiveSpawnType[243] = cProtoStatLOS;
   serpUILiveSpawnBase[243] = 16.0;
   serpUILiveSpawnUnit[243] = " m";
   serpUILiveSpawnPrefix[244] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_244");
   serpUILiveSpawnProto[244] = kbProtoUnitGetID("InfestedDenSPC");
   serpUILiveSpawnGetter[244] = cSerpUISpawnArmor;
   serpUILiveSpawnType[244] = cProtoStatArmorHack;
   serpUILiveSpawnBase[244] = 40.0;
   serpUILiveSpawnUnit[244] = "%";
   serpUILiveSpawnPrefix[245] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_245");
   serpUILiveSpawnProto[245] = kbProtoUnitGetID("InfestedDenSPC");
   serpUILiveSpawnGetter[245] = cSerpUISpawnArmor;
   serpUILiveSpawnType[245] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[245] = 90.0;
   serpUILiveSpawnUnit[245] = "%";
   serpUILiveSpawnPrefix[246] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_246");
   serpUILiveSpawnProto[246] = kbProtoUnitGetID("InfestedDenSPC");
   serpUILiveSpawnGetter[246] = cSerpUISpawnArmor;
   serpUILiveSpawnType[246] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[246] = 5.0;
   serpUILiveSpawnUnit[246] = "%";
   serpUILiveSpawnTail[60] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_60");
   serpUILiveSpawnLineStart[41] = 61;
   serpUILiveSpawnDescription[41] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnSummary[41] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_41");
   serpUILiveSpawnPortrait[41] = "/resources/aztec/player_color/units/large_scorpion_icon.png";
   serpUILiveSpawnLineText[61] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_61");
   serpUILiveSpawnStart[61] = 247;
   serpUILiveSpawnLineTileCount[61] = 6;
   serpUILiveSpawnPrefix[247] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_247");
   serpUILiveSpawnProto[247] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnType[247] = cProtoStatMaxHP;
   serpUILiveSpawnBase[247] = 150.0;
   serpUILiveSpawnPrefix[248] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_248");
   serpUILiveSpawnProto[248] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnType[248] = cProtoStatLOS;
   serpUILiveSpawnBase[248] = 20.0;
   serpUILiveSpawnUnit[248] = " m";
   serpUILiveSpawnPrefix[249] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_249");
   serpUILiveSpawnProto[249] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnType[249] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[249] = 4.3;
   serpUILiveSpawnPrefix[250] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_250");
   serpUILiveSpawnProto[250] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnGetter[250] = cSerpUISpawnArmor;
   serpUILiveSpawnType[250] = cProtoStatArmorHack;
   serpUILiveSpawnBase[250] = 10.0;
   serpUILiveSpawnUnit[250] = "%";
   serpUILiveSpawnPrefix[251] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_251");
   serpUILiveSpawnProto[251] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnGetter[251] = cSerpUISpawnArmor;
   serpUILiveSpawnType[251] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[251] = 35.0;
   serpUILiveSpawnUnit[251] = "%";
   serpUILiveSpawnPrefix[252] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_252");
   serpUILiveSpawnProto[252] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnGetter[252] = cSerpUISpawnArmor;
   serpUILiveSpawnType[252] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[252] = 80.0;
   serpUILiveSpawnUnit[252] = "%";
   serpUILiveSpawnTail[61] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_61");
   serpUILiveSpawnLineText[62] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_62");
   serpUILiveSpawnStart[62] = 253;
   serpUILiveSpawnLineTileCount[62] = 7;
   serpUILiveSpawnPrefix[253] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_253");
   serpUILiveSpawnProto[253] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnGetter[253] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[253] = "HandAttack";
   serpUILiveSpawnType[253] = cXSDamageTypeHack;
   serpUILiveSpawnBase[253] = 8.0;
   serpUILiveSpawnPrefix[254] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_254");
   serpUILiveSpawnProto[254] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnGetter[254] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[254] = "HandAttack";
   serpUILiveSpawnType[254] = cActionStatROF;
   serpUILiveSpawnBase[254] = 1.1;
   serpUILiveSpawnUnit[254] = " s";
   serpUILiveSpawnPrefix[255] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_255");
   serpUILiveSpawnProto[255] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnGetter[255] = cSerpUISpawnRange;
   serpUILiveSpawnAction[255] = "HandAttack";
   serpUILiveSpawnType[255] = -1;
   serpUILiveSpawnBase[255] = 0.5;
   serpUILiveSpawnUnit[255] = " m";
   serpUILiveSpawnTail[62] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_62");
}
void serpUILiveLoadCatalog72()
{
   serpUILivePowerNames[72] = "WalkingWoodsSingleTargetHIDDEN";
   serpUILiveTextProto[72] = kbProtoUnitGetID("SerpUICarrier_Power_WalkingWoodsSingleTargetHIDDEN");
   serpUILivePowerCardStart[72] = 42;
   serpUILivePowerNames[73] = "ForestFireHIDDEN";
   serpUILiveBaseDuration[73] = 30.0;
   serpUILiveBaseCost[73] = 125.0;
   serpUILiveDamageProto[73] = kbProtoUnitGetID("ForestFire");
   serpUILiveBaseDamage[295] = 0.6;
   serpUILiveTextProto[73] = kbProtoUnitGetID("SerpUICarrier_Power_ForestFireHIDDEN");
   serpUILivePowerCardStart[73] = 42;
   serpUILivePowerNames[74] = "ImplodeSPC";
   serpUILiveBaseCost[74] = 350.0;
   serpUILiveTextProto[74] = kbProtoUnitGetID("SerpUICarrier_Power_ImplodeSPC");
   serpUILivePowerCardStart[74] = 42;
   serpUILivePowerNames[75] = "ImplodeSPCShorter";
   serpUILiveBaseCost[75] = 350.0;
   serpUILiveTextProto[75] = kbProtoUnitGetID("SerpUICarrier_Power_ImplodeSPCShorter");
   serpUILivePowerCardStart[75] = 42;
   serpUILivePowerNames[76] = "BlazingPrairieSPC";
   serpUILiveBaseCost[76] = 60.0;
   serpUILiveTextProto[76] = kbProtoUnitGetID("SerpUICarrier_Power_BlazingPrairieSPC");
   serpUILivePowerCardStart[76] = 42;
   serpUILivePowerNames[77] = "CurseOfRaCheat";
   serpUILiveHasPhases[77] = 1;
   serpUILiveBaseDuration[77] = 25.0;
   serpUILiveBaseCost[77] = 350.0;
   serpUILiveTextProto[77] = kbProtoUnitGetID("SerpUICarrier_Power_CurseOfRaCheat");
   serpUILivePowerCardStart[77] = 42;
   serpUILiveSpawnLineStart[42] = 63;
   serpUILiveSpawnDescription[42] = kbProtoUnitGetID("MummyCurseOfRaCheat");
   serpUILiveSpawnSummary[42] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_42");
   serpUILiveSpawnPortrait[42] = "/resources/egyptian/player_color/units/mummy_icon.png";
   serpUILiveSpawnLineText[63] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_63");
   serpUILiveSpawnStart[63] = 256;
   serpUILiveSpawnLineTileCount[63] = 6;
   serpUILiveSpawnPrefix[256] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_256");
   serpUILiveSpawnProto[256] = kbProtoUnitGetID("MummyCurseOfRaCheat");
   serpUILiveSpawnType[256] = cProtoStatMaxHP;
   serpUILiveSpawnBase[256] = 450.0;
   serpUILiveSpawnPrefix[257] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_257");
   serpUILiveSpawnProto[257] = kbProtoUnitGetID("MummyCurseOfRaCheat");
   serpUILiveSpawnType[257] = cProtoStatLOS;
   serpUILiveSpawnBase[257] = 16.0;
   serpUILiveSpawnUnit[257] = " m";
   serpUILiveSpawnPrefix[258] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_258");
   serpUILiveSpawnProto[258] = kbProtoUnitGetID("MummyCurseOfRaCheat");
   serpUILiveSpawnType[258] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[258] = 4.0;
   serpUILiveSpawnPrefix[259] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_259");
   serpUILiveSpawnProto[259] = kbProtoUnitGetID("MummyCurseOfRaCheat");
   serpUILiveSpawnGetter[259] = cSerpUISpawnArmor;
   serpUILiveSpawnType[259] = cProtoStatArmorHack;
   serpUILiveSpawnBase[259] = 35.0;
   serpUILiveSpawnUnit[259] = "%";
   serpUILiveSpawnPrefix[260] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_260");
   serpUILiveSpawnProto[260] = kbProtoUnitGetID("MummyCurseOfRaCheat");
   serpUILiveSpawnGetter[260] = cSerpUISpawnArmor;
   serpUILiveSpawnType[260] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[260] = 50.0;
   serpUILiveSpawnUnit[260] = "%";
   serpUILiveSpawnPrefix[261] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_261");
   serpUILiveSpawnProto[261] = kbProtoUnitGetID("MummyCurseOfRaCheat");
   serpUILiveSpawnGetter[261] = cSerpUISpawnArmor;
   serpUILiveSpawnType[261] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[261] = 80.0;
   serpUILiveSpawnUnit[261] = "%";
   serpUILiveSpawnTail[63] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_63");
   serpUILiveSpawnLineText[64] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_64");
   serpUILiveSpawnStart[64] = 262;
   serpUILiveSpawnLineTileCount[64] = 6;
   serpUILiveSpawnPrefix[262] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_262");
   serpUILiveSpawnProto[262] = kbProtoUnitGetID("MummyCurseOfRaCheat");
   serpUILiveSpawnGetter[262] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[262] = "RangedAttack";
   serpUILiveSpawnType[262] = cXSDamageTypePierce;
   serpUILiveSpawnBase[262] = 30.0;
   serpUILiveSpawnPrefix[263] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_263");
   serpUILiveSpawnProto[263] = kbProtoUnitGetID("MummyCurseOfRaCheat");
   serpUILiveSpawnGetter[263] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[263] = "RangedAttack";
   serpUILiveSpawnType[263] = cActionStatROF;
   serpUILiveSpawnBase[263] = 1.7;
   serpUILiveSpawnUnit[263] = " s";
   serpUILiveSpawnPrefix[264] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_264");
   serpUILiveSpawnProto[264] = kbProtoUnitGetID("MummyCurseOfRaCheat");
   serpUILiveSpawnGetter[264] = cSerpUISpawnRange;
   serpUILiveSpawnAction[264] = "RangedAttack";
   serpUILiveSpawnType[264] = -1;
   serpUILiveSpawnBase[264] = 12.0;
   serpUILiveSpawnUnit[264] = " m";
   serpUILiveSpawnTail[64] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_64");
   serpUILiveSpawnLineStart[43] = 65;
   serpUILiveSpawnDescription[43] = kbProtoUnitGetID("MinionCurseOfRaCheat");
   serpUILiveSpawnSummary[43] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_43");
   serpUILiveSpawnPortrait[43] = "/resources/egyptian/player_color/units/minion_icon.png";
   serpUILiveSpawnLineText[65] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_65");
   serpUILiveSpawnStart[65] = 265;
   serpUILiveSpawnLineTileCount[65] = 7;
   serpUILiveSpawnPrefix[265] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_265");
   serpUILiveSpawnProto[265] = kbProtoUnitGetID("MinionCurseOfRaCheat");
   serpUILiveSpawnType[265] = cProtoStatMaxHP;
   serpUILiveSpawnBase[265] = 140.0;
   serpUILiveSpawnPrefix[266] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_266");
   serpUILiveSpawnProto[266] = kbProtoUnitGetID("MinionCurseOfRaCheat");
   serpUILiveSpawnType[266] = cProtoStatLOS;
   serpUILiveSpawnBase[266] = 16.0;
   serpUILiveSpawnUnit[266] = " m";
   serpUILiveSpawnPrefix[267] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_267");
   serpUILiveSpawnProto[267] = kbProtoUnitGetID("MinionCurseOfRaCheat");
   serpUILiveSpawnType[267] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[267] = 60.0;
   serpUILiveSpawnUnit[267] = " s";
   serpUILiveSpawnPrefix[268] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_268");
   serpUILiveSpawnProto[268] = kbProtoUnitGetID("MinionCurseOfRaCheat");
   serpUILiveSpawnType[268] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[268] = 4.75;
   serpUILiveSpawnPrefix[269] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_269");
   serpUILiveSpawnProto[269] = kbProtoUnitGetID("MinionCurseOfRaCheat");
   serpUILiveSpawnGetter[269] = cSerpUISpawnArmor;
   serpUILiveSpawnType[269] = cProtoStatArmorHack;
   serpUILiveSpawnBase[269] = 35.0;
   serpUILiveSpawnUnit[269] = "%";
   serpUILiveSpawnPrefix[270] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_270");
   serpUILiveSpawnProto[270] = kbProtoUnitGetID("MinionCurseOfRaCheat");
   serpUILiveSpawnGetter[270] = cSerpUISpawnArmor;
   serpUILiveSpawnType[270] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[270] = 40.0;
   serpUILiveSpawnUnit[270] = "%";
   serpUILiveSpawnPrefix[271] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_271");
   serpUILiveSpawnProto[271] = kbProtoUnitGetID("MinionCurseOfRaCheat");
   serpUILiveSpawnGetter[271] = cSerpUISpawnArmor;
   serpUILiveSpawnType[271] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[271] = 80.0;
   serpUILiveSpawnUnit[271] = "%";
   serpUILiveSpawnTail[65] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_65");
   serpUILiveSpawnLineText[66] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_66");
   serpUILiveSpawnStart[66] = 272;
   serpUILiveSpawnLineTileCount[66] = 6;
   serpUILiveSpawnPrefix[272] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_272");
   serpUILiveSpawnProto[272] = kbProtoUnitGetID("MinionCurseOfRaCheat");
   serpUILiveSpawnGetter[272] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[272] = "HandAttack";
   serpUILiveSpawnType[272] = cXSDamageTypeHack;
   serpUILiveSpawnBase[272] = 10.0;
   serpUILiveSpawnPrefix[273] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_273");
   serpUILiveSpawnProto[273] = kbProtoUnitGetID("MinionCurseOfRaCheat");
   serpUILiveSpawnGetter[273] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[273] = "HandAttack";
   serpUILiveSpawnType[273] = cActionStatROF;
   serpUILiveSpawnBase[273] = 0.9;
   serpUILiveSpawnUnit[273] = " s";
   serpUILiveSpawnPrefix[274] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_274");
   serpUILiveSpawnProto[274] = kbProtoUnitGetID("MinionCurseOfRaCheat");
   serpUILiveSpawnGetter[274] = cSerpUISpawnRange;
   serpUILiveSpawnAction[274] = "HandAttack";
   serpUILiveSpawnType[274] = -1;
   serpUILiveSpawnBase[274] = 0.5;
   serpUILiveSpawnUnit[274] = " m";
   serpUILiveSpawnTail[66] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_66");
   serpUILivePowerNames[78] = "AOTGMeteor";
   serpUILiveBaseRadius[78] = 25.0;
   serpUILiveHasPhases[78] = 1;
   serpUILiveBaseDuration[78] = 7.0;
   serpUILiveTextProto[78] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGMeteor");
   serpUILivePowerCardStart[78] = 44;
   serpUILivePowerNames[79] = "AOTGBolt";
   serpUILiveDamageProto[79] = kbProtoUnitGetID("BoltStrike");
   serpUILiveBaseDamage[319] = 10000.0;
   serpUILiveTextProto[79] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGBolt");
   serpUILivePowerCardStart[79] = 44;
}
void serpUILiveLoadCatalog80()
{
   serpUILivePowerNames[80] = "AOTGFrost";
   serpUILiveBaseRadius[80] = 10.0;
   serpUILiveBaseDuration[80] = 10.0;
   serpUILiveTextProto[80] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGFrost");
   serpUILivePowerCardStart[80] = 44;
   serpUILivePowerNames[81] = "AOTGFimbulwinter";
   serpUILiveHasPhases[81] = 1;
   serpUILiveBaseDuration[81] = 36.0;
   serpUILiveTextProto[81] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGFimbulwinter");
   serpUILivePowerCardStart[81] = 44;
   serpUILiveSpawnLineStart[44] = 67;
   serpUILiveSpawnDescription[44] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnSummary[44] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_44");
   serpUILiveSpawnPortrait[44] = "/resources/norse/player_color/units/fimbulwinter_wolf_icon.png";
   serpUILiveSpawnLineText[67] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_67");
   serpUILiveSpawnStart[67] = 275;
   serpUILiveSpawnLineTileCount[67] = 6;
   serpUILiveSpawnPrefix[275] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_275");
   serpUILiveSpawnProto[275] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnType[275] = cProtoStatMaxHP;
   serpUILiveSpawnBase[275] = 180.0;
   serpUILiveSpawnPrefix[276] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_276");
   serpUILiveSpawnProto[276] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnType[276] = cProtoStatLOS;
   serpUILiveSpawnBase[276] = 16.0;
   serpUILiveSpawnUnit[276] = " m";
   serpUILiveSpawnPrefix[277] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_277");
   serpUILiveSpawnProto[277] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnType[277] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[277] = 6.0;
   serpUILiveSpawnPrefix[278] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_278");
   serpUILiveSpawnProto[278] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnGetter[278] = cSerpUISpawnArmor;
   serpUILiveSpawnType[278] = cProtoStatArmorHack;
   serpUILiveSpawnBase[278] = 20.0;
   serpUILiveSpawnUnit[278] = "%";
   serpUILiveSpawnPrefix[279] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_279");
   serpUILiveSpawnProto[279] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnGetter[279] = cSerpUISpawnArmor;
   serpUILiveSpawnType[279] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[279] = 40.0;
   serpUILiveSpawnUnit[279] = "%";
   serpUILiveSpawnPrefix[280] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_280");
   serpUILiveSpawnProto[280] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnGetter[280] = cSerpUISpawnArmor;
   serpUILiveSpawnType[280] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[280] = 80.0;
   serpUILiveSpawnUnit[280] = "%";
   serpUILiveSpawnTail[67] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_67");
   serpUILiveSpawnLineText[68] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_68");
   serpUILiveSpawnStart[68] = 281;
   serpUILiveSpawnLineTileCount[68] = 5;
   serpUILiveSpawnPrefix[281] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_281");
   serpUILiveSpawnProto[281] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnGetter[281] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[281] = "HandAttack";
   serpUILiveSpawnType[281] = cXSDamageTypeHack;
   serpUILiveSpawnBase[281] = 21.0;
   serpUILiveSpawnPrefix[282] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_282");
   serpUILiveSpawnProto[282] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnGetter[282] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[282] = "HandAttack";
   serpUILiveSpawnType[282] = cActionStatROF;
   serpUILiveSpawnBase[282] = 1.5;
   serpUILiveSpawnUnit[282] = " s";
   serpUILiveSpawnPrefix[283] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_283");
   serpUILiveSpawnProto[283] = kbProtoUnitGetID("FimbulwinterWolf");
   serpUILiveSpawnGetter[283] = cSerpUISpawnRange;
   serpUILiveSpawnAction[283] = "HandAttack";
   serpUILiveSpawnType[283] = -1;
   serpUILiveSpawnBase[283] = 0.5;
   serpUILiveSpawnUnit[283] = " m";
   serpUILiveSpawnTail[68] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_68");
   serpUILivePowerNames[82] = "AOTGForestFire";
   serpUILiveBaseDuration[82] = 15.0;
   serpUILiveDamageProto[82] = kbProtoUnitGetID("ForestFire");
   serpUILiveBaseDamage[331] = 0.6;
   serpUILiveTextProto[82] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGForestFire");
   serpUILivePowerCardStart[82] = 45;
   serpUILivePowerNames[83] = "AOTGGaiaForest";
   serpUILiveBaseRadius[83] = 20.0;
   serpUILiveTextProto[83] = kbProtoUnitGetID("SerpUICarrier_Power_AOTGGaiaForest");
   serpUILivePowerCardStart[83] = 45;
   serpUILiveSpawnLineStart[45] = 69;
   serpUILiveSpawnDescription[45] = kbProtoUnitGetID("TreeGaia");
   serpUILiveSpawnSummary[45] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_45");
   serpUILiveSpawnPortrait[45] = "/resources/nature/trees/tree_gaia_icon.png";
   serpUILiveSpawnLineText[69] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_69");
   serpUILiveSpawnStart[69] = 284;
   serpUILiveSpawnLineTileCount[69] = 3;
   serpUILiveSpawnPrefix[284] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_284");
   serpUILiveSpawnProto[284] = kbProtoUnitGetID("TreeGaia");
   serpUILiveSpawnType[284] = cProtoStatMaxHP;
   serpUILiveSpawnBase[284] = 20.0;
   serpUILiveSpawnTail[69] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_69");
   serpUILivePowerNames[84] = "GauntletChaosMeteor";
   serpUILiveBaseRadius[84] = 25.0;
   serpUILiveHasPhases[84] = 1;
   serpUILiveBaseDuration[84] = 15.0;
   serpUILiveBaseCost[84] = 350.0;
   serpUILiveTextProto[84] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosMeteor");
   serpUILivePowerCardStart[84] = 46;
   serpUILivePowerNames[85] = "GauntletChaosTornado";
   serpUILiveBaseDuration[85] = 20.0;
   serpUILiveBaseCost[85] = 350.0;
   serpUILiveTextProto[85] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosTornado");
   serpUILivePowerCardStart[85] = 46;
   serpUILiveSpawnLineStart[46] = 70;
   serpUILiveSpawnSummary[46] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_46");
   serpUILiveSpawnPortrait[46] = "/resources/egyptian/static_color/god_powers/tornado_icon.png";
   serpUILiveSpawnLineText[70] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_70");
   serpUILiveSpawnStart[70] = 285;
   serpUILiveSpawnLineTileCount[70] = 2;
   serpUILiveSpawnPrefix[285] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_285");
   serpUILiveSpawnProto[285] = kbProtoUnitGetID("GauntletChaosTornado");
   serpUILiveSpawnType[285] = cProtoStatLOS;
   serpUILiveSpawnBase[285] = 25.0;
   serpUILiveSpawnUnit[285] = " m";
   serpUILiveSpawnPrefix[286] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_286");
   serpUILiveSpawnProto[286] = kbProtoUnitGetID("GauntletChaosTornado");
   serpUILiveSpawnType[286] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[286] = 5.0;
   serpUILiveSpawnTail[70] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_70");
   serpUILivePowerNames[86] = "GauntletChaosEarthquake";
   serpUILiveBaseRadius[86] = 35.0;
   serpUILiveBaseDuration[86] = 12.0;
   serpUILiveBaseCost[86] = 350.0;
   serpUILiveTextProto[86] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosEarthquake");
   serpUILivePowerCardStart[86] = 47;
   serpUILivePowerNames[87] = "GauntletChaosThunderBurst";
   serpUILiveBaseRadius[87] = 20.0;
   serpUILiveBaseDuration[87] = 15.0;
   serpUILiveBaseCost[87] = 200.0;
   serpUILiveTextProto[87] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosThunderBurst");
   serpUILivePowerCardStart[87] = 47;
}
void serpUILiveLoadCatalog88()
{
   serpUILivePowerNames[88] = "GauntletChaosNidhogg";
   serpUILiveBaseCost[88] = 350.0;
   serpUILiveTextProto[88] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosNidhogg");
   serpUILivePowerCardStart[88] = 47;
   serpUILiveSpawnLineStart[47] = 71;
   serpUILiveSpawnDescription[47] = kbProtoUnitGetID("GauntletChaosNidhogg");
   serpUILiveSpawnSummary[47] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_47");
   serpUILiveSpawnPortrait[47] = "/resources/norse/player_color/units/nidhogg_icon.png";
   serpUILiveSpawnLineText[71] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_71");
   serpUILiveSpawnStart[71] = 287;
   serpUILiveSpawnLineTileCount[71] = 6;
   serpUILiveSpawnPrefix[287] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_287");
   serpUILiveSpawnProto[287] = kbProtoUnitGetID("GauntletChaosNidhogg");
   serpUILiveSpawnType[287] = cProtoStatMaxHP;
   serpUILiveSpawnBase[287] = 300.0;
   serpUILiveSpawnPrefix[288] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_288");
   serpUILiveSpawnProto[288] = kbProtoUnitGetID("GauntletChaosNidhogg");
   serpUILiveSpawnType[288] = cProtoStatLOS;
   serpUILiveSpawnBase[288] = 20.0;
   serpUILiveSpawnUnit[288] = " m";
   serpUILiveSpawnPrefix[289] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_289");
   serpUILiveSpawnProto[289] = kbProtoUnitGetID("GauntletChaosNidhogg");
   serpUILiveSpawnType[289] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[289] = 5.0;
   serpUILiveSpawnPrefix[290] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_290");
   serpUILiveSpawnProto[290] = kbProtoUnitGetID("GauntletChaosNidhogg");
   serpUILiveSpawnGetter[290] = cSerpUISpawnArmor;
   serpUILiveSpawnType[290] = cProtoStatArmorHack;
   serpUILiveSpawnBase[290] = 50.0;
   serpUILiveSpawnUnit[290] = "%";
   serpUILiveSpawnPrefix[291] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_291");
   serpUILiveSpawnProto[291] = kbProtoUnitGetID("GauntletChaosNidhogg");
   serpUILiveSpawnGetter[291] = cSerpUISpawnArmor;
   serpUILiveSpawnType[291] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[291] = 50.0;
   serpUILiveSpawnUnit[291] = "%";
   serpUILiveSpawnPrefix[292] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_292");
   serpUILiveSpawnProto[292] = kbProtoUnitGetID("GauntletChaosNidhogg");
   serpUILiveSpawnGetter[292] = cSerpUISpawnArmor;
   serpUILiveSpawnType[292] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[292] = 80.0;
   serpUILiveSpawnUnit[292] = "%";
   serpUILiveSpawnTail[71] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_71");
   serpUILiveSpawnLineText[72] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_72");
   serpUILiveSpawnStart[72] = 293;
   serpUILiveSpawnLineTileCount[72] = 7;
   serpUILiveSpawnPrefix[293] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_293");
   serpUILiveSpawnProto[293] = kbProtoUnitGetID("GauntletChaosNidhogg");
   serpUILiveSpawnGetter[293] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[293] = "RangedAttack";
   serpUILiveSpawnType[293] = cXSDamageTypeHack;
   serpUILiveSpawnBase[293] = 15.0;
   serpUILiveSpawnPrefix[294] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_294");
   serpUILiveSpawnProto[294] = kbProtoUnitGetID("GauntletChaosNidhogg");
   serpUILiveSpawnGetter[294] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[294] = "RangedAttack";
   serpUILiveSpawnType[294] = cXSDamageTypeCrush;
   serpUILiveSpawnBase[294] = 20.0;
   serpUILiveSpawnPrefix[295] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_295");
   serpUILiveSpawnProto[295] = kbProtoUnitGetID("GauntletChaosNidhogg");
   serpUILiveSpawnGetter[295] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[295] = "RangedAttack";
   serpUILiveSpawnType[295] = cActionStatROF;
   serpUILiveSpawnBase[295] = 2.0;
   serpUILiveSpawnUnit[295] = " s";
   serpUILiveSpawnPrefix[296] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_296");
   serpUILiveSpawnProto[296] = kbProtoUnitGetID("GauntletChaosNidhogg");
   serpUILiveSpawnGetter[296] = cSerpUISpawnRange;
   serpUILiveSpawnAction[296] = "RangedAttack";
   serpUILiveSpawnType[296] = -1;
   serpUILiveSpawnBase[296] = 4.0;
   serpUILiveSpawnUnit[296] = " m";
   serpUILiveSpawnPrefix[297] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_297");
   serpUILiveSpawnProto[297] = kbProtoUnitGetID("GauntletChaosNidhogg");
   serpUILiveSpawnGetter[297] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[297] = "RangedAttack";
   serpUILiveSpawnType[297] = cActionStatDamageArea;
   serpUILiveSpawnBase[297] = 8.0;
   serpUILiveSpawnUnit[297] = " m";
   serpUILiveSpawnTail[72] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_72");
   serpUILiveSpawnLineText[73] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_73");
   serpUILiveSpawnStart[73] = 298;
   serpUILiveSpawnLineTileCount[73] = 8;
   serpUILiveSpawnPrefix[298] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_298");
   serpUILiveSpawnProto[298] = kbProtoUnitGetID("GauntletChaosNidhogg");
   serpUILiveSpawnGetter[298] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[298] = "FlyingUnitAttack";
   serpUILiveSpawnType[298] = cXSDamageTypeHack;
   serpUILiveSpawnBase[298] = 15.0;
   serpUILiveSpawnPrefix[299] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_299");
   serpUILiveSpawnProto[299] = kbProtoUnitGetID("GauntletChaosNidhogg");
   serpUILiveSpawnGetter[299] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[299] = "FlyingUnitAttack";
   serpUILiveSpawnType[299] = cXSDamageTypeCrush;
   serpUILiveSpawnBase[299] = 20.0;
   serpUILiveSpawnPrefix[300] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_300");
   serpUILiveSpawnProto[300] = kbProtoUnitGetID("GauntletChaosNidhogg");
   serpUILiveSpawnGetter[300] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[300] = "FlyingUnitAttack";
   serpUILiveSpawnType[300] = cActionStatROF;
   serpUILiveSpawnBase[300] = 2.0;
   serpUILiveSpawnUnit[300] = " s";
   serpUILiveSpawnPrefix[301] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_301");
   serpUILiveSpawnProto[301] = kbProtoUnitGetID("GauntletChaosNidhogg");
   serpUILiveSpawnGetter[301] = cSerpUISpawnRange;
   serpUILiveSpawnAction[301] = "FlyingUnitAttack";
   serpUILiveSpawnType[301] = -1;
   serpUILiveSpawnBase[301] = 4.0;
   serpUILiveSpawnUnit[301] = " m";
   serpUILiveSpawnPrefix[302] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_302");
   serpUILiveSpawnProto[302] = kbProtoUnitGetID("GauntletChaosNidhogg");
   serpUILiveSpawnGetter[302] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[302] = "FlyingUnitAttack";
   serpUILiveSpawnType[302] = cActionStatDamageArea;
   serpUILiveSpawnBase[302] = 8.0;
   serpUILiveSpawnUnit[302] = " m";
   serpUILiveSpawnTail[73] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_73");
   serpUILivePowerNames[89] = "GauntletChaosLightningStorm";
   serpUILiveBaseRadius[89] = 40.0;
   serpUILiveHasPhases[89] = 1;
   serpUILiveBaseDuration[89] = 15.0;
   serpUILiveBaseCost[89] = 350.0;
   serpUILiveTextProto[89] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosLightningStorm");
   serpUILivePowerCardStart[89] = 48;
   serpUILivePowerNames[90] = "GauntletChaosSwampland";
   serpUILiveBaseRadius[90] = 18.0;
   serpUILiveBaseDuration[90] = 30.0;
   serpUILiveBaseCost[90] = 100.0;
   serpUILiveTextProto[90] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosSwampland");
   serpUILivePowerCardStart[90] = 48;
   serpUILivePowerNames[91] = "GauntletChaosPestilence";
   serpUILiveBaseRadius[91] = 50.0;
   serpUILiveBaseDuration[91] = 25.0;
   serpUILiveBaseCost[91] = 50.0;
   serpUILiveTextProto[91] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosPestilence");
   serpUILivePowerCardStart[91] = 48;
   serpUILivePowerNames[92] = "FavorStashFortifiedPerimeter";
   serpUILiveBaseCost[92] = 50.0;
   serpUILiveTextProto[92] = kbProtoUnitGetID("SerpUICarrier_Power_FavorStashFortifiedPerimeter");
   serpUILivePowerCardStart[92] = 48;
   serpUILiveSpawnLineStart[48] = 74;
   serpUILiveSpawnDescription[48] = kbProtoUnitGetID("FavorStashSentinel");
   serpUILiveSpawnSummary[48] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_48");
   serpUILiveSpawnPortrait[48] = "/resources/greek/player_color/units/sentinel_icon.png";
   serpUILiveSpawnLineText[74] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_74");
   serpUILiveSpawnStart[74] = 303;
   serpUILiveSpawnLineTileCount[74] = 5;
   serpUILiveSpawnPrefix[303] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_303");
   serpUILiveSpawnProto[303] = kbProtoUnitGetID("FavorStashSentinel");
   serpUILiveSpawnType[303] = cProtoStatMaxHP;
   serpUILiveSpawnBase[303] = 1000.0;
   serpUILiveSpawnPrefix[304] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_304");
   serpUILiveSpawnProto[304] = kbProtoUnitGetID("FavorStashSentinel");
   serpUILiveSpawnType[304] = cProtoStatLOS;
   serpUILiveSpawnBase[304] = 26.0;
   serpUILiveSpawnUnit[304] = " m";
   serpUILiveSpawnPrefix[305] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_305");
   serpUILiveSpawnProto[305] = kbProtoUnitGetID("FavorStashSentinel");
   serpUILiveSpawnGetter[305] = cSerpUISpawnArmor;
   serpUILiveSpawnType[305] = cProtoStatArmorHack;
   serpUILiveSpawnBase[305] = 65.0;
   serpUILiveSpawnUnit[305] = "%";
   serpUILiveSpawnPrefix[306] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_306");
   serpUILiveSpawnProto[306] = kbProtoUnitGetID("FavorStashSentinel");
   serpUILiveSpawnGetter[306] = cSerpUISpawnArmor;
   serpUILiveSpawnType[306] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[306] = 90.0;
   serpUILiveSpawnUnit[306] = "%";
   serpUILiveSpawnPrefix[307] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_307");
   serpUILiveSpawnProto[307] = kbProtoUnitGetID("FavorStashSentinel");
   serpUILiveSpawnGetter[307] = cSerpUISpawnArmor;
   serpUILiveSpawnType[307] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[307] = 65.0;
   serpUILiveSpawnUnit[307] = "%";
   serpUILiveSpawnTail[74] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_74");
   serpUILiveSpawnLineText[75] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_75");
   serpUILiveSpawnStart[75] = 308;
   serpUILiveSpawnLineTileCount[75] = 4;
   serpUILiveSpawnPrefix[308] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_308");
   serpUILiveSpawnProto[308] = kbProtoUnitGetID("FavorStashSentinel");
   serpUILiveSpawnGetter[308] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[308] = "RangedAttack";
   serpUILiveSpawnType[308] = cXSDamageTypePierce;
   serpUILiveSpawnBase[308] = 30.0;
   serpUILiveSpawnPrefix[309] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_309");
   serpUILiveSpawnProto[309] = kbProtoUnitGetID("FavorStashSentinel");
   serpUILiveSpawnGetter[309] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[309] = "RangedAttack";
   serpUILiveSpawnType[309] = cActionStatROF;
   serpUILiveSpawnBase[309] = 2.0;
   serpUILiveSpawnUnit[309] = " s";
   serpUILiveSpawnPrefix[310] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_310");
   serpUILiveSpawnProto[310] = kbProtoUnitGetID("FavorStashSentinel");
   serpUILiveSpawnGetter[310] = cSerpUISpawnRange;
   serpUILiveSpawnAction[310] = "RangedAttack";
   serpUILiveSpawnType[310] = -1;
   serpUILiveSpawnBase[310] = 18.0;
   serpUILiveSpawnUnit[310] = " m";
   serpUILiveSpawnTail[75] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_75");
   serpUILivePowerNames[93] = "GauntletChaosEclipse";
   serpUILiveHasPhases[93] = 1;
   serpUILiveBaseDuration[93] = 30.0;
   serpUILiveBaseCost[93] = 90.0;
   serpUILiveTextProto[93] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosEclipse");
   serpUILivePowerCardStart[93] = 49;
   serpUILivePowerNames[94] = "GauntletChaosCeaseFire";
   serpUILiveBaseDuration[94] = 15.0;
   serpUILiveBaseCost[94] = 75.0;
   serpUILiveTextProto[94] = kbProtoUnitGetID("SerpUICarrier_Power_GauntletChaosCeaseFire");
   serpUILivePowerCardStart[94] = 49;
   serpUILivePowerNames[95] = "ThePeachBlossomSpring";
   serpUILiveBaseCost[95] = 100.0;
   serpUILiveTextProto[95] = kbProtoUnitGetID("SerpUICarrier_Power_ThePeachBlossomSpring");
   serpUILivePowerCardStart[95] = 49;
   serpUILiveSpawnLineStart[49] = 76;
   serpUILiveSpawnDescription[49] = kbProtoUnitGetID("ThePeachBlossomSpring");
   serpUILiveSpawnSummary[49] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_49");
   serpUILiveSpawnPortrait[49] = "/resources/chinese/static_color/god_powers/the_peach_blossom_spring_power_icon.png";
   serpUILiveSpawnLineText[76] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_76");
   serpUILiveSpawnStart[76] = 311;
   serpUILiveSpawnLineTileCount[76] = 3;
   serpUILiveSpawnPrefix[311] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_311");
   serpUILiveSpawnProto[311] = kbProtoUnitGetID("ThePeachBlossomSpring");
   serpUILiveSpawnType[311] = cProtoStatLOS;
   serpUILiveSpawnBase[311] = 15.0;
   serpUILiveSpawnUnit[311] = " m";
   serpUILiveSpawnTail[76] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_76");
   serpUILiveSpawnLineStart[50] = 77;
   serpUILiveSpawnDescription[50] = kbProtoUnitGetID("Panda");
   serpUILiveSpawnSummary[50] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_50");
   serpUILiveSpawnPortrait[50] = "/resources/nature/animals/land/panda_icon.png";
   serpUILiveSpawnLineText[77] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_77");
   serpUILiveSpawnStart[77] = 312;
   serpUILiveSpawnLineTileCount[77] = 6;
   serpUILiveSpawnPrefix[312] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_312");
   serpUILiveSpawnProto[312] = kbProtoUnitGetID("Panda");
   serpUILiveSpawnType[312] = cProtoStatMaxHP;
   serpUILiveSpawnBase[312] = 99.0;
   serpUILiveSpawnPrefix[313] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_313");
   serpUILiveSpawnProto[313] = kbProtoUnitGetID("Panda");
   serpUILiveSpawnType[313] = cProtoStatLOS;
   serpUILiveSpawnBase[313] = 18.0;
   serpUILiveSpawnUnit[313] = " m";
   serpUILiveSpawnPrefix[314] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_314");
   serpUILiveSpawnProto[314] = kbProtoUnitGetID("Panda");
   serpUILiveSpawnType[314] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[314] = 3.0;
   serpUILiveSpawnPrefix[315] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_315");
   serpUILiveSpawnProto[315] = kbProtoUnitGetID("Panda");
   serpUILiveSpawnGetter[315] = cSerpUISpawnArmor;
   serpUILiveSpawnType[315] = cProtoStatArmorHack;
   serpUILiveSpawnBase[315] = 99.0;
   serpUILiveSpawnUnit[315] = "%";
   serpUILiveSpawnPrefix[316] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_316");
   serpUILiveSpawnProto[316] = kbProtoUnitGetID("Panda");
   serpUILiveSpawnGetter[316] = cSerpUISpawnArmor;
   serpUILiveSpawnType[316] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[316] = 99.0;
   serpUILiveSpawnUnit[316] = "%";
   serpUILiveSpawnPrefix[317] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_317");
   serpUILiveSpawnProto[317] = kbProtoUnitGetID("Panda");
   serpUILiveSpawnGetter[317] = cSerpUISpawnArmor;
   serpUILiveSpawnType[317] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[317] = 99.0;
   serpUILiveSpawnUnit[317] = "%";
   serpUILiveSpawnTail[77] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_77");
}
void serpUILiveLoadCatalog96()
{
   serpUILivePowerNames[96] = "Creation";
   serpUILiveBaseDuration[96] = 120.0;
   serpUILiveBaseCost[96] = 75.0;
   serpUILiveTextProto[96] = kbProtoUnitGetID("SerpUICarrier_Power_Creation");
   serpUILivePowerCardStart[96] = 51;
   serpUILiveSpawnLineStart[51] = 78;
   serpUILiveSpawnDescription[51] = kbProtoUnitGetID("VillagerChineseClay");
   serpUILiveSpawnSummary[51] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_51");
   serpUILiveSpawnPortrait[51] = "/resources/chinese/player_color/units/villager_chinese_clay_icon.png";
   serpUILiveSpawnLineText[78] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_78");
   serpUILiveSpawnStart[78] = 318;
   serpUILiveSpawnLineTileCount[78] = 7;
   serpUILiveSpawnPrefix[318] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_318");
   serpUILiveSpawnProto[318] = kbProtoUnitGetID("VillagerChineseClay");
   serpUILiveSpawnType[318] = cProtoStatMaxHP;
   serpUILiveSpawnBase[318] = 55.0;
   serpUILiveSpawnPrefix[319] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_319");
   serpUILiveSpawnProto[319] = kbProtoUnitGetID("VillagerChineseClay");
   serpUILiveSpawnType[319] = cProtoStatLOS;
   serpUILiveSpawnBase[319] = 14.0;
   serpUILiveSpawnUnit[319] = " m";
   serpUILiveSpawnPrefix[320] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_320");
   serpUILiveSpawnProto[320] = kbProtoUnitGetID("VillagerChineseClay");
   serpUILiveSpawnType[320] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[320] = 120.0;
   serpUILiveSpawnUnit[320] = " s";
   serpUILiveSpawnPrefix[321] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_321");
   serpUILiveSpawnProto[321] = kbProtoUnitGetID("VillagerChineseClay");
   serpUILiveSpawnType[321] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[321] = 3.8;
   serpUILiveSpawnPrefix[322] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_322");
   serpUILiveSpawnProto[322] = kbProtoUnitGetID("VillagerChineseClay");
   serpUILiveSpawnGetter[322] = cSerpUISpawnArmor;
   serpUILiveSpawnType[322] = cProtoStatArmorHack;
   serpUILiveSpawnBase[322] = 25.0;
   serpUILiveSpawnUnit[322] = "%";
   serpUILiveSpawnPrefix[323] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_323");
   serpUILiveSpawnProto[323] = kbProtoUnitGetID("VillagerChineseClay");
   serpUILiveSpawnGetter[323] = cSerpUISpawnArmor;
   serpUILiveSpawnType[323] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[323] = 35.0;
   serpUILiveSpawnUnit[323] = "%";
   serpUILiveSpawnPrefix[324] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_324");
   serpUILiveSpawnProto[324] = kbProtoUnitGetID("VillagerChineseClay");
   serpUILiveSpawnGetter[324] = cSerpUISpawnArmor;
   serpUILiveSpawnType[324] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[324] = 99.0;
   serpUILiveSpawnUnit[324] = "%";
   serpUILiveSpawnTail[78] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_78");
   serpUILiveSpawnLineText[79] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_79");
   serpUILiveSpawnStart[79] = 325;
   serpUILiveSpawnLineTileCount[79] = 3;
   serpUILiveSpawnPrefix[325] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_325");
   serpUILiveSpawnProto[325] = kbProtoUnitGetID("VillagerChineseClay");
   serpUILiveSpawnGetter[325] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[325] = "ChopAttack";
   serpUILiveSpawnType[325] = cXSDamageTypeHack;
   serpUILiveSpawnBase[325] = 8.0;
   serpUILiveSpawnPrefix[326] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_326");
   serpUILiveSpawnProto[326] = kbProtoUnitGetID("VillagerChineseClay");
   serpUILiveSpawnGetter[326] = cSerpUISpawnRange;
   serpUILiveSpawnAction[326] = "ChopAttack";
   serpUILiveSpawnType[326] = -1;
   serpUILiveSpawnBase[326] = 1.0;
   serpUILiveSpawnUnit[326] = " m";
   serpUILiveSpawnTail[79] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_79");
   serpUILiveSpawnLineText[80] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_80");
   serpUILiveSpawnStart[80] = 327;
   serpUILiveSpawnLineTileCount[80] = 4;
   serpUILiveSpawnPrefix[327] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_327");
   serpUILiveSpawnProto[327] = kbProtoUnitGetID("VillagerChineseClay");
   serpUILiveSpawnGetter[327] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[327] = "RangedAttack";
   serpUILiveSpawnType[327] = cXSDamageTypePierce;
   serpUILiveSpawnBase[327] = 12.0;
   serpUILiveSpawnPrefix[328] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_328");
   serpUILiveSpawnProto[328] = kbProtoUnitGetID("VillagerChineseClay");
   serpUILiveSpawnGetter[328] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[328] = "RangedAttack";
   serpUILiveSpawnType[328] = cActionStatROF;
   serpUILiveSpawnBase[328] = 2.0;
   serpUILiveSpawnUnit[328] = " s";
   serpUILiveSpawnPrefix[329] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_329");
   serpUILiveSpawnProto[329] = kbProtoUnitGetID("VillagerChineseClay");
   serpUILiveSpawnGetter[329] = cSerpUISpawnRange;
   serpUILiveSpawnAction[329] = "RangedAttack";
   serpUILiveSpawnType[329] = -1;
   serpUILiveSpawnBase[329] = 12.0;
   serpUILiveSpawnUnit[329] = " m";
   serpUILiveSpawnTail[80] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_80");
   serpUILiveSpawnLineText[81] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_81");
   serpUILiveSpawnStart[81] = 330;
   serpUILiveSpawnLineTileCount[81] = 5;
   serpUILiveSpawnPrefix[330] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_330");
   serpUILiveSpawnProto[330] = kbProtoUnitGetID("VillagerChineseClay");
   serpUILiveSpawnGetter[330] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[330] = "HandAttack";
   serpUILiveSpawnType[330] = cXSDamageTypeHack;
   serpUILiveSpawnBase[330] = 3.0;
   serpUILiveSpawnPrefix[331] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_331");
   serpUILiveSpawnProto[331] = kbProtoUnitGetID("VillagerChineseClay");
   serpUILiveSpawnGetter[331] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[331] = "HandAttack";
   serpUILiveSpawnType[331] = cActionStatROF;
   serpUILiveSpawnBase[331] = 1.0;
   serpUILiveSpawnUnit[331] = " s";
   serpUILiveSpawnPrefix[332] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_332");
   serpUILiveSpawnProto[332] = kbProtoUnitGetID("VillagerChineseClay");
   serpUILiveSpawnGetter[332] = cSerpUISpawnRange;
   serpUILiveSpawnAction[332] = "HandAttack";
   serpUILiveSpawnType[332] = -1;
   serpUILiveSpawnBase[332] = 0.5;
   serpUILiveSpawnUnit[332] = " m";
   serpUILiveSpawnTail[81] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_81");
   serpUILivePowerNames[97] = "ProsperousSeeds";
   serpUILiveBaseRadius[97] = 15.0;
   serpUILiveBaseCost[97] = 5.0;
   serpUILiveTextProto[97] = kbProtoUnitGetID("SerpUICarrier_Power_ProsperousSeeds");
   serpUILivePowerCardStart[97] = 52;
   serpUILiveSpawnLineStart[52] = 82;
   serpUILiveSpawnDescription[52] = kbProtoUnitGetID("FarmShennong");
   serpUILiveSpawnSummary[52] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_52");
   serpUILiveSpawnPortrait[52] = "/resources/chinese/static_color/buildings/farm_shennong_icon.png";
   serpUILiveSpawnLineText[82] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_82");
   serpUILiveSpawnStart[82] = 333;
   serpUILiveSpawnLineTileCount[82] = 7;
   serpUILiveSpawnPrefix[333] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_333");
   serpUILiveSpawnProto[333] = kbProtoUnitGetID("FarmShennong");
   serpUILiveSpawnType[333] = cProtoStatMaxHP;
   serpUILiveSpawnBase[333] = 600.0;
   serpUILiveSpawnPrefix[334] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_334");
   serpUILiveSpawnProto[334] = kbProtoUnitGetID("FarmShennong");
   serpUILiveSpawnType[334] = cProtoStatLOS;
   serpUILiveSpawnBase[334] = 6.0;
   serpUILiveSpawnUnit[334] = " m";
   serpUILiveSpawnPrefix[335] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_335");
   serpUILiveSpawnProto[335] = kbProtoUnitGetID("FarmShennong");
   serpUILiveSpawnGetter[335] = cSerpUISpawnArmor;
   serpUILiveSpawnType[335] = cProtoStatArmorHack;
   serpUILiveSpawnBase[335] = 30.0;
   serpUILiveSpawnUnit[335] = "%";
   serpUILiveSpawnPrefix[336] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_336");
   serpUILiveSpawnProto[336] = kbProtoUnitGetID("FarmShennong");
   serpUILiveSpawnGetter[336] = cSerpUISpawnArmor;
   serpUILiveSpawnType[336] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[336] = 80.0;
   serpUILiveSpawnUnit[336] = "%";
   serpUILiveSpawnPrefix[337] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_337");
   serpUILiveSpawnProto[337] = kbProtoUnitGetID("FarmShennong");
   serpUILiveSpawnGetter[337] = cSerpUISpawnArmor;
   serpUILiveSpawnType[337] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[337] = 5.0;
   serpUILiveSpawnUnit[337] = "%";
   serpUILiveSpawnTail[82] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_82");
   serpUILivePowerNames[98] = "LightningWeapons";
   serpUILiveBaseDuration[98] = 15.0;
   serpUILiveBaseCost[98] = 75.0;
   serpUILiveTextProto[98] = kbProtoUnitGetID("SerpUICarrier_Power_LightningWeapons");
   serpUILivePowerCardStart[98] = 53;
   serpUILivePowerNames[99] = "EarthWall";
   serpUILiveBaseRadius[99] = 40.0;
   serpUILiveBaseCost[99] = 75.0;
   serpUILiveTextProto[99] = kbProtoUnitGetID("SerpUICarrier_Power_EarthWall");
   serpUILivePowerCardStart[99] = 53;
   serpUILiveSpawnLineStart[53] = 83;
   serpUILiveSpawnDescription[53] = kbProtoUnitGetID("EarthWall");
   serpUILiveSpawnSummary[53] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_53");
   serpUILiveSpawnPortrait[53] = "/resources/chinese/static_color/buildings/earth_wall_icon.png";
   serpUILiveSpawnLineText[83] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_83");
   serpUILiveSpawnStart[83] = 338;
   serpUILiveSpawnLineTileCount[83] = 5;
   serpUILiveSpawnPrefix[338] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_338");
   serpUILiveSpawnProto[338] = kbProtoUnitGetID("EarthWall");
   serpUILiveSpawnType[338] = cProtoStatMaxHP;
   serpUILiveSpawnBase[338] = 600.0;
   serpUILiveSpawnPrefix[339] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_339");
   serpUILiveSpawnProto[339] = kbProtoUnitGetID("EarthWall");
   serpUILiveSpawnType[339] = cProtoStatLOS;
   serpUILiveSpawnBase[339] = 1.0;
   serpUILiveSpawnUnit[339] = " m";
   serpUILiveSpawnPrefix[340] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_340");
   serpUILiveSpawnProto[340] = kbProtoUnitGetID("EarthWall");
   serpUILiveSpawnGetter[340] = cSerpUISpawnArmor;
   serpUILiveSpawnType[340] = cProtoStatArmorHack;
   serpUILiveSpawnBase[340] = 50.0;
   serpUILiveSpawnUnit[340] = "%";
   serpUILiveSpawnPrefix[341] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_341");
   serpUILiveSpawnProto[341] = kbProtoUnitGetID("EarthWall");
   serpUILiveSpawnGetter[341] = cSerpUISpawnArmor;
   serpUILiveSpawnType[341] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[341] = 75.0;
   serpUILiveSpawnUnit[341] = "%";
   serpUILiveSpawnPrefix[342] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_342");
   serpUILiveSpawnProto[342] = kbProtoUnitGetID("EarthWall");
   serpUILiveSpawnGetter[342] = cSerpUISpawnArmor;
   serpUILiveSpawnType[342] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[342] = 5.0;
   serpUILiveSpawnUnit[342] = "%";
   serpUILiveSpawnTail[83] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_83");
   serpUILivePowerNames[100] = "Vanish";
   serpUILiveBaseRadius[100] = 20.0;
   serpUILiveBaseDuration[100] = 30.0;
   serpUILiveBaseCost[100] = 60.0;
   serpUILiveTextProto[100] = kbProtoUnitGetID("SerpUICarrier_Power_Vanish");
   serpUILivePowerCardStart[100] = 54;
   serpUILivePowerNames[101] = "ForestProtection";
   serpUILiveBaseRadius[101] = 30.0;
   serpUILiveBaseCost[101] = 125.0;
   serpUILiveTextProto[101] = kbProtoUnitGetID("SerpUICarrier_Power_ForestProtection");
   serpUILivePowerCardStart[101] = 54;
   serpUILivePowerNames[102] = "DroughtLand";
   serpUILiveBaseRadius[102] = 30.0;
   serpUILiveBaseDuration[102] = 60.0;
   serpUILiveBaseCost[102] = 125.0;
   serpUILiveTextProto[102] = kbProtoUnitGetID("SerpUICarrier_Power_DroughtLand");
   serpUILivePowerCardStart[102] = 54;
   serpUILivePowerNames[103] = "VenomBeast";
   serpUILiveBaseDuration[103] = 27.5;
   serpUILiveBaseCost[103] = 150.0;
   serpUILiveTextProto[103] = kbProtoUnitGetID("SerpUICarrier_Power_VenomBeast");
   serpUILivePowerCardStart[103] = 54;
   serpUILiveSpawnLineStart[54] = 84;
   serpUILiveSpawnDescription[54] = kbProtoUnitGetID("Fei");
   serpUILiveSpawnSummary[54] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_54");
   serpUILiveSpawnPortrait[54] = "/resources/chinese/player_color/units/fei_icon.png";
   serpUILiveSpawnLineText[84] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_84");
   serpUILiveSpawnStart[84] = 343;
   serpUILiveSpawnLineTileCount[84] = 6;
   serpUILiveSpawnPrefix[343] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_343");
   serpUILiveSpawnProto[343] = kbProtoUnitGetID("Fei");
   serpUILiveSpawnType[343] = cProtoStatMaxHP;
   serpUILiveSpawnBase[343] = 75.0;
   serpUILiveSpawnPrefix[344] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_344");
   serpUILiveSpawnProto[344] = kbProtoUnitGetID("Fei");
   serpUILiveSpawnType[344] = cProtoStatLOS;
   serpUILiveSpawnBase[344] = 16.0;
   serpUILiveSpawnUnit[344] = " m";
   serpUILiveSpawnPrefix[345] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_345");
   serpUILiveSpawnProto[345] = kbProtoUnitGetID("Fei");
   serpUILiveSpawnType[345] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[345] = 5.0;
   serpUILiveSpawnPrefix[346] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_346");
   serpUILiveSpawnProto[346] = kbProtoUnitGetID("Fei");
   serpUILiveSpawnGetter[346] = cSerpUISpawnArmor;
   serpUILiveSpawnType[346] = cProtoStatArmorHack;
   serpUILiveSpawnBase[346] = 10.0;
   serpUILiveSpawnUnit[346] = "%";
   serpUILiveSpawnPrefix[347] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_347");
   serpUILiveSpawnProto[347] = kbProtoUnitGetID("Fei");
   serpUILiveSpawnGetter[347] = cSerpUISpawnArmor;
   serpUILiveSpawnType[347] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[347] = 25.0;
   serpUILiveSpawnUnit[347] = "%";
   serpUILiveSpawnPrefix[348] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_348");
   serpUILiveSpawnProto[348] = kbProtoUnitGetID("Fei");
   serpUILiveSpawnGetter[348] = cSerpUISpawnArmor;
   serpUILiveSpawnType[348] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[348] = 99.0;
   serpUILiveSpawnUnit[348] = "%";
   serpUILiveSpawnTail[84] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_84");
   serpUILiveSpawnLineText[85] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_85");
   serpUILiveSpawnStart[85] = 349;
   serpUILiveSpawnLineTileCount[85] = 7;
   serpUILiveSpawnPrefix[349] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_349");
   serpUILiveSpawnProto[349] = kbProtoUnitGetID("Fei");
   serpUILiveSpawnGetter[349] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[349] = "HandAttack";
   serpUILiveSpawnType[349] = cXSDamageTypeHack;
   serpUILiveSpawnBase[349] = 9.0;
   serpUILiveSpawnPrefix[350] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_350");
   serpUILiveSpawnProto[350] = kbProtoUnitGetID("Fei");
   serpUILiveSpawnGetter[350] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[350] = "HandAttack";
   serpUILiveSpawnType[350] = cActionStatROF;
   serpUILiveSpawnBase[350] = 1.0;
   serpUILiveSpawnUnit[350] = " s";
   serpUILiveSpawnPrefix[351] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_351");
   serpUILiveSpawnProto[351] = kbProtoUnitGetID("Fei");
   serpUILiveSpawnGetter[351] = cSerpUISpawnRange;
   serpUILiveSpawnAction[351] = "HandAttack";
   serpUILiveSpawnType[351] = -1;
   serpUILiveSpawnBase[351] = 0.75;
   serpUILiveSpawnUnit[351] = " m";
   serpUILiveSpawnTail[85] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_85");
}
void serpUILiveLoadCatalog104()
{
   serpUILivePowerNames[104] = "GreatFlood";
   serpUILiveHasPhases[104] = 1;
   serpUILiveBaseDuration[104] = 10.0;
   serpUILiveBaseCost[104] = 350.0;
   serpUILiveTextProto[104] = kbProtoUnitGetID("SerpUICarrier_Power_GreatFlood");
   serpUILivePowerCardStart[104] = 55;
   serpUILivePowerNames[105] = "BlazingPrairie";
   serpUILiveBaseRadius[105] = 25.0;
   serpUILiveHasPhases[105] = 1;
   serpUILiveBaseDuration[105] = 16.0;
   serpUILiveBaseCost[105] = 350.0;
   serpUILiveDamageProto[105] = kbProtoUnitGetID("BlazingPrairieStrike");
   serpUILiveBaseDamage[423] = 10.0;
   serpUILiveTextProto[105] = kbProtoUnitGetID("SerpUICarrier_Power_BlazingPrairie");
   serpUILivePowerCardStart[105] = 55;
   serpUILivePowerNames[106] = "YinglongsWrath";
   serpUILiveBaseCost[106] = 350.0;
   serpUILiveTextProto[106] = kbProtoUnitGetID("SerpUICarrier_Power_YinglongsWrath");
   serpUILivePowerCardStart[106] = 55;
   serpUILiveSpawnLineStart[55] = 86;
   serpUILiveSpawnDescription[55] = kbProtoUnitGetID("YingLong");
   serpUILiveSpawnSummary[55] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_55");
   serpUILiveSpawnPortrait[55] = "/resources/chinese/player_color/units/yinglong_icon.png";
   serpUILiveSpawnLineText[86] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_86");
   serpUILiveSpawnStart[86] = 352;
   serpUILiveSpawnLineTileCount[86] = 6;
   serpUILiveSpawnPrefix[352] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_352");
   serpUILiveSpawnProto[352] = kbProtoUnitGetID("YingLong");
   serpUILiveSpawnType[352] = cProtoStatMaxHP;
   serpUILiveSpawnBase[352] = 2700.0;
   serpUILiveSpawnPrefix[353] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_353");
   serpUILiveSpawnProto[353] = kbProtoUnitGetID("YingLong");
   serpUILiveSpawnType[353] = cProtoStatLOS;
   serpUILiveSpawnBase[353] = 40.0;
   serpUILiveSpawnUnit[353] = " m";
   serpUILiveSpawnPrefix[354] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_354");
   serpUILiveSpawnProto[354] = kbProtoUnitGetID("YingLong");
   serpUILiveSpawnType[354] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[354] = 4.5;
   serpUILiveSpawnPrefix[355] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_355");
   serpUILiveSpawnProto[355] = kbProtoUnitGetID("YingLong");
   serpUILiveSpawnGetter[355] = cSerpUISpawnArmor;
   serpUILiveSpawnType[355] = cProtoStatArmorHack;
   serpUILiveSpawnBase[355] = 55.0;
   serpUILiveSpawnUnit[355] = "%";
   serpUILiveSpawnPrefix[356] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_356");
   serpUILiveSpawnProto[356] = kbProtoUnitGetID("YingLong");
   serpUILiveSpawnGetter[356] = cSerpUISpawnArmor;
   serpUILiveSpawnType[356] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[356] = 55.0;
   serpUILiveSpawnUnit[356] = "%";
   serpUILiveSpawnPrefix[357] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_357");
   serpUILiveSpawnProto[357] = kbProtoUnitGetID("YingLong");
   serpUILiveSpawnGetter[357] = cSerpUISpawnArmor;
   serpUILiveSpawnType[357] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[357] = 80.0;
   serpUILiveSpawnUnit[357] = "%";
   serpUILiveSpawnTail[86] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_86");
   serpUILivePowerNames[107] = "GreatFloodSPC";
   serpUILiveHasPhases[107] = 1;
   serpUILiveBaseDuration[107] = 14.5;
   serpUILiveTextProto[107] = kbProtoUnitGetID("SerpUICarrier_Power_GreatFloodSPC");
   serpUILivePowerCardStart[107] = 56;
   serpUILivePowerNames[108] = "RepairPillarSPC";
   serpUILiveBaseRadius[108] = 5.0;
   serpUILiveBaseDuration[108] = 20.0;
   serpUILiveTextProto[108] = kbProtoUnitGetID("SerpUICarrier_Power_RepairPillarSPC");
   serpUILivePowerCardStart[108] = 56;
   serpUILivePowerNames[109] = "Pandatopia";
   serpUILiveBaseCost[109] = 40.0;
   serpUILiveTextProto[109] = kbProtoUnitGetID("SerpUICarrier_Power_Pandatopia");
   serpUILivePowerCardStart[109] = 56;
   serpUILivePowerNames[110] = "SolarShield";
   serpUILiveBaseDuration[110] = 10.0;
   serpUILiveBaseCost[110] = 10.0;
   serpUILiveTextProto[110] = kbProtoUnitGetID("SerpUICarrier_Power_SolarShield");
   serpUILivePowerCardStart[110] = 56;
   serpUILiveSpawnLineStart[56] = 87;
   serpUILiveSpawnSummary[56] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_56");
   serpUILiveSpawnPortrait[56] = "/resources/in_game/stat_shield.png";
   serpUILiveSpawnLineText[87] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_87");
   serpUILiveSpawnStart[87] = 358;
   serpUILiveSpawnLineTileCount[87] = 2;
   serpUILiveSpawnLineText[88] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_88");
   serpUILiveSpawnStart[88] = 358;
   serpUILiveSpawnLineTileCount[88] = 2;
   serpUILiveSpawnLineText[89] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_89");
   serpUILiveSpawnStart[89] = 358;
   serpUILiveSpawnLineTileCount[89] = 2;
   serpUILiveSpawnLineText[90] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_90");
   serpUILiveSpawnStart[90] = 358;
   serpUILiveSpawnLineTileCount[90] = 2;
   serpUILiveSpawnLineText[91] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_91");
   serpUILiveSpawnStart[91] = 358;
   serpUILiveSpawnLineTileCount[91] = 2;
   serpUILiveSpawnLineText[92] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_92");
   serpUILiveSpawnStart[92] = 358;
   serpUILiveSpawnLineTileCount[92] = 2;
   serpUILivePowerNames[111] = "Kusanagi";
   serpUILiveBaseDuration[111] = 10.0;
   serpUILiveBaseCost[111] = 25.0;
   serpUILiveTextProto[111] = kbProtoUnitGetID("SerpUICarrier_Power_Kusanagi");
   serpUILivePowerCardStart[111] = 57;
   serpUILiveSpawnLineStart[57] = 93;
   serpUILiveSpawnSummary[57] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_57");
   serpUILiveSpawnPortrait[57] = "/resources/japanese/static_color/god_powers/kusanagi_icon.png";
   serpUILiveSpawnLineText[93] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_93");
   serpUILiveSpawnStart[93] = 358;
   serpUILiveSpawnLineTileCount[93] = 1;
   serpUILiveSpawnPrefix[358] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_358");
   serpUILiveSpawnProto[358] = kbProtoUnitGetID("KusanagiSword");
   serpUILiveSpawnType[358] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[358] = 10.0;
   serpUILiveSpawnUnit[358] = " s";
   serpUILiveSpawnTail[93] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_93");
}
void serpUILiveLoadCatalog112()
{
   serpUILivePowerNames[112] = "NewMoon";
   serpUILiveBaseDuration[112] = 10.0;
   serpUILiveBaseCost[112] = 125.0;
   serpUILiveTextProto[112] = kbProtoUnitGetID("SerpUICarrier_Power_NewMoon");
   serpUILivePowerCardStart[112] = 58;
   serpUILivePowerNames[113] = "ShrineOfTheHunt";
   serpUILiveBaseRadius[113] = 6.0;
   serpUILiveBaseCost[113] = 100.0;
   serpUILiveTextProto[113] = kbProtoUnitGetID("SerpUICarrier_Power_ShrineOfTheHunt");
   serpUILivePowerCardStart[113] = 58;
   serpUILivePowerNames[114] = "Goshinboku";
   serpUILiveBaseCost[114] = 100.0;
   serpUILiveTextProto[114] = kbProtoUnitGetID("SerpUICarrier_Power_Goshinboku");
   serpUILivePowerCardStart[114] = 58;
   serpUILiveSpawnLineStart[58] = 94;
   serpUILiveSpawnDescription[58] = kbProtoUnitGetID("Goshinboku");
   serpUILiveSpawnSummary[58] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_58");
   serpUILiveSpawnPortrait[58] = "/resources/japanese/static_color/buildings/goshinboku_icon.png";
   serpUILiveSpawnLineText[94] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_94");
   serpUILiveSpawnStart[94] = 359;
   serpUILiveSpawnLineTileCount[94] = 1;
   serpUILiveSpawnPrefix[359] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_359");
   serpUILiveSpawnProto[359] = kbProtoUnitGetID("Goshinboku");
   serpUILiveSpawnType[359] = cProtoStatLOS;
   serpUILiveSpawnBase[359] = 9.0;
   serpUILiveSpawnUnit[359] = " m";
   serpUILiveSpawnTail[94] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_94");
   serpUILivePowerNames[115] = "Swampland";
   serpUILiveBaseRadius[115] = 18.0;
   serpUILiveBaseDuration[115] = 25.0;
   serpUILiveBaseCost[115] = 100.0;
   serpUILiveTextProto[115] = kbProtoUnitGetID("SerpUICarrier_Power_Swampland");
   serpUILivePowerCardStart[115] = 59;
   serpUILiveSpawnLineStart[59] = 95;
   serpUILiveSpawnSummary[59] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_59");
   serpUILiveSpawnPortrait[59] = "/resources/japanese/static_color/god_powers/swampland_icon.png";
   serpUILiveSpawnLineText[95] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_95");
   serpUILiveSpawnStart[95] = 360;
   serpUILiveSpawnLineTileCount[95] = 3;
   serpUILiveSpawnPrefix[360] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_360");
   serpUILiveSpawnProto[360] = kbProtoUnitGetID("KappaSwampland");
   serpUILiveSpawnType[360] = cProtoStatLOS;
   serpUILiveSpawnBase[360] = 10.0;
   serpUILiveSpawnUnit[360] = " m";
   serpUILiveSpawnTail[95] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_95");
   serpUILivePowerNames[116] = "Shogun";
   serpUILiveBaseRadius[116] = 2.0;
   serpUILiveBaseCost[116] = 100.0;
   serpUILiveTextProto[116] = kbProtoUnitGetID("SerpUICarrier_Power_Shogun");
   serpUILivePowerCardStart[116] = 60;
   serpUILivePowerNames[117] = "SmitingGust";
   serpUILiveBaseCost[117] = 75.0;
   serpUILiveTextProto[117] = kbProtoUnitGetID("SerpUICarrier_Power_SmitingGust");
   serpUILivePowerCardStart[117] = 60;
   serpUILivePowerNames[118] = "ThunderBurst";
   serpUILiveBaseRadius[118] = 20.0;
   serpUILiveBaseDuration[118] = 15.0;
   serpUILiveBaseCost[118] = 200.0;
   serpUILiveTextProto[118] = kbProtoUnitGetID("SerpUICarrier_Power_ThunderBurst");
   serpUILivePowerCardStart[118] = 60;
   serpUILivePowerNames[119] = "SacredGate";
   serpUILiveBaseCost[119] = 300.0;
   serpUILiveTextProto[119] = kbProtoUnitGetID("SerpUICarrier_Power_SacredGate");
   serpUILivePowerCardStart[119] = 60;
   serpUILiveSpawnLineStart[60] = 96;
   serpUILiveSpawnDescription[60] = kbProtoUnitGetID("SacredGate");
   serpUILiveSpawnSummary[60] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_60");
   serpUILiveSpawnPortrait[60] = "/resources/japanese/static_color/god_powers/sacred_gate_icon.png";
   serpUILiveSpawnLineText[96] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_96");
   serpUILiveSpawnStart[96] = 361;
   serpUILiveSpawnLineTileCount[96] = 5;
   serpUILiveSpawnPrefix[361] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_361");
   serpUILiveSpawnProto[361] = kbProtoUnitGetID("SacredGate");
   serpUILiveSpawnType[361] = cProtoStatMaxHP;
   serpUILiveSpawnBase[361] = 1200.0;
   serpUILiveSpawnPrefix[362] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_362");
   serpUILiveSpawnProto[362] = kbProtoUnitGetID("SacredGate");
   serpUILiveSpawnType[362] = cProtoStatLOS;
   serpUILiveSpawnBase[362] = 9.0;
   serpUILiveSpawnUnit[362] = " m";
   serpUILiveSpawnPrefix[363] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_363");
   serpUILiveSpawnProto[363] = kbProtoUnitGetID("SacredGate");
   serpUILiveSpawnGetter[363] = cSerpUISpawnArmor;
   serpUILiveSpawnType[363] = cProtoStatArmorHack;
   serpUILiveSpawnBase[363] = 30.0;
   serpUILiveSpawnUnit[363] = "%";
   serpUILiveSpawnPrefix[364] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_364");
   serpUILiveSpawnProto[364] = kbProtoUnitGetID("SacredGate");
   serpUILiveSpawnGetter[364] = cSerpUISpawnArmor;
   serpUILiveSpawnType[364] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[364] = 90.0;
   serpUILiveSpawnUnit[364] = "%";
   serpUILiveSpawnPrefix[365] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_365");
   serpUILiveSpawnProto[365] = kbProtoUnitGetID("SacredGate");
   serpUILiveSpawnGetter[365] = cSerpUISpawnArmor;
   serpUILiveSpawnType[365] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[365] = 5.0;
   serpUILiveSpawnUnit[365] = "%";
   serpUILiveSpawnTail[96] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_96");
}
void serpUILiveLoadCatalog120()
{
   serpUILivePowerNames[120] = "DragonTyphoon";
   serpUILiveBaseRadius[120] = 25.0;
   serpUILiveHasPhases[120] = 1;
   serpUILiveBaseDuration[120] = 12.0;
   serpUILiveBaseCost[120] = 350.0;
   serpUILiveTextProto[120] = kbProtoUnitGetID("SerpUICarrier_Power_DragonTyphoon");
   serpUILivePowerCardStart[120] = 61;
   serpUILiveSpawnLineStart[61] = 97;
   serpUILiveSpawnSummary[61] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_61");
   serpUILiveSpawnPortrait[61] = "/resources/japanese/static_color/god_powers/dragon_typhoon_icon.png";
   serpUILiveSpawnLineText[97] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_97");
   serpUILiveSpawnStart[97] = 366;
   serpUILiveSpawnLineTileCount[97] = 1;
   serpUILiveSpawnLineStart[62] = 98;
   serpUILiveSpawnSummary[62] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_62");
   serpUILiveSpawnPortrait[62] = "/resources/japanese/static_color/god_powers/dragon_typhoon_icon.png";
   serpUILiveSpawnLineText[98] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_98");
   serpUILiveSpawnStart[98] = 366;
   serpUILiveSpawnLineTileCount[98] = 3;
   serpUILiveSpawnPrefix[366] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_366");
   serpUILiveSpawnProto[366] = kbProtoUnitGetID("Typhoon");
   serpUILiveSpawnType[366] = cProtoStatLOS;
   serpUILiveSpawnBase[366] = 25.0;
   serpUILiveSpawnUnit[366] = " m";
   serpUILiveSpawnPrefix[367] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_367");
   serpUILiveSpawnProto[367] = kbProtoUnitGetID("Typhoon");
   serpUILiveSpawnType[367] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[367] = 5.0;
   serpUILiveSpawnTail[98] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_98");
   serpUILivePowerNames[121] = "DivineSlash";
   serpUILiveBaseDuration[121] = 10.0;
   serpUILiveBaseCost[121] = 350.0;
   serpUILiveDamageProto[121] = kbProtoUnitGetID("DivineSlashDamage");
   serpUILiveBaseDamage[484] = 200.0;
   serpUILiveBaseDamage[487] = 200.0;
   serpUILiveTextProto[121] = kbProtoUnitGetID("SerpUICarrier_Power_DivineSlash");
   serpUILivePowerCardStart[121] = 63;
   serpUILivePowerNames[122] = "AmeNoUkihashi";
   serpUILiveTextProto[122] = kbProtoUnitGetID("SerpUICarrier_Power_AmeNoUkihashi");
   serpUILivePowerCardStart[122] = 63;
   serpUILivePowerNames[123] = "HachimansBlessing";
   serpUILiveBaseRadius[123] = 2.0;
   serpUILiveBaseCost[123] = 100.0;
   serpUILiveTextProto[123] = kbProtoUnitGetID("SerpUICarrier_Power_HachimansBlessing");
   serpUILivePowerCardStart[123] = 63;
   serpUILivePowerNames[124] = "BloodPact";
   serpUILiveBaseDuration[124] = 30.0;
   serpUILiveBaseCost[124] = 40.0;
   serpUILiveTextProto[124] = kbProtoUnitGetID("SerpUICarrier_Power_BloodPact");
   serpUILivePowerCardStart[124] = 63;
   serpUILiveSpawnLineStart[63] = 99;
   serpUILiveSpawnSummary[63] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_63");
   serpUILiveSpawnPortrait[63] = "/resources/in_game/stat_speed.png";
   serpUILiveSpawnLineText[99] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_99");
   serpUILiveSpawnStart[99] = 368;
   serpUILiveSpawnLineTileCount[99] = 4;
   serpUILiveSpawnLineText[100] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_100");
   serpUILiveSpawnStart[100] = 368;
   serpUILiveSpawnLineTileCount[100] = 4;
   serpUILiveSpawnLineText[101] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_101");
   serpUILiveSpawnStart[101] = 368;
   serpUILiveSpawnLineTileCount[101] = 4;
   serpUILiveSpawnLineText[102] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_102");
   serpUILiveSpawnStart[102] = 368;
   serpUILiveSpawnLineTileCount[102] = 4;
   serpUILiveSpawnLineText[103] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_103");
   serpUILiveSpawnStart[103] = 368;
   serpUILiveSpawnLineTileCount[103] = 4;
   serpUILiveSpawnLineText[104] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_104");
   serpUILiveSpawnStart[104] = 368;
   serpUILiveSpawnLineTileCount[104] = 4;
   serpUILivePowerNames[125] = "Tailwind";
   serpUILiveBaseRadius[125] = 20.0;
   serpUILiveBaseDuration[125] = 15.0;
   serpUILiveBaseCost[125] = 50.0;
   serpUILiveTextProto[125] = kbProtoUnitGetID("SerpUICarrier_Power_Tailwind");
   serpUILivePowerCardStart[125] = 64;
   serpUILivePowerNames[126] = "ObsidianMirror";
   serpUILiveBaseCost[126] = 1.0;
   serpUILiveTextProto[126] = kbProtoUnitGetID("SerpUICarrier_Power_ObsidianMirror");
   serpUILivePowerCardStart[126] = 64;
   serpUILivePowerNames[127] = "Lullaby";
   serpUILiveBaseRadius[127] = 10.0;
   serpUILiveBaseDuration[127] = 10.0;
   serpUILiveBaseCost[127] = 125.0;
   serpUILiveTextProto[127] = kbProtoUnitGetID("SerpUICarrier_Power_Lullaby");
   serpUILivePowerCardStart[127] = 64;
}
void serpUILiveLoadCatalog128()
{
   serpUILivePowerNames[128] = "Infestation";
   serpUILiveBaseCost[128] = 100.0;
   serpUILiveTextProto[128] = kbProtoUnitGetID("SerpUICarrier_Power_Infestation");
   serpUILivePowerCardStart[128] = 64;
   serpUILiveSpawnLineStart[64] = 105;
   serpUILiveSpawnDescription[64] = kbProtoUnitGetID("InfestedDen");
   serpUILiveSpawnSummary[64] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_64");
   serpUILiveSpawnPortrait[64] = "/resources/aztec/static_color/god_powers/infested_den_icon.png";
   serpUILiveSpawnLineText[105] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_105");
   serpUILiveSpawnStart[105] = 368;
   serpUILiveSpawnLineTileCount[105] = 6;
   serpUILiveSpawnPrefix[368] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_368");
   serpUILiveSpawnProto[368] = kbProtoUnitGetID("InfestedDen");
   serpUILiveSpawnType[368] = cProtoStatMaxHP;
   serpUILiveSpawnBase[368] = 500.0;
   serpUILiveSpawnPrefix[369] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_369");
   serpUILiveSpawnProto[369] = kbProtoUnitGetID("InfestedDen");
   serpUILiveSpawnType[369] = cProtoStatLOS;
   serpUILiveSpawnBase[369] = 16.0;
   serpUILiveSpawnUnit[369] = " m";
   serpUILiveSpawnPrefix[370] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_370");
   serpUILiveSpawnProto[370] = kbProtoUnitGetID("InfestedDen");
   serpUILiveSpawnType[370] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[370] = 240.0;
   serpUILiveSpawnUnit[370] = " s";
   serpUILiveSpawnPrefix[371] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_371");
   serpUILiveSpawnProto[371] = kbProtoUnitGetID("InfestedDen");
   serpUILiveSpawnGetter[371] = cSerpUISpawnArmor;
   serpUILiveSpawnType[371] = cProtoStatArmorHack;
   serpUILiveSpawnBase[371] = 40.0;
   serpUILiveSpawnUnit[371] = "%";
   serpUILiveSpawnPrefix[372] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_372");
   serpUILiveSpawnProto[372] = kbProtoUnitGetID("InfestedDen");
   serpUILiveSpawnGetter[372] = cSerpUISpawnArmor;
   serpUILiveSpawnType[372] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[372] = 75.0;
   serpUILiveSpawnUnit[372] = "%";
   serpUILiveSpawnPrefix[373] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_373");
   serpUILiveSpawnProto[373] = kbProtoUnitGetID("InfestedDen");
   serpUILiveSpawnGetter[373] = cSerpUISpawnArmor;
   serpUILiveSpawnType[373] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[373] = 5.0;
   serpUILiveSpawnUnit[373] = "%";
   serpUILiveSpawnTail[105] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_105");
   serpUILiveSpawnLineStart[65] = 106;
   serpUILiveSpawnDescription[65] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnSummary[65] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_65");
   serpUILiveSpawnPortrait[65] = "/resources/aztec/player_color/units/large_scorpion_icon.png";
   serpUILiveSpawnLineText[106] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_106");
   serpUILiveSpawnStart[106] = 374;
   serpUILiveSpawnLineTileCount[106] = 6;
   serpUILiveSpawnPrefix[374] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_374");
   serpUILiveSpawnProto[374] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnType[374] = cProtoStatMaxHP;
   serpUILiveSpawnBase[374] = 150.0;
   serpUILiveSpawnPrefix[375] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_375");
   serpUILiveSpawnProto[375] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnType[375] = cProtoStatLOS;
   serpUILiveSpawnBase[375] = 20.0;
   serpUILiveSpawnUnit[375] = " m";
   serpUILiveSpawnPrefix[376] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_376");
   serpUILiveSpawnProto[376] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnType[376] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[376] = 4.3;
   serpUILiveSpawnPrefix[377] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_377");
   serpUILiveSpawnProto[377] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnGetter[377] = cSerpUISpawnArmor;
   serpUILiveSpawnType[377] = cProtoStatArmorHack;
   serpUILiveSpawnBase[377] = 10.0;
   serpUILiveSpawnUnit[377] = "%";
   serpUILiveSpawnPrefix[378] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_378");
   serpUILiveSpawnProto[378] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnGetter[378] = cSerpUISpawnArmor;
   serpUILiveSpawnType[378] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[378] = 35.0;
   serpUILiveSpawnUnit[378] = "%";
   serpUILiveSpawnPrefix[379] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_379");
   serpUILiveSpawnProto[379] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnGetter[379] = cSerpUISpawnArmor;
   serpUILiveSpawnType[379] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[379] = 80.0;
   serpUILiveSpawnUnit[379] = "%";
   serpUILiveSpawnTail[106] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_106");
   serpUILiveSpawnLineText[107] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_107");
   serpUILiveSpawnStart[107] = 380;
   serpUILiveSpawnLineTileCount[107] = 7;
   serpUILiveSpawnPrefix[380] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_380");
   serpUILiveSpawnProto[380] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnGetter[380] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[380] = "HandAttack";
   serpUILiveSpawnType[380] = cXSDamageTypeHack;
   serpUILiveSpawnBase[380] = 8.0;
   serpUILiveSpawnPrefix[381] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_381");
   serpUILiveSpawnProto[381] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnGetter[381] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[381] = "HandAttack";
   serpUILiveSpawnType[381] = cActionStatROF;
   serpUILiveSpawnBase[381] = 1.1;
   serpUILiveSpawnUnit[381] = " s";
   serpUILiveSpawnPrefix[382] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_382");
   serpUILiveSpawnProto[382] = kbProtoUnitGetID("LargeScorpion");
   serpUILiveSpawnGetter[382] = cSerpUISpawnRange;
   serpUILiveSpawnAction[382] = "HandAttack";
   serpUILiveSpawnType[382] = -1;
   serpUILiveSpawnBase[382] = 0.5;
   serpUILiveSpawnUnit[382] = " m";
   serpUILiveSpawnTail[107] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_107");
   serpUILivePowerNames[129] = "AgaveBloom";
   serpUILiveBaseCost[129] = 150.0;
   serpUILiveTextProto[129] = kbProtoUnitGetID("SerpUICarrier_Power_AgaveBloom");
   serpUILivePowerCardStart[129] = 66;
   serpUILiveSpawnLineStart[66] = 108;
   serpUILiveSpawnDescription[66] = kbProtoUnitGetID("AgaveBloom");
   serpUILiveSpawnSummary[66] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_66");
   serpUILiveSpawnPortrait[66] = "/resources/aztec/static_color/god_powers/agave_bloom_icon.png";
   serpUILiveSpawnLineText[108] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_108");
   serpUILiveSpawnStart[108] = 383;
   serpUILiveSpawnLineTileCount[108] = 7;
   serpUILiveSpawnPrefix[383] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_383");
   serpUILiveSpawnProto[383] = kbProtoUnitGetID("AgaveBloom");
   serpUILiveSpawnType[383] = cProtoStatMaxHP;
   serpUILiveSpawnBase[383] = 800.0;
   serpUILiveSpawnPrefix[384] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_384");
   serpUILiveSpawnProto[384] = kbProtoUnitGetID("AgaveBloom");
   serpUILiveSpawnType[384] = cProtoStatLOS;
   serpUILiveSpawnBase[384] = 9.0;
   serpUILiveSpawnUnit[384] = " m";
   serpUILiveSpawnPrefix[385] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_385");
   serpUILiveSpawnProto[385] = kbProtoUnitGetID("AgaveBloom");
   serpUILiveSpawnGetter[385] = cSerpUISpawnArmor;
   serpUILiveSpawnType[385] = cProtoStatArmorHack;
   serpUILiveSpawnBase[385] = 40.0;
   serpUILiveSpawnUnit[385] = "%";
   serpUILiveSpawnPrefix[386] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_386");
   serpUILiveSpawnProto[386] = kbProtoUnitGetID("AgaveBloom");
   serpUILiveSpawnGetter[386] = cSerpUISpawnArmor;
   serpUILiveSpawnType[386] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[386] = 90.0;
   serpUILiveSpawnUnit[386] = "%";
   serpUILiveSpawnPrefix[387] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_387");
   serpUILiveSpawnProto[387] = kbProtoUnitGetID("AgaveBloom");
   serpUILiveSpawnGetter[387] = cSerpUISpawnArmor;
   serpUILiveSpawnType[387] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[387] = 5.0;
   serpUILiveSpawnUnit[387] = "%";
   serpUILiveSpawnTail[108] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_108");
   serpUILivePowerNames[130] = "EarthMonster";
   serpUILiveBaseRadius[130] = 25.0;
   serpUILiveHasPhases[130] = 1;
   serpUILiveBaseDuration[130] = 22.5;
   serpUILiveBaseCost[130] = 150.0;
   serpUILiveTextProto[130] = kbProtoUnitGetID("SerpUICarrier_Power_EarthMonster");
   serpUILivePowerCardStart[130] = 67;
   serpUILiveSpawnLineStart[67] = 109;
   serpUILiveSpawnSummary[67] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_67");
   serpUILiveSpawnPortrait[67] = "/resources/aztec/static_color/god_powers/earth_monster_icon.png";
   serpUILiveSpawnLineText[109] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_109");
   serpUILiveSpawnStart[109] = 388;
   serpUILiveSpawnLineTileCount[109] = 2;
   serpUILiveSpawnPrefix[388] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_388");
   serpUILiveSpawnProto[388] = kbProtoUnitGetID("EarthMonster");
   serpUILiveSpawnType[388] = cProtoStatLOS;
   serpUILiveSpawnBase[388] = 20.0;
   serpUILiveSpawnUnit[388] = " m";
   serpUILiveSpawnPrefix[389] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_389");
   serpUILiveSpawnProto[389] = kbProtoUnitGetID("EarthMonster");
   serpUILiveSpawnType[389] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[389] = 35.0;
   serpUILiveSpawnUnit[389] = " s";
   serpUILiveSpawnTail[109] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_109");
   serpUILivePowerNames[131] = "Starfall";
   serpUILiveBaseRadius[131] = 17.0;
   serpUILiveHasPhases[131] = 1;
   serpUILiveBaseDuration[131] = 16.0;
   serpUILiveBaseCost[131] = 200.0;
   serpUILiveDamageProto[131] = kbProtoUnitGetID("StarfallStrikeSmall");
   serpUILiveBaseDamage[527] = 6.0;
   serpUILiveTextProto[131] = kbProtoUnitGetID("SerpUICarrier_Power_Starfall");
   serpUILivePowerCardStart[131] = 68;
   serpUILivePowerNames[132] = "Purge";
   serpUILiveBaseRadius[132] = 20.0;
   serpUILiveBaseDuration[132] = 6.0;
   serpUILiveBaseCost[132] = 150.0;
   serpUILiveTextProto[132] = kbProtoUnitGetID("SerpUICarrier_Power_Purge");
   serpUILivePowerCardStart[132] = 68;
   serpUILivePowerNames[133] = "CorruptedGround";
   serpUILiveBaseRadius[133] = 30.0;
   serpUILiveBaseDuration[133] = 20.0;
   serpUILiveBaseCost[133] = 350.0;
   serpUILiveTextProto[133] = kbProtoUnitGetID("SerpUICarrier_Power_CorruptedGround");
   serpUILivePowerCardStart[133] = 68;
   serpUILiveSpawnLineStart[68] = 110;
   serpUILiveSpawnDescription[68] = kbProtoUnitGetID("TlacanexquimilliCG");
   serpUILiveSpawnSummary[68] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_68");
   serpUILiveSpawnPortrait[68] = "/resources/aztec/player_color/units/tlacanexquimilli_icon.png";
   serpUILiveSpawnLineText[110] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_110");
   serpUILiveSpawnStart[110] = 390;
   serpUILiveSpawnLineTileCount[110] = 6;
   serpUILiveSpawnPrefix[390] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_390");
   serpUILiveSpawnProto[390] = kbProtoUnitGetID("TlacanexquimilliCG");
   serpUILiveSpawnType[390] = cProtoStatMaxHP;
   serpUILiveSpawnBase[390] = 175.0;
   serpUILiveSpawnPrefix[391] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_391");
   serpUILiveSpawnProto[391] = kbProtoUnitGetID("TlacanexquimilliCG");
   serpUILiveSpawnType[391] = cProtoStatLOS;
   serpUILiveSpawnBase[391] = 16.0;
   serpUILiveSpawnUnit[391] = " m";
   serpUILiveSpawnPrefix[392] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_392");
   serpUILiveSpawnProto[392] = kbProtoUnitGetID("TlacanexquimilliCG");
   serpUILiveSpawnType[392] = cProtoStatMaxVelocity;
   serpUILiveSpawnBase[392] = 5.3;
   serpUILiveSpawnPrefix[393] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_393");
   serpUILiveSpawnProto[393] = kbProtoUnitGetID("TlacanexquimilliCG");
   serpUILiveSpawnGetter[393] = cSerpUISpawnArmor;
   serpUILiveSpawnType[393] = cProtoStatArmorHack;
   serpUILiveSpawnBase[393] = 30.0;
   serpUILiveSpawnUnit[393] = "%";
   serpUILiveSpawnPrefix[394] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_394");
   serpUILiveSpawnProto[394] = kbProtoUnitGetID("TlacanexquimilliCG");
   serpUILiveSpawnGetter[394] = cSerpUISpawnArmor;
   serpUILiveSpawnType[394] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[394] = 40.0;
   serpUILiveSpawnUnit[394] = "%";
   serpUILiveSpawnPrefix[395] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_395");
   serpUILiveSpawnProto[395] = kbProtoUnitGetID("TlacanexquimilliCG");
   serpUILiveSpawnGetter[395] = cSerpUISpawnArmor;
   serpUILiveSpawnType[395] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[395] = 80.0;
   serpUILiveSpawnUnit[395] = "%";
   serpUILiveSpawnTail[110] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_110");
   serpUILiveSpawnLineText[111] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_111");
   serpUILiveSpawnStart[111] = 396;
   serpUILiveSpawnLineTileCount[111] = 6;
   serpUILiveSpawnPrefix[396] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_396");
   serpUILiveSpawnProto[396] = kbProtoUnitGetID("TlacanexquimilliCG");
   serpUILiveSpawnGetter[396] = cSerpUISpawnDamage;
   serpUILiveSpawnAction[396] = "HandAttack";
   serpUILiveSpawnType[396] = cXSDamageTypeHack;
   serpUILiveSpawnBase[396] = 9.0;
   serpUILiveSpawnPrefix[397] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_397");
   serpUILiveSpawnProto[397] = kbProtoUnitGetID("TlacanexquimilliCG");
   serpUILiveSpawnGetter[397] = cSerpUISpawnActionFloat;
   serpUILiveSpawnAction[397] = "HandAttack";
   serpUILiveSpawnType[397] = cActionStatROF;
   serpUILiveSpawnBase[397] = 1.0;
   serpUILiveSpawnUnit[397] = " s";
   serpUILiveSpawnPrefix[398] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_398");
   serpUILiveSpawnProto[398] = kbProtoUnitGetID("TlacanexquimilliCG");
   serpUILiveSpawnGetter[398] = cSerpUISpawnRange;
   serpUILiveSpawnAction[398] = "HandAttack";
   serpUILiveSpawnType[398] = -1;
   serpUILiveSpawnBase[398] = 0.75;
   serpUILiveSpawnUnit[398] = " m";
   serpUILiveSpawnTail[111] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_111");
   serpUILivePowerNames[134] = "MonolithOfTlaloc";
   serpUILiveBaseRadius[134] = 4.0;
   serpUILiveBaseCost[134] = 350.0;
   serpUILiveTextProto[134] = kbProtoUnitGetID("SerpUICarrier_Power_MonolithOfTlaloc");
   serpUILivePowerCardStart[134] = 69;
   serpUILiveSpawnLineStart[69] = 112;
   serpUILiveSpawnDescription[69] = kbProtoUnitGetID("MonolithOfTlaloc");
   serpUILiveSpawnSummary[69] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_69");
   serpUILiveSpawnPortrait[69] = "/resources/aztec/static_color/god_powers/pillar_of_tlalocan_icon.png";
   serpUILiveSpawnLineText[112] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_112");
   serpUILiveSpawnStart[112] = 399;
   serpUILiveSpawnLineTileCount[112] = 5;
   serpUILiveSpawnPrefix[399] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_399");
   serpUILiveSpawnProto[399] = kbProtoUnitGetID("MonolithOfTlaloc");
   serpUILiveSpawnType[399] = cProtoStatMaxHP;
   serpUILiveSpawnBase[399] = 2400.0;
   serpUILiveSpawnPrefix[400] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_400");
   serpUILiveSpawnProto[400] = kbProtoUnitGetID("MonolithOfTlaloc");
   serpUILiveSpawnType[400] = cProtoStatLOS;
   serpUILiveSpawnBase[400] = 25.0;
   serpUILiveSpawnUnit[400] = " m";
   serpUILiveSpawnPrefix[401] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_401");
   serpUILiveSpawnProto[401] = kbProtoUnitGetID("MonolithOfTlaloc");
   serpUILiveSpawnGetter[401] = cSerpUISpawnArmor;
   serpUILiveSpawnType[401] = cProtoStatArmorHack;
   serpUILiveSpawnBase[401] = 40.0;
   serpUILiveSpawnUnit[401] = "%";
   serpUILiveSpawnPrefix[402] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_402");
   serpUILiveSpawnProto[402] = kbProtoUnitGetID("MonolithOfTlaloc");
   serpUILiveSpawnGetter[402] = cSerpUISpawnArmor;
   serpUILiveSpawnType[402] = cProtoStatArmorPierce;
   serpUILiveSpawnBase[402] = 90.0;
   serpUILiveSpawnUnit[402] = "%";
   serpUILiveSpawnPrefix[403] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_403");
   serpUILiveSpawnProto[403] = kbProtoUnitGetID("MonolithOfTlaloc");
   serpUILiveSpawnGetter[403] = cSerpUISpawnArmor;
   serpUILiveSpawnType[403] = cProtoStatArmorCrush;
   serpUILiveSpawnBase[403] = 20.0;
   serpUILiveSpawnUnit[403] = "%";
   serpUILiveSpawnTail[112] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_112");
   serpUILivePowerNames[135] = "Volcano";
   serpUILiveBaseRadius[135] = 6.0;
   serpUILiveBaseDuration[135] = 20.0;
   serpUILiveBaseCost[135] = 350.0;
   serpUILiveTextProto[135] = kbProtoUnitGetID("SerpUICarrier_Power_Volcano");
   serpUILivePowerCardStart[135] = 70;
   serpUILiveSpawnLineStart[70] = 113;
   serpUILiveSpawnDescription[70] = kbProtoUnitGetID("Volcano");
   serpUILiveSpawnSummary[70] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_70");
   serpUILiveSpawnPortrait[70] = "/resources/aztec/static_color/god_powers/volcano_icon.png";
   serpUILiveSpawnLineText[113] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_113");
   serpUILiveSpawnStart[113] = 404;
   serpUILiveSpawnLineTileCount[113] = 2;
   serpUILiveSpawnPrefix[404] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_404");
   serpUILiveSpawnProto[404] = kbProtoUnitGetID("Volcano");
   serpUILiveSpawnType[404] = cProtoStatLOS;
   serpUILiveSpawnBase[404] = 25.0;
   serpUILiveSpawnUnit[404] = " m";
   serpUILiveSpawnPrefix[405] = kbProtoUnitGetID("SerpUICarrier_SpawnPrefix_405");
   serpUILiveSpawnProto[405] = kbProtoUnitGetID("Volcano");
   serpUILiveSpawnType[405] = cProtoStatInitialLifespan;
   serpUILiveSpawnBase[405] = 20.0;
   serpUILiveSpawnUnit[405] = " s";
   serpUILiveSpawnTail[113] = kbProtoUnitGetID("SerpUICarrier_SpawnTail_113");
}
void serpUILiveLoadCatalog136()
{
   serpUILivePowerNames[136] = "AnimalSacrifice";
   serpUILiveBaseDuration[136] = 15.0;
   serpUILiveTextProto[136] = kbProtoUnitGetID("SerpUICarrier_Power_AnimalSacrifice");
   serpUILivePowerCardStart[136] = 71;
   serpUILivePowerNames[137] = "Valor_Other_Serp";
   serpUILiveBaseRadius[137] = 0.1;
   serpUILiveBaseCost[137] = 1.0;
   serpUILiveTextProto[137] = kbProtoUnitGetID("SerpUICarrier_Power_Valor_Other_Serp");
   serpUILivePowerCardStart[137] = 71;
   serpUILiveSpawnLineStart[71] = 114;
   serpUILiveSpawnSummary[71] = kbProtoUnitGetID("SerpUICarrier_SpawnSummary_71");
   serpUILiveSpawnPortrait[71] = "/resources/in_game/stat_hp.png";
   serpUILiveSpawnLineText[114] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_114");
   serpUILiveSpawnStart[114] = 406;
   serpUILiveSpawnLineTileCount[114] = 4;
   serpUILiveSpawnLineText[115] = kbProtoUnitGetID("SerpUICarrier_SpawnLine_115");
   serpUILiveSpawnStart[115] = 406;
   serpUILiveSpawnLineTileCount[115] = 2;
   serpUILiveSpawnStart[116] = 406;
   serpUILiveSpawnLineStart[72] = 116;
   serpUILivePowerCardStart[138] = 72;
}
const int cSerpUIStatPresentationCount = 90;
void serpUILiveLoadStatIcons()
{
   serpUILiveStatIcons[1] = "<icon=\"(16)(resources/in_game/stat_area.png)\"> ";
   serpUILiveStatIcons[2] = "<icon=\"(16)(resources/in_game/stat_time.png)\"> ";
   serpUILiveStatIcons[3] = "<icon=\"(16)(resources/in_game/stat_time.png)\"> ";
   serpUILiveStatIcons[4] = "<icon=\"(16)(resources/in_game/res_favor.png)\"> ";
   serpUILiveStatIcons[5] = "<icon=\"(16)(resources/in_game/stat_hack_dmg.png)\"> ";
   serpUILiveStatIcons[6] = "<icon=\"(16)(resources/in_game/stat_pierce_dmg.png)\"> ";
   serpUILiveStatIcons[7] = "<icon=\"(16)(resources/in_game/stat_crush_dmg.png)\"> ";
   serpUILiveStatIcons[8] = "<icon=\"(16)(resources/in_game/stat_divine_dmg.png)\"> ";
   serpUILiveStatIcons[9] = "<icon=\"(16)(resources/in_game/res_favor.png)\"> ";
   serpUILiveStatIcons[10] = "<icon=\"(16)(resources/shared/hud/unit_types/unit_type_titan.png)\"> ";
   serpUILiveStatIcons[11] = "<icon=\"(16)(resources/in_game/stat_hp.png)\"> ";
   serpUILiveStatIcons[12] = "<icon=\"(16)(resources/in_game/serpui_stat_sight.png)\"> ";
   serpUILiveStatIcons[13] = "<icon=\"(16)(resources/in_game/stat_hack_armor.png)\"> ";
   serpUILiveStatIcons[14] = "<icon=\"(16)(resources/in_game/stat_pierce_armor.png)\"> ";
   serpUILiveStatIcons[15] = "<icon=\"(16)(resources/in_game/stat_crush_armor.png)\"> ";
   serpUILiveStatIcons[16] = "<icon=\"(16)(resources/in_game/stat_pierce_dmg.png)\"> ";
   serpUILiveStatIcons[17] = "<icon=\"(16)(resources/in_game/stat_rof.png)\"> ";
   serpUILiveStatIcons[18] = "<icon=\"(16)(resources/in_game/stat_range.png)\"> ";
   serpUILiveStatIcons[19] = "<icon=\"(16)(resources/in_game/res_food.png)\"> ";
   serpUILiveStatIcons[20] = "<icon=\"(16)(resources/in_game/stat_speed.png)\"> ";
   serpUILiveStatIcons[21] = "<icon=\"(16)(resources/in_game/score_age_1.png)\"> ";
   serpUILiveStatIcons[22] = "<icon=\"(16)(resources/in_game/score_age_2.png)\"> ";
   serpUILiveStatIcons[23] = "<icon=\"(16)(resources/in_game/score_age_3.png)\"> ";
   serpUILiveStatIcons[24] = "<icon=\"(16)(resources/in_game/score_age_4.png)\"> ";
   serpUILiveStatIcons[25] = "<icon=\"(16)(resources/in_game/score_age_5.png)\"> ";
   serpUILiveStatIcons[26] = "<icon=\"(16)(resources/in_game/stat_hp.png)\"> ";
   serpUILiveStatIcons[27] = "<icon=\"(16)(resources/in_game/stat_hp.png)\"> ";
   serpUILiveStatIcons[28] = "<icon=\"(16)(resources/in_game/stat_hack_armor.png)\"> ";
   serpUILiveStatIcons[29] = "<icon=\"(16)(resources/in_game/stat_pierce_armor.png)\"> ";
   serpUILiveStatIcons[30] = "<icon=\"(16)(resources/in_game/stat_hack_armor.png)\"> ";
   serpUILiveStatIcons[31] = "<icon=\"(16)(resources/in_game/stat_pierce_armor.png)\"> ";
   serpUILiveStatIcons[32] = "<icon=\"(16)(resources/in_game/stat_crush_armor.png)\"> ";
   serpUILiveStatIcons[33] = "<icon=\"(16)(resources/in_game/stat_hack_armor.png)\"> ";
   serpUILiveStatIcons[34] = "<icon=\"(16)(resources/in_game/stat_pierce_armor.png)\"> ";
   serpUILiveStatIcons[35] = "<icon=\"(16)(resources/in_game/res_gold.png)\"> ";
   serpUILiveStatIcons[36] = "<icon=\"(16)(resources/in_game/stat_range.png)\"> ";
   serpUILiveStatIcons[37] = "<icon=\"(16)(resources/in_game/res_food.png)\"> ";
   serpUILiveStatIcons[38] = "<icon=\"(16)(resources/in_game/res_wood.png)\"> ";
   serpUILiveStatIcons[39] = "<icon=\"(16)(resources/in_game/res_gold.png)\"> ";
   serpUILiveStatIcons[40] = "<icon=\"(16)(resources/in_game/stat_time.png)\"> ";
   serpUILiveStatIcons[41] = "<icon=\"(16)(resources/shared/hud/unit_types/unit_type_building.png)\"> ";
   serpUILiveStatIcons[42] = "<icon=\"(16)(resources/in_game/stat_time.png)\"> ";
   serpUILiveStatIcons[43] = "<icon=\"(16)(resources/in_game/stat_hp.png)\"> ";
   serpUILiveStatIcons[44] = "<icon=\"(16)(resources/in_game/stat_speed.png)\"> ";
   serpUILiveStatIcons[45] = "<icon=\"(16)(resources/in_game/stat_area.png)\"> ";
   serpUILiveStatIcons[46] = "<icon=\"(16)(resources/in_game/res_food.png)\"> ";
   serpUILiveStatIcons[47] = "<icon=\"(16)(resources/in_game/res_food.png)\"> ";
   serpUILiveStatIcons[48] = "<icon=\"(16)(resources/in_game/res_gold.png)\"> ";
   serpUILiveStatIcons[49] = "<icon=\"(16)(resources/in_game/res_gold.png)\"> ";
   serpUILiveStatIcons[50] = "<icon=\"(16)(resources/in_game/serpui_stat_sight.png)\"> ";
   serpUILiveStatIcons[51] = "<icon=\"(16)(resources/in_game/serpui_stat_sight.png)\"> ";
   serpUILiveStatIcons[52] = "<icon=\"(16)(resources/in_game/stat_hack_dmg.png)\"> ";
   serpUILiveStatIcons[53] = "<icon=\"(16)(resources/shared/hud/unit_types/unit_type_villager.png)\"> ";
   serpUILiveStatIcons[54] = "<icon=\"(16)(resources/in_game/serpui_stat_multiplier.png)\"> ";
   serpUILiveStatIcons[55] = "<icon=\"(16)(resources/in_game/stat_time.png)\"> ";
   serpUILiveStatIcons[56] = "<icon=\"(16)(resources/shared/hud/unit_types/unit_type_hero.png)\"> ";
   serpUILiveStatIcons[57] = "<icon=\"(16)(resources/in_game/stat_projectile.png)\"> ";
   serpUILiveStatIcons[58] = "<icon=\"(16)(resources/in_game/res_gold.png)\"> ";
   serpUILiveStatIcons[59] = "<icon=\"(16)(resources/in_game/stat_crush_dmg.png)\"> ";
   serpUILiveStatIcons[60] = "<icon=\"(16)(resources/shared/hud/unit_types/unit_type_myth_unit.png)\"> ";
   serpUILiveStatIcons[61] = "<icon=\"(16)(resources/in_game/stat_area.png)\"> ";
   serpUILiveStatIcons[62] = "<icon=\"(16)(resources/in_game/stat_area.png)\"> ";
   serpUILiveStatIcons[63] = "<icon=\"(16)(resources/shared/hud/unit_types/unit_type_ship.png)\"> ";
   serpUILiveStatIcons[64] = "<icon=\"(16)(resources/in_game/stat_range.png)\"> ";
   serpUILiveStatIcons[65] = "<icon=\"(16)(resources/in_game/stat_time.png)\"> ";
   serpUILiveStatIcons[66] = "<icon=\"(16)(resources/in_game/stat_time.png)\"> ";
   serpUILiveStatIcons[67] = "<icon=\"(16)(resources/front_end/Arena_of_the_Gods/blessings/gather_boost_icon.png)\"> ";
   serpUILiveStatIcons[68] = "<icon=\"(16)(resources/in_game/res_wood.png)\"> ";
   serpUILiveStatIcons[69] = "<icon=\"(16)(resources/shared/hud/damage_bonuses/damage_bonus_herdable.png)\"> ";
   serpUILiveStatIcons[70] = "<icon=\"(16)(resources/in_game/stat_shield.png)\"> ";
   serpUILiveStatIcons[71] = "<icon=\"(16)(resources/in_game/stat_hp_regen.png)\"> ";
   serpUILiveStatIcons[72] = "<icon=\"(16)(resources/in_game/score_age_1.png)\"> ";
   serpUILiveStatIcons[73] = "<icon=\"(16)(resources/in_game/stat_shield.png)\"> ";
   serpUILiveStatIcons[74] = "<icon=\"(16)(resources/in_game/score_age_2.png)\"> ";
   serpUILiveStatIcons[75] = "<icon=\"(16)(resources/in_game/score_age_3.png)\"> ";
   serpUILiveStatIcons[76] = "<icon=\"(16)(resources/in_game/score_age_4.png)\"> ";
   serpUILiveStatIcons[77] = "<icon=\"(16)(resources/in_game/score_age_5.png)\"> ";
   serpUILiveStatIcons[78] = "<icon=\"(16)(resources/in_game/cmd_auto_train.png)\"> ";
   serpUILiveStatIcons[79] = "<icon=\"(16)(resources/in_game/stat_time.png)\"> ";
   serpUILiveStatIcons[80] = "<icon=\"(16)(resources/in_game/stat_divine_dmg.png)\"> ";
   serpUILiveStatIcons[81] = "<icon=\"(16)(resources/in_game/stat_area.png)\"> ";
   serpUILiveStatIcons[82] = "<icon=\"(16)(resources/in_game/stat_area.png)\"> ";
   serpUILiveStatIcons[83] = "<icon=\"(16)(resources/in_game/gamepad_quick_select/Icon_HammerNavy.png)\"> ";
   serpUILiveStatIcons[84] = "<icon=\"(16)(resources/in_game/serpui_stat_model_scale.png)\"> ";
   serpUILiveStatIcons[85] = "<icon=\"(16)(resources/in_game/res_favor.png)\"> ";
   serpUILiveStatIcons[86] = "<icon=\"(16)(resources/in_game/res_military.png)\"> ";
   serpUILiveStatIcons[87] = "<icon=\"(16)(resources/in_game/stat_hp.png)\"> ";
   serpUILiveStatIcons[88] = "<icon=\"(16)(resources/in_game/stat_time.png)\"> ";
   serpUILiveStatIcons[89] = "<icon=\"(16)(resources/in_game/stat_attack_range_bonus.png)\"> ";
}
void serpUILiveInit()
{
   const int playerCount = cNumberPlayersPlusNature;
   int cellCount = playerCount * cSerpUILivePowerCount;
   int damageCellCount = cSerpUILivePowerCount * cSerpUILiveDamageCount;
   int powerCardStartCount = cSerpUILivePowerCount + 1;
   int spawnLineStartCount = cSerpUILiveSpawnCardCount + 1;
   int spawnStartCount = cSerpUILiveSpawnLineCount + 1;
   int slotCellCount = playerCount * cSerpUILiveSlotCount;
   serpUILivePowerNames = new string(cSerpUILivePowerCount, "");
   serpUILivePowerIDs = new int(cSerpUILivePowerCount, -1);
   serpUILiveTextProto = new int(cSerpUILivePowerCount, -1);
   serpUILivePowerCardStart = new int(powerCardStartCount, 0);
   serpUILiveSpawnSummary = new int(cSerpUILiveSpawnCardCount, -1);
   serpUILiveSpawnPortrait = new string(cSerpUILiveSpawnCardCount, "");
   serpUILiveSpawnAge = new int(cSerpUILiveSpawnCardCount, -1);
   serpUILiveSpawnLineStart = new int(spawnLineStartCount, 0);
   serpUILiveSpawnLineText = new int(cSerpUILiveSpawnLineCount, -1);
   serpUILiveSpawnLineTileCount = new int(cSerpUILiveSpawnLineCount, 0);
   serpUILiveSpawnDescription = new int(cSerpUILiveSpawnCardCount, -1);
   serpUILiveSpawnPrefix = new int(cSerpUILiveSpawnStatCount, -1);
   serpUILiveSpawnTail = new int(cSerpUILiveSpawnLineCount, -1);
   serpUILiveSpawnGetter = new int(cSerpUILiveSpawnStatCount, 0);
   serpUILiveSpawnAction = new string(cSerpUILiveSpawnStatCount, "");
   int tooltipSlots = cSerpUILiveSlotCount + cSerpUIStatueSlots;
   serpUILiveVisibleCardCount = new int(tooltipSlots, 0);
   int promptCount = cSerpUILiveSpawnSinglePrompts + cSerpUILiveMaxSpawnLines;
   int promptCells = tooltipSlots * cSerpUILiveMaxSpawnCards * promptCount;
   serpUILiveSlotPromptText = new string(cSerpUILiveSlotCount, "");
   serpUILiveCardPromptText = new string(promptCells, "");
   serpUILiveMainTileCount = new int(tooltipSlots, 0);
   serpUILiveCardTileCount = new int(tooltipSlots * cSerpUILiveMaxSpawnCards, 0);
   serpUILiveStatIcons = new string(cSerpUIStatPresentationCount, "");
   serpUILiveLoadStatIcons();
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
   serpUILiveDamageStyles = new int(cSerpUILiveDamageCount, 0);
   serpUILiveDamageStyles[0] = cSerpUIStatDamageHack;
   serpUILiveDamageStyles[1] = cSerpUIStatDamagePierce;
   serpUILiveDamageStyles[2] = cSerpUIStatDamageCrush;
   serpUILiveDamageStyles[3] = cSerpUIStatDamageDivine;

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

   // A card's cache covers its contiguous sequence of stat and line-break tiles.
   for (int card = 0; card < cSerpUILiveSpawnCardCount; card++)
   {
      int firstLine = serpUILiveSpawnLineStart[card];
      int lineEnd = serpUILiveSpawnLineStart[card + 1];
      int tiles = lineEnd - firstLine - 1;
      for (int line = firstLine; line < lineEnd; line++)
      {
         tiles = tiles + serpUILiveSpawnLineTileCount[line];
      }
      if (tiles > serpUILiveDetailTileCacheSize) { serpUILiveDetailTileCacheSize = tiles; }
   }
   serpUILiveMainTileCacheCells = tooltipSlots * cSerpUIMainTileCacheSize;
   int tileCells = serpUILiveMainTileCacheCells + tooltipSlots * cSerpUILiveMaxSpawnCards * serpUILiveDetailTileCacheSize;
   serpUILiveTileText = new string(tileCells, "");
   serpUILiveTileY = new int(tileCells, 0);
   serpUILiveTileStyle = new int(tileCells, 0);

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

string serpUILiveArmorNumber(float value = 0.0)
{
   int hundredths = xsFloatToInt(round(value * 100.0));
   string sign = "";
   if (hundredths < 0)
   {
      sign = "-";
      hundredths = 0 - hundredths;
   }
   int whole = hundredths / 100;
   int fraction = hundredths - whole * 100;
   string number = sign + whole;
   if (fraction == 0)
   {
      return(number);
   }
   int tenths = fraction / 10;
   int remainder = fraction - tenths * 10;
   number = number + serpUITextDecimalSeparator + tenths;
   if (remainder != 0)
   {
      number = number + remainder;
   }
   return(number);
}

string serpUILiveResolveSpawnLine(int player = -1, int line = -1)
{
   int textProto = serpUILiveSpawnLineText[line];
   if (textProto < 0)
   {
      return("");
   }
   int start = serpUILiveSpawnStart[line];
   int stop = serpUILiveSpawnStart[line + 1];
   if (stop <= start)
   {
      return(kbProtoUnitGetLongRollover(player, textProto));
   }

   string details = "";
   for (int stat = start; stat < stop; stat++)
   {
      int prefixID = serpUILiveSpawnPrefix[stat];
      if (prefixID < 0)
      {
         return(kbProtoUnitGetLongRollover(player, textProto));
      }
      string prefix = kbProtoUnitGetLongRollover(player, prefixID);
      if (prefix == "")
      {
         return(kbProtoUnitGetLongRollover(player, textProto));
      }

      int proto = serpUILiveSpawnProto[stat];
      int getter = serpUILiveSpawnGetter[stat];
      float value = -1.0;
      bool received = false;
      if (proto >= 0)
      {
         int statType = serpUILiveSpawnType[stat];
         string action = serpUILiveSpawnAction[stat];
         if (getter == cSerpUISpawnDamage) { value = kbProtoUnitGetActionDamageForType(player, proto, action, statType); }
         else if (getter == cSerpUISpawnActionFloat) { value = kbProtoUnitGetActionStatFloat(player, proto, action, statType); }
         else if (getter == cSerpUISpawnActionInt) { value = kbProtoUnitGetActionStatInt(player, proto, action, statType); }
         else if (getter == cSerpUISpawnRange) { value = kbProtoUnitGetActionMaximumRange(player, proto, action, statType); }
         else { value = kbPlayerGetProtoStatFloat(player, proto, statType); }
         if (getter == cSerpUISpawnArmor)
         {
            if (value != -1.0)
            {
               value = value * 100.0;
               received = true;
            }
         }
         else
         {
            received = value >= 0.0;
         }
      }
      string suffix = "";
      if (received == false)
      {
         value = serpUILiveSpawnBase[stat];
         suffix = serpUITextBaseSuffix;
      }
      string number = "";
      if (getter == cSerpUISpawnArmor) { number = serpUILiveArmorNumber(value); }
      else { number = serpUILiveSpawnNumber(value); }
      details = details + prefix + number + serpUILiveSpawnUnit[stat] + suffix;
   }
   int tailID = serpUILiveSpawnTail[line];
   if (tailID >= 0)
   {
      details = details + kbProtoUnitGetLongRollover(player, tailID);
   }
   return(details);
}

void serpUILivePublishPrompt(string id = "", float x = 0.0, float y = 0.0, float z = 0.0, string text = "")
{
   // Keep the ID in the collection. SerpUI's layouts ignore the inactive position.
   if (text == "")
   {
      trWorldSpacePromptArea(id, vector(x, y, z - 1000.0), "SerpUI.Inactive", vector(0, 0, 0), false);
      return;
   }
   trWorldSpacePromptArea(id, vector(x, y, z), text, vector(0, 0, 0), false);
}

string serpUILivePackStat(int style = 0, string text = "")
{
   return("" + style + cSerpUIStatSeparator + "\n- " + cSerpUIStatSeparator + text + cSerpUIStatSeparator);
}

void serpUILiveWriteTile(string key = "", int tile = 0, float x = 0.0, int y = 0, int style = 0, string text = "", int cacheStart = 0, int cacheSize = 0, bool force = false)
{
   if (tile < cacheSize)
   {
      int cell = cacheStart + tile;
      if (force == false && serpUILiveTileText[cell] == text && serpUILiveTileY[cell] == y && serpUILiveTileStyle[cell] == style)
      {
         return;
      }
      serpUILiveTileText[cell] = text;
      serpUILiveTileY[cell] = y;
      serpUILiveTileStyle[cell] = style;
   }
   serpUILivePublishPrompt(key + ".Tile." + tile, x, y, cSerpUIStatMarkerZ + style, text);
}

// Keep the legacy text prompt for the native fallback and publish individually
// positioned tiles for the custom popup. X identifies the slot, Y separates
// the main notes from the detail lines, and the tile's Z selects its icon.
string serpUILiveUnpackStats(string packed = "", string key = "", float x = 0.0, int y = 0, int firstTile = 0, int cacheStart = 0, int cacheSize = 0, bool force = false, int mainSlot = -1)
{
   string fallback = "";
   int tile = 0;
   int cursor = 0;
   int length = xsStringLength(packed);
   while (cursor < length)
   {
      int styleEnd = xsStringFindFirst(packed, cSerpUIStatSeparator, cursor, true);
      if (styleEnd <= cursor) { break; }
      int separatorStart = styleEnd + 3;
      int separatorEnd = xsStringFindFirst(packed, cSerpUIStatSeparator, separatorStart, true);
      if (separatorEnd < separatorStart) { break; }
      int valueStart = separatorEnd + 3;
      int valueEnd = xsStringFindFirst(packed, cSerpUIStatSeparator, valueStart, true);
      if (valueEnd <= valueStart) { break; }
      int style = xsStringToInt(xsStringSubstring(packed, cursor, styleEnd - 1));
      string separator = "";
      if (separatorEnd > separatorStart)
      {
         separator = xsStringSubstring(packed, separatorStart, separatorEnd - 1);
      }
      if (fallback == "" && separator == "\n- ") { separator = "- "; }
      string value = xsStringSubstring(packed, valueStart, valueEnd - 1);
      fallback = fallback + separator + serpUILiveStatIcons[style] + value;
      if (key != "")
      {
         serpUILiveWriteTile(key, firstTile + tile, x, y, style, value, cacheStart, cacheSize, force);
      }
      tile++;
      cursor = valueEnd + 3;
   }
   if (mainSlot >= 0)
   {
      for (int stale = tile; stale < serpUILiveMainTileCount[mainSlot]; stale++)
      {
         serpUILiveWriteTile(key, stale, x, y, 0, "", cacheStart, cacheSize);
      }
      serpUILiveMainTileCount[mainSlot] = tile;
   }
   return(fallback);
}

int serpUILiveCardPromptCell(int slot = -1, int row = 0, int kind = 1, int line = 0)
{
   int promptCount = cSerpUILiveSpawnSinglePrompts + cSerpUILiveMaxSpawnLines;
   int field = 0;
   if (kind == 2) { field = cSerpUILiveSpawnSinglePrompts + line; }
   else if (kind >= 3) { field = kind - 2; }
   return((slot * cSerpUILiveMaxSpawnCards + row) * promptCount + field);
}

void serpUILiveWriteCardPrompt(string id = "", float x = 0.0, float z = 0.0, int slot = -1, int row = 0, int kind = 1, string text = "", bool force = false, int line = 0)
{
   int cell = serpUILiveCardPromptCell(slot, row, kind, line);
   string oldText = serpUILiveCardPromptText[cell];
   if (oldText == text && (text == "" || force == false))
   {
      return;
   }
   string key = id + ".Card." + row + "." + kind;
   int y = row * 10 + kind;
   if (kind == 2)
   {
      key = key + "." + line;
      y = cSerpUIStatDetailY + y + line * cSerpUIStatDetailLineStride;
      serpUILivePublishPrompt(key, x, y, z, serpUILiveUnpackStats(text));
   }
   else
   {
      serpUILivePublishPrompt(key, x, y, z, text);
   }
   serpUILiveCardPromptText[cell] = text;
}

// Keep a single ordered ID sequence per detail card. Shorter content retires
// the unused tail when a page or age changes, without creating placeholder rows.
void serpUILiveWriteCardTiles(string id = "", float x = 0.0, int slot = -1, int row = 0, int firstLine = 0, int lineCount = 0, bool force = false)
{
   string key = id + ".Card." + row;
   int cell = slot * cSerpUILiveMaxSpawnCards + row;
   int cacheStart = serpUILiveMainTileCacheCells + cell * serpUILiveDetailTileCacheSize;
   int tile = 0;
   int firstY = cSerpUIStatDetailY + cSerpUIStatDetailTileOffset + row * 10 + 2;
   for (int line = 0; line < lineCount; line++)
   {
      int y = firstY + line * cSerpUIStatDetailLineStride;
      if (line > 0)
      {
         serpUILiveWriteTile(key, tile, x, y, 0, "SerpUI.StatBreak", cacheStart, serpUILiveDetailTileCacheSize, force);
         tile++;
      }
      string packed = serpUILiveCardPromptText[serpUILiveCardPromptCell(slot, row, 2, line)];
      serpUILiveUnpackStats(packed, key, x, y, tile, cacheStart, serpUILiveDetailTileCacheSize, force);
      tile = tile + serpUILiveSpawnLineTileCount[firstLine + line];
   }
   for (int stale = tile; stale < serpUILiveCardTileCount[cell]; stale++)
   {
      serpUILiveWriteTile(key, stale, x, firstY, 0, "", cacheStart, serpUILiveDetailTileCacheSize);
   }
   serpUILiveCardTileCount[cell] = tile;
}

void serpUILiveShowSpawnCards(string id = "", float x = 0.0, float z = 0.0, int player = -1, int power = -1, int slot = -1, bool force = false)
{
   int shown = 0;
   if (power >= 0)
   {
      int start = serpUILivePowerCardStart[power];
      int stop = serpUILivePowerCardStart[power + 1];
      int playerAge = kbPlayerGetAge(player);
      int latestAge = -1;
      for (int card = start; card < stop; card++)
      {
         int age = serpUILiveSpawnAge[card];
         if (age <= playerAge && age > latestAge)
         {
            latestAge = age;
         }
      }
      for (int card = start; card < stop; card++)
      {
         int age = serpUILiveSpawnAge[card];
         if (age >= 0 && age != latestAge)
         {
            continue;
         }
         int summaryID = serpUILiveSpawnSummary[card];
         if (summaryID < 0)
         {
            continue;
         }
         string summary = kbProtoUnitGetLongRollover(player, summaryID);
         if (summary == "")
         {
            continue;
         }

         string description = "";
         int descriptionID = serpUILiveSpawnDescription[card];
         if (descriptionID >= 0)
         {
            description = kbProtoUnitGetLongRollover(player, descriptionID);
         }

         // Hidden siblings use the same slot and row encoded in Y. 1 = row,
         // 2 = stats, 3 = direct portrait URI, 4 = stock description.
         serpUILiveWriteCardPrompt(id, x, z, slot, shown, 1, summary, force);
         int line = 0;
         bool refreshTiles = force;
         int firstLine = serpUILiveSpawnLineStart[card];
         int lineStop = serpUILiveSpawnLineStart[card + 1];
         for (int detail = firstLine; detail < lineStop; detail++)
         {
            string packed = serpUILiveResolveSpawnLine(player, detail);
            if (packed != serpUILiveCardPromptText[serpUILiveCardPromptCell(slot, shown, 2, line)]) { refreshTiles = true; }
            serpUILiveWriteCardPrompt(id, x, z, slot, shown, 2, packed, force, line);
            line++;
         }
         for (int staleLine = line; staleLine < cSerpUILiveMaxSpawnLines; staleLine++)
         {
            if (serpUILiveCardPromptText[serpUILiveCardPromptCell(slot, shown, 2, staleLine)] != "") { refreshTiles = true; }
            serpUILiveWriteCardPrompt(id, x, z, slot, shown, 2, "", false, staleLine);
         }
         if (refreshTiles) { serpUILiveWriteCardTiles(id, x, slot, shown, firstLine, line, force); }
         serpUILiveWriteCardPrompt(id, x, z, slot, shown, 3, serpUILiveSpawnPortrait[card], force);
         serpUILiveWriteCardPrompt(id, x, z, slot, shown, 4, description, force);
         shown++;
      }
   }
   for (int old = shown; old < serpUILiveVisibleCardCount[slot]; old++)
   {
      serpUILiveWriteCardTiles(id, x, slot, old);
      serpUILiveWriteCardPrompt(id, x, z, slot, old, 1);
      serpUILiveWriteCardPrompt(id, x, z, slot, old, 3);
      serpUILiveWriteCardPrompt(id, x, z, slot, old, 4);
      for (int oldLine = 0; oldLine < cSerpUILiveMaxSpawnLines; oldLine++)
      {
         serpUILiveWriteCardPrompt(id, x, z, slot, old, 2, "", false, oldLine);
      }
   }
   serpUILiveVisibleCardCount[slot] = shown;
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
            tooltip = tooltip + serpUILivePackStat(serpUILiveDamageStyles[damage], serpUILiveDamageLabels[damage] + ": " + serpUILiveNumber(liveDamage));
            continue;
         }
      }
      tooltip = tooltip + serpUILivePackStat(serpUILiveDamageStyles[damage], serpUILiveDamageLabels[damage] + ": " + serpUILiveNumber(amount) + serpUITextBaseSuffix);
   }

   float baseRadius = serpUILiveBaseRadius[power];
   if (baseRadius > 0.0)
   {
      float radius = kbGodPowerGetRadius(powerID, player);
      if (radius > 0.0)
      {
         tooltip = tooltip + serpUILivePackStat(cSerpUIStatRadius, serpUITextRadius + ": " + serpUILiveNumber(radius) + " m");
      }
      else
      {
         tooltip = tooltip + serpUILivePackStat(cSerpUIStatRadius, serpUITextRadius + ": " + serpUILiveNumber(baseRadius) + " m" + serpUITextBaseSuffix);
      }
   }

   int observed = -1;
   if (cell >= 0)
   {
      observed = serpUILiveDuration[cell];
   }
   if (observed > 0)
   {
      tooltip = tooltip + serpUILivePackStat(cSerpUIStatObserved, serpUITextObserved + ": " + observed + " ms");
   }
   else if (serpUILiveBaseDuration[power] > 0.0 && serpUILiveHasPhases[power] == 0)
   {
      tooltip = tooltip + serpUILivePackStat(cSerpUIStatConfigured, serpUITextConfigured + ": " + serpUILiveNumber(serpUILiveBaseDuration[power]) + " s" + serpUITextBaseSuffix);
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
      tooltip = tooltip + serpUILivePackStat(cSerpUIStatRecast, serpUITextRecast + ": " + serpUILiveNumber(recastCost) + serpUITextFavor + recastSuffix);
   }

   // Keep the live readings separately for the save-based acceptance check.
   if (cell >= 0)
   {
      serpUILivePublished[cell] = serpUILiveUnpackStats(tooltip);
   }
   int textProto = serpUILiveTextProto[power];
   if (textProto >= 0)
   {
      string details = kbProtoUnitGetLongRollover(player, textProto);
      if (details != "")
      {
         tooltip = tooltip + details;
      }
   }
   return(tooltip);
}

void serpUILiveShowSlot(int slot = 0, string text = "", int player = -1, int power = -1, bool force = false)
{
   string id = "SerpUI.GodPowerSlot." + slot;
   float markerX = cSerpUILivePromptSlotX - slot;
   if (serpUILiveSlotPromptText[slot] != text || (force && text != ""))
   {
      string fallback = serpUILiveUnpackStats(text, id, markerX, cSerpUIStatMainY + 1, 0, slot * cSerpUIMainTileCacheSize, cSerpUIMainTileCacheSize, force, slot);
      serpUILivePublishPrompt(id, markerX, cSerpUIStatMainY, cSerpUILivePromptMarkerZ, fallback);
      serpUILiveSlotPromptText[slot] = text;
   }
   serpUILiveShowSpawnCards(id, markerX, cSerpUILivePromptMarkerZ, player, power, slot, force);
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
   // Periodically rebuild active prompts that may be missing after loading a save.
   int promptEpoch = now / cSerpUIPromptRefreshInterval;
   bool refreshPrompts = (publish && promptEpoch != serpUILivePromptEpoch);
   if (refreshPrompts)
   {
      serpUILivePromptEpoch = promptEpoch;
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
               serpUILiveShowSlot(slot, details, player, power, refreshPrompts);
            }
         }
      }
   }
}
const float cSerpUIStatueSlotX = -22000.0;
const float cSerpUIStatueMarkerZ = -21999.0;
const string cSerpUIStatueProto = "StatueAnyPower_Archaic_Serp";
int[] serpUIStatuePageIDs = default;
int[] serpUIStatuePowerIDs = default;
string[] serpUIStatueVisibleText = default;
int[] serpUIStatueSlotPromptEpoch = default;
int serpUIStatueLastPage = -1;
int serpUIStatuePromptEpoch = -1;
int serpUIStatueNextSample = 0;
int serpUIStatueNextRefresh = 0;
int serpUIStatueNextSlot = cSerpUIStatueSlots;
bool serpUIStatueModePending = false;
bool serpUIStatueColdPageAvailable = true;
bool serpUIStatueFillingColdPage = false;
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
      serpUIStatueSlotPromptEpoch = new int(cSerpUIStatueSlots, -1);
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
   bool pageChanged = page != serpUIStatueLastPage;
   if (pageChanged || (page >= 0 && now >= serpUIStatueNextRefresh && serpUIStatueNextSlot >= cSerpUIStatueSlots))
   {
      int promptEpoch = now / cSerpUIPromptRefreshInterval;
      if (pageChanged)
      {
         // Only the first page can safely expose partial native notes.
         // Once a slot has data, replace a page in the same pass.
         bool wasFillingColdPage = serpUIStatueFillingColdPage;
         serpUIStatueFillingColdPage = page >= 0 && serpUIStatueColdPageAvailable;
         if (page >= 0) { serpUIStatueColdPageAvailable = false; }
         if (page < 0 && serpUIStatueLastPage >= 0)
         {
            serpUILivePublishPrompt("SerpUI.ResearchMode", -22150.0, 0, cSerpUIStatueMarkerZ, "");
         }
         serpUIStatueModePending = page >= 0 && (serpUIStatueLastPage < 0 || wasFillingColdPage || promptEpoch != serpUIStatuePromptEpoch);
      }
      else if (promptEpoch != serpUIStatuePromptEpoch)
      {
         serpUIStatueModePending = true;
      }
      serpUIStatuePromptEpoch = promptEpoch;
      serpUIStatueLastPage = page;
      serpUIStatueNextRefresh = now + 1000;
      serpUIStatueNextSlot = 0;
   }
   if (serpUIStatueNextSlot >= cSerpUIStatueSlots)
   {
      return;
   }
   int slotStop = cSerpUIStatueSlots;
   if (serpUIStatueFillingColdPage)
   {
      serpUIStatueNextSample = now + 8;
      slotStop = serpUIStatueNextSlot + 4;
      if (slotStop > cSerpUIStatueSlots) { slotStop = cSerpUIStatueSlots; }
   }
   int valor = kbGodPowerGetID("Valor");
   for (int slot = serpUIStatueNextSlot; slot < slotStop; slot++)
   {
      string text = "";
      int power = -1;
      bool refreshSlot = false;
      if (page >= 0)
      {
         // Spread the save-recovery refresh across the regular update cycle.
         int slotEpoch = (now + slot * cSerpUIPromptRefreshInterval / cSerpUIStatueSlots) / cSerpUIPromptRefreshInterval;
         refreshSlot = slotEpoch != serpUIStatueSlotPromptEpoch[slot];
         serpUIStatueSlotPromptEpoch[slot] = slotEpoch;
         int powerID = serpUIStatuePowerIDs[page * cSerpUIStatueSlots + slot];
         bool otherValor = powerID >= 0 && powerID == valor && kbCultureGetName(kbPlayerGetCulture(player)) != "Atlantean";
         if (otherValor)
         {
            powerID = kbGodPowerGetID("Valor_Other_Serp");
         }
         power = serpUILiveIndex(powerID);
         if (power >= 0)
         {
            text = serpUILiveReadDetails(player, powerID, power);
            if (otherValor)
            {
               text = serpUILivePackStat(0, serpUITextStatueOtherValor) + text;
            }
         }
      }
      string id = "SerpUI.StatuePower." + slot;
      float x = cSerpUIStatueSlotX - slot;
      int tooltipSlot = slot + cSerpUILiveSlotCount;
      if (serpUIStatueVisibleText[slot] != text || (refreshSlot && text != ""))
      {
         string fallback = serpUILiveUnpackStats(text, id, x, cSerpUIStatMainY + 1, 0, tooltipSlot * cSerpUIMainTileCacheSize, cSerpUIMainTileCacheSize, refreshSlot, tooltipSlot);
         serpUILivePublishPrompt(id, x, cSerpUIStatMainY, cSerpUIStatueMarkerZ, fallback);
         serpUIStatueVisibleText[slot] = text;
      }
      serpUILiveShowSpawnCards(id, x, cSerpUIStatueMarkerZ, player, power, tooltipSlot, refreshSlot);
   }
   serpUIStatueNextSlot = slotStop;
   if (slotStop == cSerpUIStatueSlots) { serpUIStatueFillingColdPage = false; }
   if (slotStop == cSerpUIStatueSlots && page >= 0 && serpUIStatueModePending)
   {
      serpUILivePublishPrompt("SerpUI.ResearchMode", -22150.0, 0, cSerpUIStatueMarkerZ, "SerpUI.ResearchMode");
      serpUIStatueModePending = false;
   }
}

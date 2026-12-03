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

   // Catalog initialization is inserted by the builder.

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

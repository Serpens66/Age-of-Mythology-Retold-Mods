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
float[] serpUILiveBaseRadius = default;
float[] serpUILiveBaseDuration = default;
float[] serpUILiveBaseCost = default;
int[] serpUILiveDamageProto = default;
float[] serpUILiveBaseDamage = default;
int[] serpUILiveDamageTypes = default;
string[] serpUILiveDamageNames = default;

int[] serpUILiveSlotPowers = default;
int[] serpUILiveStarted = default;
int[] serpUILiveDuration = default;
string[] serpUILivePublished = default;

void serpUILiveInit()
{
   const int playerCount = cNumberPlayersPlusNature;
   int cellCount = playerCount * cSerpUILivePowerCount;
   int damageCellCount = cSerpUILivePowerCount * cSerpUILiveDamageCount;
   int slotCellCount = playerCount * cSerpUILiveSlotCount;
   serpUILivePowerNames = new string(cSerpUILivePowerCount, "");
   serpUILivePowerIDs = new int(cSerpUILivePowerCount, -1);
   serpUILiveIcons = new string(cSerpUILivePowerCount, "");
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
   serpUILiveDamageNames = new string(cSerpUILiveDamageCount, "");
   serpUILiveDamageNames[0] = "hack";
   serpUILiveDamageNames[1] = "pierce";
   serpUILiveDamageNames[2] = "crush";
   serpUILiveDamageNames[3] = "divine";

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

      string damageName = serpUILiveDamageNames[damage];
      int protoID = serpUILiveDamageProto[power];
      if (protoID >= 0)
      {
         int damageType = serpUILiveDamageTypes[damage];
         float liveDamage = kbProtoUnitGetActionDamageForType(player, protoID, "HandAttack", damageType);
         if (liveDamage >= 0.0)
         {
            tooltip = serpUILiveAppend(tooltip, "Live " + damageName + " damage per hit: " + serpUILiveNumber(liveDamage));
            continue;
         }
      }
      tooltip = serpUILiveAppend(tooltip, "Base " + damageName + " damage per hit: " + serpUILiveNumber(amount));
   }

   float baseRadius = serpUILiveBaseRadius[power];
   if (baseRadius > 0.0)
   {
      float radius = kbGodPowerGetRadius(powerID, player);
      if (radius > 0.0)
      {
         tooltip = serpUILiveAppend(tooltip, "Live radius: " + serpUILiveNumber(radius) + " m");
      }
      else
      {
         tooltip = serpUILiveAppend(tooltip, "Radius (base): " + serpUILiveNumber(baseRadius) + " m");
      }
   }

   if (serpUILiveDuration[cell] > 0)
   {
      tooltip = serpUILiveAppend(tooltip, "Last observed active time: " + serpUILiveDuration[cell] + " ms");
   }
   else if (serpUILiveBaseDuration[power] > 0.0)
   {
      tooltip = serpUILiveAppend(tooltip, "Configured duration (base): " + serpUILiveNumber(serpUILiveBaseDuration[power]) + " s");
   }

   float recastCost = kbGodPowerGetDataCost(powerID, player);
   if (recastCost < 0.0)
   {
      recastCost = serpUILiveBaseCost[power];
   }
   if (recastCost >= 0.0)
   {
      tooltip = serpUILiveAppend(tooltip, "First recast cost (base): " + serpUILiveNumber(recastCost) + " favor");
   }

   if (tooltip == "" && serpUILivePublished[cell] != "")
   {
      tooltip = "Live values unavailable.";
   }
   if (tooltip != "" && serpUILivePublished[cell] != tooltip)
   {
      string name = serpUILivePowerNames[power];
      trGodPowerRedefine(player, name, serpUILiveIcons[power], name + " [Live]", tooltip);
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
            }
            if (cell >= 0)
            {
               serpUILivePublished[cell] = "";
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

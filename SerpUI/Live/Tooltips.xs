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

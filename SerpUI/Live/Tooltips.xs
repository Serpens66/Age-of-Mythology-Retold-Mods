bool serpUILiveInitialized = false;
int serpUILiveNextSample = 0;
int serpUILiveNextPublish = 0;
int serpUILiveBoltStrike = -1;
int[] serpUILivePowerIDs = default;
int[] serpUILiveStarted = default;
int[] serpUILiveDuration = default;
string[] serpUILivePublished = default;

void serpUILiveInit()
{
   const int playerCount = cNumberPlayersPlusNature;
   int cellCount = playerCount * 3;
   serpUILivePowerIDs = new int(3, -1);
   serpUILivePowerIDs[0] = kbGodPowerGetID("Bolt");
   serpUILivePowerIDs[1] = kbGodPowerGetID("Restoration");
   serpUILivePowerIDs[2] = kbGodPowerGetID("Pestilence");
   serpUILiveBoltStrike = kbProtoUnitGetID(cSerpUILiveBoltStrike);
   serpUILiveStarted = new int(playerCount, -1);
   serpUILiveDuration = new int(playerCount, -1);
   serpUILivePublished = new string(cellCount, "");
   serpUILiveInitialized = true;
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
   for (int slot = 0; slot < 4; slot++)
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

void serpUILiveSampleDuration(int player = -1, int now = 0)
{
   int restorationID = serpUILivePowerIDs[1];
   if (restorationID < 0)
   {
      return;
   }
   if (kbGodPowerCheckActive(restorationID, player))
   {
      if (serpUILiveStarted[player] < 0)
      {
         serpUILiveStarted[player] = now;
      }
      return;
   }
   if (serpUILiveStarted[player] >= 0)
   {
      serpUILiveDuration[player] = now - serpUILiveStarted[player];
      serpUILiveStarted[player] = -1;
   }
}

void serpUILivePublish(int player = -1, int power = -1)
{
   int powerID = serpUILivePowerIDs[power];
   int cell = player * 3 + power;
   if (serpUILiveOwnsPower(player, powerID) == false)
   {
      if (power == 1)
      {
         serpUILiveDuration[player] = -1;
         serpUILiveStarted[player] = -1;
      }
      serpUILivePublished[cell] = "";
      return;
   }

   string name = kbGodPowerGetName(powerID);
   string icon = cSerpUILiveBoltIcon;
   string label = "Live divine damage per hit: ";
   string unit = "";
   float value = -1.0;
   if (power == 0)
   {
      if (serpUILiveBoltStrike >= 0)
      {
         value = kbProtoUnitGetActionDamageForType(player, serpUILiveBoltStrike, "HandAttack", cXSDamageTypeDivine);
      }
   }
   else
   {
      icon = cSerpUILivePestilenceIcon;
      if (power == 1)
      {
         icon = cSerpUILiveRestorationIcon;
      }
      value = kbGodPowerGetRadius(powerID, player);
      label = "Live radius: ";
      unit = " m";
      if (value <= 0.0)
      {
         value = -1.0;
      }
   }

   if (value < 0.0)
   {
      if (serpUILivePublished[cell] != "")
      {
         trGodPowerRedefine(player, name, icon, name, "Live values unavailable.");
         serpUILivePublished[cell] = "";
      }
      return;
   }

   string tooltip = label + serpUILiveNumber(value) + unit;
   if (power == 1)
   {
      if (serpUILiveDuration[player] > 0)
      {
         tooltip = tooltip + "\nLast observed active time: " + serpUILiveDuration[player] + " ms";
      }
      else
      {
         tooltip = tooltip + "\nConfigured duration (base): " + cSerpUILiveRestorationSeconds + " s";
      }
   }
   float recastCost = kbGodPowerGetDataCost(powerID, player);
   if (recastCost >= 0.0)
   {
      tooltip = tooltip + "\nFirst recast cost (base): " + serpUILiveNumber(recastCost) + " favor";
   }
   if (serpUILivePublished[cell] != tooltip)
   {
      trGodPowerRedefine(player, name, icon, name + " [Live]", tooltip);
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
      serpUILiveSampleDuration(player, now);
      if (publish)
      {
         for (int power = 0; power < 3; power++)
         {
            serpUILivePublish(player, power);
         }
      }
   }
}

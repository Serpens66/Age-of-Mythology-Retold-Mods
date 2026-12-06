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

// Generated statue catalog.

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

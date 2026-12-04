const float cSerpUIStatueSlotX = -22000.0;
const float cSerpUIStatueMarkerZ = -21999.0;
const string cSerpUIStatueProto = "StatueAnyPower_Archaic_Serp";
int[] serpUIStatuePageIDs = default;
int[] serpUIStatuePowerIDs = default;
string[] serpUIStatueVisibleText = default;
int serpUIStatueLastPage = -1;
int serpUIStatuePromptEpoch = -1;
int serpUIStatueNextSample = 0;
int serpUIStatueNextRefresh = 0;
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
   bool selectionChanged = ((page >= 0) != (serpUIStatueLastPage >= 0));
   int promptEpoch = now / 10000;
   bool refreshPrompts = (promptEpoch != serpUIStatuePromptEpoch);
   serpUIStatuePromptEpoch = promptEpoch;
   serpUIStatueLastPage = page;
   serpUIStatueNextRefresh = now + 1000;

   if (selectionChanged || (page >= 0 && refreshPrompts))
   {
      string mode = "";
      if (page >= 0) { mode = "SerpUI.ResearchMode"; }
      serpUILivePublishPrompt("SerpUI.ResearchMode", -22150.0, 0, cSerpUIStatueMarkerZ, mode);
   }
   int valor = kbGodPowerGetID("Valor");
   for (int slot = 0; slot < cSerpUIStatueSlots; slot++)
   {
      string text = "";
      int power = -1;
      if (page >= 0)
      {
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
      if (serpUIStatueVisibleText[slot] != text || (refreshPrompts && text != ""))
      {
         string fallback = serpUILiveUnpackStats(text, id, x, cSerpUIStatMainY + 1, slot + cSerpUILiveSlotCount);
         serpUILivePublishPrompt(id, x, cSerpUIStatMainY, cSerpUIStatueMarkerZ, fallback);
         serpUIStatueVisibleText[slot] = text;
      }
      serpUILiveShowSpawnCards(id, x, cSerpUIStatueMarkerZ, player, power, slot + cSerpUILiveSlotCount);
   }
}

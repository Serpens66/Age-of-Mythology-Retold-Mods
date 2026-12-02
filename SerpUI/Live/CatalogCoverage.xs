int serpUICatalogNextBatch = 0;
int serpUICatalogDeadline = 0;
string serpUICatalogResults = "";
string serpUICatalogReport = "";

rule serpUICatalogCheck
active
highFrequency
{
   int now = xsGetTimeMS();
   if (serpUILiveInitialized == false || now < serpUICatalogDeadline)
   {
      return;
   }

   if (serpUICatalogDeadline > 0)
   {
      for (int slot = 0; slot < 4; slot++)
      {
         int index = serpUICatalogNextBatch + slot;
         if (index >= cSerpUILivePowerCount)
         {
            break;
         }
         string powerName = serpUILivePowerNames[index];
         int powerID = serpUILivePowerIDs[index];
         string result = "invalid";
         int cell = serpUILiveCell(1, powerID);
         if (cell >= 0)
         {
            result = "slot";
            if (kbGodPowerGetIDInSlot(slot, 1) == powerID)
            {
               result = "empty";
               if (serpUILivePublished[cell] != "")
               {
                  result = "OK";
               }
            }
         }
         serpUICatalogResults = serpUICatalogResults + powerName + "=" + result + "|";
      }
      serpUICatalogNextBatch = serpUICatalogNextBatch + 4;
   }

   if (serpUICatalogNextBatch >= cSerpUILivePowerCount)
   {
      serpUICatalogReport = "[SERPUI_CATALOG]" + serpUICatalogResults + "[SERPUI_DONE]";
      xsDisableSelf();
      return;
   }

   for (int slot = 0; slot < 4; slot++)
   {
      int index = serpUICatalogNextBatch + slot;
      if (index >= cSerpUILivePowerCount)
      {
         break;
      }
      trGodPowerGrantAtSlot(1, serpUILivePowerNames[index], 2, slot, 0, true, true);
   }
   serpUICatalogDeadline = now + 1300;
}

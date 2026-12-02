int serpUIAcceptanceApplyAt = -1;

rule serpUIAcceptanceChanges
active
highFrequency
{
   int now = xsGetTimeMS();
   if (serpUIAcceptanceApplyAt < 0)
   {
      int bolt = kbGodPowerGetID("Bolt");
      int restoration = kbGodPowerGetID("Restoration");
      bool hasBolt = serpUILiveOwnsPower(1, bolt);
      bool hasRestoration = serpUILiveOwnsPower(1, restoration);
      if (hasBolt == false || hasRestoration == false)
      {
         return;
      }
      serpUIAcceptanceApplyAt = now + 8000;
      return;
   }
   if (now < serpUIAcceptanceApplyAt)
   {
      return;
   }
   trModifyProtounitAction(cSerpUILiveBoltStrike, "HandAttack", 1, cXSActionEffectDamageDivine, 4321.0, cXSRelativityAssign);
   trGodPowerSetCost(1, "Restoration", 73.0, 11.0);
   trSetUniqueCounterDisplay("serpui_live_acceptance", "SerpUI acceptance: player 1 Bolt damage 4321, Restoration base recast 73");
   xsDisableSelf();
}

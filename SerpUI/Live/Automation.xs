int serpUIAutomationCastAt = -1;
string serpUIAutomationBefore = "";
string serpUIAutomationBaseline = "";
string serpUIAutomationReport = "";
bool serpUIAutomationLateChanged = false;

rule serpUIAutomationCheck
active
highFrequency
{
   int now = xsGetTimeMS();
   if (serpUIAutomationCastAt < 0)
   {
      trGodPowerGrantAtSlot(1, "Restoration", 2, 0, 0, true, true);
      trGodPowerGrantAtSlot(1, "Bolt", 2, 1, 0, true, true);
      trGodPowerGrantAtSlot(1, "Pestilence", 2, 2, 0, true, true);
      serpUIAutomationCastAt = now + 11000;
      return;
   }
   if (serpUILiveInitialized == false)
   {
      return;
   }

   int restoration = kbGodPowerGetID("Restoration");
   int restorationCell = serpUILiveCell(1, restoration);
   int boltCell = serpUILiveCell(1, kbGodPowerGetID("Bolt"));
   int pestilenceCell = serpUILiveCell(1, kbGodPowerGetID("Pestilence"));
   if (restorationCell < 0 || boltCell < 0 || pestilenceCell < 0)
   {
      return;
   }
   if (now < serpUIAutomationCastAt)
   {
      if (serpUIAutomationBaseline == "")
      {
         serpUIAutomationBaseline = serpUILivePublished[boltCell];
      }
      return;
   }

   if (serpUIAutomationCastAt > 0)
   {
      int charges = kbGodPowerGetNumCharges(restoration, 1);
      serpUIAutomationBefore = serpUIAutomationBaseline + "|Bolt=" + serpUILivePublished[boltCell] +
         "|Restoration=" + serpUILivePublished[restorationCell] + "|Charges=" + charges;
      vector target = kbPlayerGetStartingPosition(1);
      trGodPowerInvoke(1, "Restoration", target, target, true, false);
      serpUIAutomationCastAt = 0;
      return;
   }

   // The first save is captured around 27 s. This mutation should run only after reload.
   if (now >= 31500 && serpUIAutomationLateChanged == false)
   {
      trModifyProtounitAction(cSerpUILiveBoltStrike, "HandAttack", 1, cXSActionEffectDamageDivine, 6789.0, cXSRelativityAssign);
      serpUIAutomationLateChanged = true;
   }

   int duration = serpUILiveDuration[restorationCell];
   int remaining = kbGodPowerGetNumCharges(restoration, 1);
   float controlDamage = kbProtoUnitGetActionDamageForType(2, serpUILiveBoltStrike, "HandAttack", cXSDamageTypeDivine);
   serpUIAutomationReport = "[SERPUI_ACTUAL]" + serpUIAutomationBefore +
      "|Duration=" + duration + "|After=" + serpUILivePublished[restorationCell] + "|Remaining=" + remaining +
      "|Control=" + serpUILiveNumber(controlDamage) + "|Pestilence=" + serpUILivePublished[pestilenceCell] +
      "|CurrentBolt=" + serpUILivePublished[boltCell] + "[SERPUI_END]";
}

include "lib2/rm_core.xs";

void addProbeTriggers()
{
   rmTriggerAddScriptLine("float serpProbeDamageBefore = -1.0;");
   rmTriggerAddScriptLine("float serpProbeCostBefore = -1.0;");
   rmTriggerAddScriptLine("int serpProbeChargesGranted = -1;");
   rmTriggerAddScriptLine("int serpProbeChargesBeforeTooltip = -1;");
   rmTriggerAddScriptLine("int serpProbeActiveAt = -1;");
   rmTriggerAddScriptLine("int serpProbeReportAt = -1;");
   rmTriggerAddScriptLine("int serpProbeInvokeAt = -1;");
   rmTriggerAddScriptLine("int serpProbeTimeoutAt = -1;");
   rmTriggerAddScriptLine("");
   rmTriggerAddScriptLine("rule serpProbeSetup");
   rmTriggerAddScriptLine("active");
   rmTriggerAddScriptLine("highFrequency");
   rmTriggerAddScriptLine("{");
   rmTriggerAddScriptLine("   trGodPowerGrantAtSlot(1, \"Restoration\", 2, 0, 0, true, true);");
   rmTriggerAddScriptLine("   trGodPowerGrantAtSlot(1, \"Bolt\", 2, 1, 0, true, true);");
   rmTriggerAddScriptLine("   trGodPowerGrantAtSlot(1, \"Pestilence\", 2, 2, 0, true, true);");
   rmTriggerAddScriptLine("   trGodPowerGrantAtSlot(1, \"CeaseFire\", 2, 3, 0, true, true);");
   rmTriggerAddScriptLine("   int powerID = kbGodPowerGetID(\"Restoration\");");
   rmTriggerAddScriptLine("   int boltID = kbProtoUnitGetID(\"BoltStrike\");");
   rmTriggerAddScriptLine("   serpProbeChargesGranted = kbGodPowerGetNumCharges(powerID, 1);");
   rmTriggerAddScriptLine("   serpProbeDamageBefore = kbProtoUnitGetActionDamageForType(1, boltID, \"HandAttack\", cXSDamageTypeDivine);");
   rmTriggerAddScriptLine("   serpProbeCostBefore = kbGodPowerGetCost(powerID, 1, false);");
   rmTriggerAddScriptLine("   trModifyProtounitAction(\"BoltStrike\", \"HandAttack\", 1, cXSActionEffectDamageDivine, 4321.0, cXSRelativityAssign);");
   rmTriggerAddScriptLine("   trGodPowerSetCost(1, \"Restoration\", 73.0, 11.0);");
   rmTriggerAddScriptLine("   serpProbeReportAt = xsGetTimeMS() + 1500;");
   rmTriggerAddScriptLine("   xsEnableRule(\"serpProbeReport\");");
   rmTriggerAddScriptLine("   xsDisableSelf();");
   rmTriggerAddScriptLine("}");
   rmTriggerAddScriptLine("");
   rmTriggerAddScriptLine("rule serpProbeReport");
   rmTriggerAddScriptLine("inactive");
   rmTriggerAddScriptLine("highFrequency");
   rmTriggerAddScriptLine("{");
   rmTriggerAddScriptLine("   if (xsGetTimeMS() < serpProbeReportAt) { return; }");
   rmTriggerAddScriptLine("   int powerID = kbGodPowerGetID(\"Restoration\");");
   rmTriggerAddScriptLine("   int pestilenceID = kbGodPowerGetID(\"Pestilence\");");
   rmTriggerAddScriptLine("   int boltID = kbProtoUnitGetID(\"BoltStrike\");");
   rmTriggerAddScriptLine("   float radius = kbGodPowerGetRadius(powerID, 1);");
   rmTriggerAddScriptLine("   float controlRadius = kbGodPowerGetRadius(pestilenceID, 1);");
   rmTriggerAddScriptLine("   float cost = kbGodPowerGetCost(powerID, 1, false);");
   rmTriggerAddScriptLine("   float dataCost = kbGodPowerGetDataCost(powerID, 1);");
   rmTriggerAddScriptLine("   float boltDamage = kbProtoUnitGetActionDamageForType(1, boltID, \"HandAttack\", cXSDamageTypeDivine);");
   rmTriggerAddScriptLine("   serpProbeChargesBeforeTooltip = kbGodPowerGetNumCharges(powerID, 1);");
   rmTriggerAddScriptLine("   string radiusLine = \"SERPUI radius: Restoration \" + radius + \" m; Pestilence control \" + controlRadius + \" m\";");
   rmTriggerAddScriptLine("   string damageLine = \"SERPUI Bolt damage: \" + serpProbeDamageBefore + \" -> \" + boltDamage;");
   rmTriggerAddScriptLine("   string costLine = \"SERPUI cost: \" + serpProbeCostBefore + \" -> \" + cost + \"; data cost \" + dataCost;");
   rmTriggerAddScriptLine("   trSetUniqueCounterDisplay(\"serp_probe_radius\", radiusLine);");
   rmTriggerAddScriptLine("   trSetUniqueCounterDisplay(\"serp_probe_damage\", damageLine);");
   rmTriggerAddScriptLine("   trSetUniqueCounterDisplay(\"serp_probe_cost\", costLine);");
   rmTriggerAddScriptLine("   trChatSend(0, radiusLine);");
   rmTriggerAddScriptLine("   trChatSend(0, damageLine);");
   rmTriggerAddScriptLine("   trChatSend(0, costLine);");
   rmTriggerAddScriptLine("   trChatSend(0, \"SERPUI: hover each icon. Restoration will also be cast by the test.\");");
   rmTriggerAddScriptLine("   serpProbeInvokeAt = xsGetTimeMS() + 5000;");
   rmTriggerAddScriptLine("   xsEnableRule(\"serpProbeDuration\");");
   rmTriggerAddScriptLine("   trGodPowerRedefine(1, \"Pestilence\", \"greek\\\\static_color\\\\god_powers\\\\pestilence_icon.png\", \"STR_POWER_PESTILENCE\", \"STR_SERPUI_LIVE_PROBE_CONTROL\");");
   rmTriggerAddScriptLine("   trGodPowerRedefine(1, \"Bolt\", \"greek\\\\static_color\\\\god_powers\\\\bolt_icon.png\", \"STR_POWER_BOLT\", \"SERPUI TEST B: plain text\");");
   rmTriggerAddScriptLine("   trGodPowerRedefine(1, \"Restoration\", \"greek\\\\static_color\\\\god_powers\\\\restoration_icon.png\", \"STR_POWER_RESTORATION\", \"SERPUI TEST A: runtime radius \" + radius + \" m\");");
   rmTriggerAddScriptLine("   xsDisableSelf();");
   rmTriggerAddScriptLine("}");
   rmTriggerAddScriptLine("");
   rmTriggerAddScriptLine("rule serpProbeDuration");
   rmTriggerAddScriptLine("inactive");
   rmTriggerAddScriptLine("highFrequency");
   rmTriggerAddScriptLine("{");
   rmTriggerAddScriptLine("   int powerID = kbGodPowerGetID(\"Restoration\");");
   rmTriggerAddScriptLine("   int now = xsGetTimeMS();");
   rmTriggerAddScriptLine("   if (kbGodPowerCheckActive(powerID, 1))");
   rmTriggerAddScriptLine("   {");
   rmTriggerAddScriptLine("      if (serpProbeActiveAt < 0) { serpProbeActiveAt = now; }");
   rmTriggerAddScriptLine("      return;");
   rmTriggerAddScriptLine("   }");
   rmTriggerAddScriptLine("   if (serpProbeActiveAt >= 0)");
   rmTriggerAddScriptLine("   {");
   rmTriggerAddScriptLine("      string result = \"SERPUI observed active time: \" + (now - serpProbeActiveAt) + \" ms\";");
   rmTriggerAddScriptLine("      trSetUniqueCounterDisplay(\"serp_probe_duration\", result);");
   rmTriggerAddScriptLine("      trChatSend(0, result);");
   rmTriggerAddScriptLine("      xsDisableSelf();");
   rmTriggerAddScriptLine("      return;");
   rmTriggerAddScriptLine("   }");
   rmTriggerAddScriptLine("   if (serpProbeTimeoutAt < 0 && now >= serpProbeInvokeAt)");
   rmTriggerAddScriptLine("   {");
   rmTriggerAddScriptLine("      serpProbeTimeoutAt = now + 4000;");
   rmTriggerAddScriptLine("      int charges = kbGodPowerGetNumCharges(powerID, 1);");
   rmTriggerAddScriptLine("      string cooldown = \"no\";");
   rmTriggerAddScriptLine("      if (kbGodPowerIsOnCooldown(powerID, 1)) { cooldown = \"yes\"; }");
   rmTriggerAddScriptLine("      string status = \"SERPUI charges (grant / before tooltip / after tooltip): \" + serpProbeChargesGranted + \" / \" + serpProbeChargesBeforeTooltip + \" / \" + charges + \"; cooldown: \" + cooldown;");
   rmTriggerAddScriptLine("      trSetUniqueCounterDisplay(\"serp_probe_charges\", status);");
   rmTriggerAddScriptLine("      trChatSend(0, status);");
   rmTriggerAddScriptLine("      vector center = kbGetMapCenter();");
   rmTriggerAddScriptLine("      trGodPowerInvoke(1, \"Restoration\", center, center, true, false);");
   rmTriggerAddScriptLine("      return;");
   rmTriggerAddScriptLine("   }");
   rmTriggerAddScriptLine("   if (serpProbeTimeoutAt >= 0 && now >= serpProbeTimeoutAt)");
   rmTriggerAddScriptLine("   {");
   rmTriggerAddScriptLine("      string timeoutMessage = \"SERPUI: Restoration did not become active after the scripted cast.\";");
   rmTriggerAddScriptLine("      trSetUniqueCounterDisplay(\"serp_probe_duration\", timeoutMessage);");
   rmTriggerAddScriptLine("      trChatSend(0, timeoutMessage);");
   rmTriggerAddScriptLine("      xsDisableSelf();");
   rmTriggerAddScriptLine("   }");
   rmTriggerAddScriptLine("}");
}

void generate()
{
   rmSetMapSize(80);
   rmInitializeLand(cTerrainEgyptSand1);
   rmPlacePlayersOnCircle(0.27);
   postPlayerPlacement();
   rmSetLighting(cLightingSetRmTiny01);
   placeStartingTownCenters();

   for (int player = 1; player <= cNumberPlayers; player++)
   {
      rmSetPlayerResource(player, cResourceFavor, 1000.0);
   }

   addProbeTriggers();
   rmSetProgress(1.0);
}

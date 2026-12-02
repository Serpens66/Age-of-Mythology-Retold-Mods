// rm-xs-module: 1 bridge_example xsBridgeExampleRegister

void xsBridgeExampleRegister()
{
   rmTriggerAddScriptLine("string xsBridgeExampleResult = \"\";");
   rmTriggerAddScriptLine("rule xsBridgeExampleCheck");
   rmTriggerAddScriptLine("active");
   rmTriggerAddScriptLine("highFrequency");
   rmTriggerAddScriptLine("{");
   rmTriggerAddScriptLine("   int now = xsGetTimeMS();");
   rmTriggerAddScriptLine("   if (now < 3000) { return; }");
   rmTriggerAddScriptLine("   xsBridgeExampleResult = \"[XS_BRIDGE_\" + \"EXAMPLE_RAN]\" + now;");
   rmTriggerAddScriptLine("   trSetUniqueCounterDisplay(\"xs_bridge_example\", \"XS Bridge Example is running.\");");
   rmTriggerAddScriptLine("   xsDisableSelf();");
   rmTriggerAddScriptLine("}");
}

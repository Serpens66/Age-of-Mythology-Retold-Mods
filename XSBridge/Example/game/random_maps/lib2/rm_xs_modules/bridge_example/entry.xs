// rm-xs-module: 1 bridge_example xsBridgeExampleRegister

// The bridge calls this function during map generation.
// The rule it emits starts with the match and runs once after three seconds.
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

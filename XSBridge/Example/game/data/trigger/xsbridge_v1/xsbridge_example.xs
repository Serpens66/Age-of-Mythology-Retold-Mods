// The marker tech lets the map hook find this file before the match starts.
string xsBridgeAutoExampleResult = "";

rule xsBridgeAutoExampleStart
active
highFrequency
{
   int now = xsGetTimeMS();
   if (now < 3000)
   {
      return;
   }
   xsBridgeAutoExampleResult = "[XSBRIDGE_AUTO_" + "EXAMPLE_RAN]" + now;
   trSetUniqueCounterDisplay("xsbridge_auto_example", "XSBridge Auto Example is running.");
   xsDisableSelf();
}

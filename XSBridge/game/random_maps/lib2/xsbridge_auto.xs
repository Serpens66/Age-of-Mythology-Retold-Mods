#if (defined(XSBRIDGE_AUTO_V1_INCLUDE) == false)
#define XSBRIDGE_AUTO_V1_INCLUDE

const string cXsBridgeAutoPrefix = "XSBridgeModuleV1_";
const string cXsBridgeAutoLetters = "abcdefghijklmnopqrstuvwxyz";
const string cXsBridgeAutoAlphabet = "0123456789_abcdefghijklmnopqrstuvwxyz";
bool xsBridgeAutoRegisteredV1 = false;

bool xsBridgeAutoValidID(string id = "")
{
   int length = xsStringLength(id);
   if (length == 0)
   {
      return(false);
   }
   string first = xsStringCharAt(id, 0);
   if (xsStringFindFirst(cXsBridgeAutoLetters, first, 0, true) < 0)
   {
      return(false);
   }
   for (int i = 1; i < length; i++)
   {
      string character = xsStringCharAt(id, i);
      if (xsStringFindFirst(cXsBridgeAutoAlphabet, character, 0, true) < 0)
      {
         return(false);
      }
   }
   return(true);
}

bool xsBridgeAutoBefore(string left = "", string right = "")
{
   int leftLength = xsStringLength(left);
   int rightLength = xsStringLength(right);
   for (int i = 0; i < leftLength && i < rightLength; i++)
   {
      string a = xsStringCharAt(left, i);
      string b = xsStringCharAt(right, i);
      if (a != b)
      {
         int leftRank = xsStringFindFirst(cXsBridgeAutoAlphabet, a, 0, true);
         int rightRank = xsStringFindFirst(cXsBridgeAutoAlphabet, b, 0, true);
         return(leftRank < rightRank);
      }
   }
   return(leftLength < rightLength);
}

void xsBridgeAutoRegisterV1()
{
   if (xsBridgeAutoRegisteredV1)
   {
      return;
   }
   xsBridgeAutoRegisteredV1 = true;

   string[] ids = new string(0, "");
   int prefixLength = xsStringLength(cXsBridgeAutoPrefix);
   for (int techID = 0; techID < cNumberTechs; techID++)
   {
      string name = kbTechGetName(techID);
      if (xsStringStartsWith(name, cXsBridgeAutoPrefix, true) == false)
      {
         continue;
      }
      int end = xsStringLength(name) - 1;
      if (end < prefixLength)
      {
         continue;
      }
      string id = xsStringSubstring(name, prefixLength, end);
      if (xsBridgeAutoValidID(id))
      {
         ids.add(id);
      }
   }

   // Additive tech IDs reflect the merged data order. Sort by module ID.
   int count = ids.size();
   for (int i = 1; i < count; i++)
   {
      string id = ids[i];
      int j = i;
      while (j > 0)
      {
         int prior = j - 1;
         if (xsBridgeAutoBefore(id, ids[prior]) == false)
         {
            break;
         }
         ids[j] = ids[prior];
         j = prior;
      }
      ids[j] = id;
   }

   string previous = "";
   for (int i = 0; i < count; i++)
   {
      string id = ids[i];
      if (id != previous)
      {
         rmTriggerAddScriptLine("include \"xsbridge_v1/" + id + ".xs\";");
      }
      previous = id;
   }

   if (count == 0)
   {
      return;
   }

   // This rule only runs after the trigger script and its includes compile.
   rmTriggerAddScriptLine("rule xsBridgeV1Acknowledge");
   rmTriggerAddScriptLine("active");
   rmTriggerAddScriptLine("highFrequency");
   rmTriggerAddScriptLine("{");
   rmTriggerAddScriptLine("   for (int player = 1; player < cNumberPlayersPlusNature; player++)");
   rmTriggerAddScriptLine("   {");
   previous = "";
   for (int i = 0; i < count; i++)
   {
      string id = ids[i];
      if (id != previous)
      {
         rmTriggerAddScriptLine("      trTechSetStatus(player, kbTechGetID(\"" + cXsBridgeAutoPrefix + id + "\"), cTechStatusActive);");
         previous = id;
      }
   }
   rmTriggerAddScriptLine("   }");
   rmTriggerAddScriptLine("   xsDisableSelf();");
   rmTriggerAddScriptLine("}");
}

#endif

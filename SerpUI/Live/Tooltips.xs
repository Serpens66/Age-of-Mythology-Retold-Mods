bool serpUILiveInitialized = false;
int serpUILiveNextSample = 0;
int serpUILiveNextPublish = 0;
int serpUILivePromptEpoch = -1;
int serpUILiveBoltStrike = -1;
int serpUILiveMaxPowerID = -1;
const int cSerpUILiveSlotCount = 4;
const int cSerpUIStatueSlots = 24;
const int cSerpUILiveSpawnSinglePrompts = 3;
const int cSerpUILiveDamageCount = 4;
const int cSerpUISpawnArmor = 1;
const int cSerpUISpawnDamage = 2;
const int cSerpUISpawnActionFloat = 3;
const int cSerpUISpawnRange = 4;
const int cSerpUISpawnActionInt = 5;
const float cSerpUILivePromptSlotX = -19421.0;
const float cSerpUILivePromptMarkerZ = -19420.0;
const int cSerpUIStatMarkerZ = 40000;
const int cSerpUIStatMainY = 1024;
const int cSerpUIStatDetailY = 2048;
const int cSerpUIStatDetailTileOffset = 4096;
const int cSerpUIStatDetailLineStride = 128;
const int cSerpUIMainTileCacheSize = 24;
const int cSerpUIPromptRefreshInterval = 10000;
const string cSerpUIStatSeparator = "~|~";

string[] serpUILivePowerNames = default;
int[] serpUILivePowerIDs = default;
int[] serpUILiveIndexByID = default;
int[] serpUILiveTextProto = default;
int[] serpUILivePowerCardStart = default;
int[] serpUILiveSpawnSummary = default;
string[] serpUILiveSpawnPortrait = default;
int[] serpUILiveSpawnAge = default;
int[] serpUILiveSpawnLineStart = default;
int[] serpUILiveSpawnLineText = default;
int[] serpUILiveSpawnLineTileCount = default;
int[] serpUILiveSpawnDescription = default;
int[] serpUILiveSpawnPrefix = default;
int[] serpUILiveSpawnTail = default;
int[] serpUILiveSpawnGetter = default;
string[] serpUILiveSpawnAction = default;
int[] serpUILiveVisibleCardCount = default;
string[] serpUILiveSlotPromptText = default;
string[] serpUILiveCardPromptText = default;
int[] serpUILiveSpawnStart = default;
int[] serpUILiveSpawnProto = default;
int[] serpUILiveSpawnType = default;
float[] serpUILiveSpawnBase = default;
string[] serpUILiveSpawnUnit = default;
float[] serpUILiveBaseRadius = default;
float[] serpUILiveBaseDuration = default;
int[] serpUILiveHasPhases = default;
float[] serpUILiveBaseCost = default;
int[] serpUILiveDamageProto = default;
float[] serpUILiveBaseDamage = default;
int[] serpUILiveDamageTypes = default;
string[] serpUILiveDamageLabels = default;
string[] serpUILiveStatIcons = default;
int[] serpUILiveDamageStyles = default;
int[] serpUILiveMainTileCount = default;
int[] serpUILiveCardTileCount = default;
int serpUILiveDetailTileCacheSize = 0;
int serpUILiveMainTileCacheCells = 0;
string[] serpUILiveTileText = default;
int[] serpUILiveTileY = default;
int[] serpUILiveTileStyle = default;

int[] serpUILiveSlotPowers = default;
int[] serpUILiveStarted = default;
int[] serpUILiveDuration = default;
string[] serpUILivePublished = default;

void serpUILiveInit()
{
   const int playerCount = cNumberPlayersPlusNature;
   int cellCount = playerCount * cSerpUILivePowerCount;
   int damageCellCount = cSerpUILivePowerCount * cSerpUILiveDamageCount;
   int powerCardStartCount = cSerpUILivePowerCount + 1;
   int spawnLineStartCount = cSerpUILiveSpawnCardCount + 1;
   int spawnStartCount = cSerpUILiveSpawnLineCount + 1;
   int slotCellCount = playerCount * cSerpUILiveSlotCount;
   serpUILivePowerNames = new string(cSerpUILivePowerCount, "");
   serpUILivePowerIDs = new int(cSerpUILivePowerCount, -1);
   serpUILiveTextProto = new int(cSerpUILivePowerCount, -1);
   serpUILivePowerCardStart = new int(powerCardStartCount, 0);
   serpUILiveSpawnSummary = new int(cSerpUILiveSpawnCardCount, -1);
   serpUILiveSpawnPortrait = new string(cSerpUILiveSpawnCardCount, "");
   serpUILiveSpawnAge = new int(cSerpUILiveSpawnCardCount, -1);
   serpUILiveSpawnLineStart = new int(spawnLineStartCount, 0);
   serpUILiveSpawnLineText = new int(cSerpUILiveSpawnLineCount, -1);
   serpUILiveSpawnLineTileCount = new int(cSerpUILiveSpawnLineCount, 0);
   serpUILiveSpawnDescription = new int(cSerpUILiveSpawnCardCount, -1);
   serpUILiveSpawnPrefix = new int(cSerpUILiveSpawnStatCount, -1);
   serpUILiveSpawnTail = new int(cSerpUILiveSpawnLineCount, -1);
   serpUILiveSpawnGetter = new int(cSerpUILiveSpawnStatCount, 0);
   serpUILiveSpawnAction = new string(cSerpUILiveSpawnStatCount, "");
   int tooltipSlots = cSerpUILiveSlotCount + cSerpUIStatueSlots;
   serpUILiveVisibleCardCount = new int(tooltipSlots, 0);
   int promptCount = cSerpUILiveSpawnSinglePrompts + cSerpUILiveMaxSpawnLines;
   int promptCells = tooltipSlots * cSerpUILiveMaxSpawnCards * promptCount;
   serpUILiveSlotPromptText = new string(cSerpUILiveSlotCount, "");
   serpUILiveCardPromptText = new string(promptCells, "");
   serpUILiveMainTileCount = new int(tooltipSlots, 0);
   serpUILiveCardTileCount = new int(tooltipSlots * cSerpUILiveMaxSpawnCards, 0);
   serpUILiveStatIcons = new string(cSerpUIStatPresentationCount, "");
   serpUILiveLoadStatIcons();
   serpUILiveSpawnStart = new int(spawnStartCount, 0);
   serpUILiveSpawnProto = new int(cSerpUILiveSpawnStatCount, -1);
   serpUILiveSpawnType = new int(cSerpUILiveSpawnStatCount, -1);
   serpUILiveSpawnBase = new float(cSerpUILiveSpawnStatCount, 0.0);
   serpUILiveSpawnUnit = new string(cSerpUILiveSpawnStatCount, "");
   serpUILiveBaseRadius = new float(cSerpUILivePowerCount, -1.0);
   serpUILiveBaseDuration = new float(cSerpUILivePowerCount, -1.0);
   serpUILiveHasPhases = new int(cSerpUILivePowerCount, 0);
   serpUILiveBaseCost = new float(cSerpUILivePowerCount, -1.0);
   serpUILiveDamageProto = new int(cSerpUILivePowerCount, -1);
   serpUILiveBaseDamage = new float(damageCellCount, -1.0);
   serpUILiveDamageTypes = new int(cSerpUILiveDamageCount, -1);
   serpUILiveDamageTypes[0] = cXSDamageTypeHack;
   serpUILiveDamageTypes[1] = cXSDamageTypePierce;
   serpUILiveDamageTypes[2] = cXSDamageTypeCrush;
   serpUILiveDamageTypes[3] = cXSDamageTypeDivine;
   serpUILiveLoadLabels();
   serpUILiveDamageLabels = new string(cSerpUILiveDamageCount, "");
   serpUILiveDamageLabels[0] = serpUITextDamageHack;
   serpUILiveDamageLabels[1] = serpUITextDamagePierce;
   serpUILiveDamageLabels[2] = serpUITextDamageCrush;
   serpUILiveDamageLabels[3] = serpUITextDamageDivine;
   serpUILiveDamageStyles = new int(cSerpUILiveDamageCount, 0);
   serpUILiveDamageStyles[0] = cSerpUIStatDamageHack;
   serpUILiveDamageStyles[1] = cSerpUIStatDamagePierce;
   serpUILiveDamageStyles[2] = cSerpUIStatDamageCrush;
   serpUILiveDamageStyles[3] = cSerpUIStatDamageDivine;

   // Catalog initialization is inserted by the builder.

   // A card's cache covers its contiguous sequence of stat and line-break tiles.
   for (int card = 0; card < cSerpUILiveSpawnCardCount; card++)
   {
      int firstLine = serpUILiveSpawnLineStart[card];
      int lineEnd = serpUILiveSpawnLineStart[card + 1];
      int tiles = lineEnd - firstLine - 1;
      for (int line = firstLine; line < lineEnd; line++)
      {
         tiles = tiles + serpUILiveSpawnLineTileCount[line];
      }
      if (tiles > serpUILiveDetailTileCacheSize) { serpUILiveDetailTileCacheSize = tiles; }
   }
   serpUILiveMainTileCacheCells = tooltipSlots * cSerpUIMainTileCacheSize;
   int tileCells = serpUILiveMainTileCacheCells + tooltipSlots * cSerpUILiveMaxSpawnCards * serpUILiveDetailTileCacheSize;
   serpUILiveTileText = new string(tileCells, "");
   serpUILiveTileY = new int(tileCells, 0);
   serpUILiveTileStyle = new int(tileCells, 0);

   for (int power = 0; power < cSerpUILivePowerCount; power++)
   {
      int powerID = kbGodPowerGetID(serpUILivePowerNames[power]);
      if (powerID >= 0 && kbGodPowerGetIsIDValid(powerID))
      {
         serpUILivePowerIDs[power] = powerID;
         if (powerID > serpUILiveMaxPowerID)
         {
            serpUILiveMaxPowerID = powerID;
         }
      }
   }
   int indexCount = serpUILiveMaxPowerID + 1;
   serpUILiveIndexByID = new int(indexCount, -1);
   for (int power = 0; power < cSerpUILivePowerCount; power++)
   {
      int powerID = serpUILivePowerIDs[power];
      if (powerID >= 0)
      {
         serpUILiveIndexByID[powerID] = power;
      }
   }

   serpUILiveBoltStrike = kbProtoUnitGetID(cSerpUILiveBoltStrike);
   serpUILiveSlotPowers = new int(slotCellCount, -1);
   serpUILiveStarted = new int(cellCount, -1);
   serpUILiveDuration = new int(cellCount, -1);
   serpUILivePublished = new string(cellCount, "");
   serpUILiveInitialized = true;
}

int serpUILiveIndex(int powerID = -1)
{
   if (powerID < 0 || powerID > serpUILiveMaxPowerID)
   {
      return(-1);
   }
   return(serpUILiveIndexByID[powerID]);
}

int serpUILiveCell(int player = -1, int powerID = -1)
{
   int power = serpUILiveIndex(powerID);
   if (power < 0 || player < 1 || player > cNumberPlayers)
   {
      return(-1);
   }
   return(player * cSerpUILivePowerCount + power);
}

bool serpUILiveOwnsPower(int player = -1, int powerID = -1)
{
   if (powerID < 0)
   {
      return(false);
   }
   if (kbGodPowerGetIsIDValid(powerID) == false)
   {
      return(false);
   }
   for (int slot = 0; slot < cSerpUILiveSlotCount; slot++)
   {
      if (kbGodPowerGetIDInSlot(slot, player) == powerID)
      {
         return(true);
      }
   }
   return(false);
}

string serpUILiveNumber(float value = 0.0)
{
   string formatted = xsFloatToString(value);
   int decimalPosition = xsStringFindFirst(formatted, ".", 0, true);
   if (decimalPosition < 0)
   {
      return(formatted);
   }
   int length = xsStringLength(formatted);
   while (length > decimalPosition)
   {
      int last = length - 1;
      if (xsStringCharAt(formatted, last) != "0")
      {
         break;
      }
      length = last;
   }
   int firstFraction = decimalPosition + 1;
   if (length == firstFraction)
   {
      length = decimalPosition;
   }
   int end = length - 1;
   return(xsStringSubstring(formatted, 0, end));
}

void serpUILiveSampleDuration(int player = -1, int powerID = -1, int cell = -1, int now = 0)
{
   if (kbGodPowerCheckActive(powerID, player))
   {
      if (serpUILiveStarted[cell] < 0)
      {
         serpUILiveStarted[cell] = now;
      }
      return;
   }
   if (serpUILiveStarted[cell] >= 0)
   {
      serpUILiveDuration[cell] = now - serpUILiveStarted[cell];
      serpUILiveStarted[cell] = -1;
   }
}

string serpUILiveSpawnNumber(float value = 0.0)
{
   string number = serpUILiveNumber(value);
   if (serpUITextDecimalSeparator == ",")
   {
      int decimalPosition = xsStringFindFirst(number, ".", 0, true);
      if (decimalPosition > 0)
      {
         int fraction = decimalPosition + 1;
         int end = xsStringLength(number) - 1;
         int wholeEnd = decimalPosition - 1;
         return(xsStringSubstring(number, 0, wholeEnd) + serpUITextDecimalSeparator + xsStringSubstring(number, fraction, end));
      }
   }
   return(number);
}

string serpUILiveArmorNumber(float value = 0.0)
{
   int hundredths = xsFloatToInt(round(value * 100.0));
   string sign = "";
   if (hundredths < 0)
   {
      sign = "-";
      hundredths = 0 - hundredths;
   }
   int whole = hundredths / 100;
   int fraction = hundredths - whole * 100;
   string number = sign + whole;
   if (fraction == 0)
   {
      return(number);
   }
   int tenths = fraction / 10;
   int remainder = fraction - tenths * 10;
   number = number + serpUITextDecimalSeparator + tenths;
   if (remainder != 0)
   {
      number = number + remainder;
   }
   return(number);
}

string serpUILiveResolveSpawnLine(int player = -1, int line = -1)
{
   int textProto = serpUILiveSpawnLineText[line];
   if (textProto < 0)
   {
      return("");
   }
   int start = serpUILiveSpawnStart[line];
   int stop = serpUILiveSpawnStart[line + 1];
   if (stop <= start)
   {
      return(kbProtoUnitGetLongRollover(player, textProto));
   }

   string details = "";
   for (int stat = start; stat < stop; stat++)
   {
      int prefixID = serpUILiveSpawnPrefix[stat];
      if (prefixID < 0)
      {
         return(kbProtoUnitGetLongRollover(player, textProto));
      }
      string prefix = kbProtoUnitGetLongRollover(player, prefixID);
      if (prefix == "")
      {
         return(kbProtoUnitGetLongRollover(player, textProto));
      }

      int proto = serpUILiveSpawnProto[stat];
      int getter = serpUILiveSpawnGetter[stat];
      float value = -1.0;
      bool received = false;
      if (proto >= 0)
      {
         int statType = serpUILiveSpawnType[stat];
         string action = serpUILiveSpawnAction[stat];
         if (getter == cSerpUISpawnDamage) { value = kbProtoUnitGetActionDamageForType(player, proto, action, statType); }
         else if (getter == cSerpUISpawnActionFloat) { value = kbProtoUnitGetActionStatFloat(player, proto, action, statType); }
         else if (getter == cSerpUISpawnActionInt) { value = kbProtoUnitGetActionStatInt(player, proto, action, statType); }
         else if (getter == cSerpUISpawnRange) { value = kbProtoUnitGetActionMaximumRange(player, proto, action, statType); }
         else { value = kbPlayerGetProtoStatFloat(player, proto, statType); }
         if (getter == cSerpUISpawnArmor)
         {
            if (value != -1.0)
            {
               value = value * 100.0;
               received = true;
            }
         }
         else
         {
            received = value >= 0.0;
         }
      }
      string suffix = "";
      if (received == false)
      {
         value = serpUILiveSpawnBase[stat];
         suffix = serpUITextBaseSuffix;
      }
      string number = "";
      if (getter == cSerpUISpawnArmor) { number = serpUILiveArmorNumber(value); }
      else { number = serpUILiveSpawnNumber(value); }
      details = details + prefix + number + serpUILiveSpawnUnit[stat] + suffix;
   }
   int tailID = serpUILiveSpawnTail[line];
   if (tailID >= 0)
   {
      details = details + kbProtoUnitGetLongRollover(player, tailID);
   }
   return(details);
}

void serpUILivePublishPrompt(string id = "", float x = 0.0, float y = 0.0, float z = 0.0, string text = "")
{
   // Keep the ID in the collection. SerpUI's layouts ignore the inactive position.
   if (text == "")
   {
      trWorldSpacePromptArea(id, vector(x, y, z - 1000.0), "SerpUI.Inactive", vector(0, 0, 0), false);
      return;
   }
   trWorldSpacePromptArea(id, vector(x, y, z), text, vector(0, 0, 0), false);
}

string serpUILivePackStat(int style = 0, string text = "")
{
   return("" + style + cSerpUIStatSeparator + "\n- " + cSerpUIStatSeparator + text + cSerpUIStatSeparator);
}

void serpUILiveWriteTile(string key = "", int tile = 0, float x = 0.0, int y = 0, int style = 0, string text = "", int cacheStart = 0, int cacheSize = 0, bool force = false)
{
   if (tile < cacheSize)
   {
      int cell = cacheStart + tile;
      if (force == false && serpUILiveTileText[cell] == text && serpUILiveTileY[cell] == y && serpUILiveTileStyle[cell] == style)
      {
         return;
      }
      serpUILiveTileText[cell] = text;
      serpUILiveTileY[cell] = y;
      serpUILiveTileStyle[cell] = style;
   }
   serpUILivePublishPrompt(key + ".Tile." + tile, x, y, cSerpUIStatMarkerZ + style, text);
}

// Keep the legacy text prompt for the native fallback and publish individually
// positioned tiles for the custom popup. X identifies the slot, Y separates
// the main notes from the detail lines, and the tile's Z selects its icon.
string serpUILiveUnpackStats(string packed = "", string key = "", float x = 0.0, int y = 0, int firstTile = 0, int cacheStart = 0, int cacheSize = 0, bool force = false, int mainSlot = -1)
{
   string fallback = "";
   int tile = 0;
   int cursor = 0;
   int length = xsStringLength(packed);
   while (cursor < length)
   {
      int styleEnd = xsStringFindFirst(packed, cSerpUIStatSeparator, cursor, true);
      if (styleEnd <= cursor) { break; }
      int separatorStart = styleEnd + 3;
      int separatorEnd = xsStringFindFirst(packed, cSerpUIStatSeparator, separatorStart, true);
      if (separatorEnd < separatorStart) { break; }
      int valueStart = separatorEnd + 3;
      int valueEnd = xsStringFindFirst(packed, cSerpUIStatSeparator, valueStart, true);
      if (valueEnd <= valueStart) { break; }
      int style = xsStringToInt(xsStringSubstring(packed, cursor, styleEnd - 1));
      string separator = "";
      if (separatorEnd > separatorStart)
      {
         separator = xsStringSubstring(packed, separatorStart, separatorEnd - 1);
      }
      if (fallback == "" && separator == "\n- ") { separator = "- "; }
      string value = xsStringSubstring(packed, valueStart, valueEnd - 1);
      fallback = fallback + separator + serpUILiveStatIcons[style] + value;
      if (key != "")
      {
         serpUILiveWriteTile(key, firstTile + tile, x, y, style, value, cacheStart, cacheSize, force);
      }
      tile++;
      cursor = valueEnd + 3;
   }
   if (mainSlot >= 0)
   {
      for (int stale = tile; stale < serpUILiveMainTileCount[mainSlot]; stale++)
      {
         serpUILiveWriteTile(key, stale, x, y, 0, "", cacheStart, cacheSize);
      }
      serpUILiveMainTileCount[mainSlot] = tile;
   }
   return(fallback);
}

int serpUILiveCardPromptCell(int slot = -1, int row = 0, int kind = 1, int line = 0)
{
   int promptCount = cSerpUILiveSpawnSinglePrompts + cSerpUILiveMaxSpawnLines;
   int field = 0;
   if (kind == 2) { field = cSerpUILiveSpawnSinglePrompts + line; }
   else if (kind >= 3) { field = kind - 2; }
   return((slot * cSerpUILiveMaxSpawnCards + row) * promptCount + field);
}

void serpUILiveWriteCardPrompt(string id = "", float x = 0.0, float z = 0.0, int slot = -1, int row = 0, int kind = 1, string text = "", bool force = false, int line = 0)
{
   int cell = serpUILiveCardPromptCell(slot, row, kind, line);
   string oldText = serpUILiveCardPromptText[cell];
   if (oldText == text && (text == "" || force == false))
   {
      return;
   }
   string key = id + ".Card." + row + "." + kind;
   int y = row * 10 + kind;
   if (kind == 2)
   {
      key = key + "." + line;
      y = cSerpUIStatDetailY + y + line * cSerpUIStatDetailLineStride;
      serpUILivePublishPrompt(key, x, y, z, serpUILiveUnpackStats(text));
   }
   else
   {
      serpUILivePublishPrompt(key, x, y, z, text);
   }
   serpUILiveCardPromptText[cell] = text;
}

// Keep a single ordered ID sequence per detail card. Shorter content retires
// the unused tail when a page or age changes, without creating placeholder rows.
void serpUILiveWriteCardTiles(string id = "", float x = 0.0, int slot = -1, int row = 0, int firstLine = 0, int lineCount = 0, bool force = false)
{
   string key = id + ".Card." + row;
   int cell = slot * cSerpUILiveMaxSpawnCards + row;
   int cacheStart = serpUILiveMainTileCacheCells + cell * serpUILiveDetailTileCacheSize;
   int tile = 0;
   int firstY = cSerpUIStatDetailY + cSerpUIStatDetailTileOffset + row * 10 + 2;
   for (int line = 0; line < lineCount; line++)
   {
      int y = firstY + line * cSerpUIStatDetailLineStride;
      if (line > 0)
      {
         serpUILiveWriteTile(key, tile, x, y, 0, "SerpUI.StatBreak", cacheStart, serpUILiveDetailTileCacheSize, force);
         tile++;
      }
      string packed = serpUILiveCardPromptText[serpUILiveCardPromptCell(slot, row, 2, line)];
      serpUILiveUnpackStats(packed, key, x, y, tile, cacheStart, serpUILiveDetailTileCacheSize, force);
      tile = tile + serpUILiveSpawnLineTileCount[firstLine + line];
   }
   for (int stale = tile; stale < serpUILiveCardTileCount[cell]; stale++)
   {
      serpUILiveWriteTile(key, stale, x, firstY, 0, "", cacheStart, serpUILiveDetailTileCacheSize);
   }
   serpUILiveCardTileCount[cell] = tile;
}

void serpUILiveShowSpawnCards(string id = "", float x = 0.0, float z = 0.0, int player = -1, int power = -1, int slot = -1, bool force = false)
{
   int shown = 0;
   if (power >= 0)
   {
      int start = serpUILivePowerCardStart[power];
      int stop = serpUILivePowerCardStart[power + 1];
      int playerAge = kbPlayerGetAge(player);
      int latestAge = -1;
      for (int card = start; card < stop; card++)
      {
         int age = serpUILiveSpawnAge[card];
         if (age <= playerAge && age > latestAge)
         {
            latestAge = age;
         }
      }
      for (int card = start; card < stop; card++)
      {
         int age = serpUILiveSpawnAge[card];
         if (age >= 0 && age != latestAge)
         {
            continue;
         }
         int summaryID = serpUILiveSpawnSummary[card];
         if (summaryID < 0)
         {
            continue;
         }
         string summary = kbProtoUnitGetLongRollover(player, summaryID);
         if (summary == "")
         {
            continue;
         }

         string description = "";
         int descriptionID = serpUILiveSpawnDescription[card];
         if (descriptionID >= 0)
         {
            description = kbProtoUnitGetLongRollover(player, descriptionID);
         }

         // Hidden siblings use the same slot and row encoded in Y. 1 = row,
         // 2 = stats, 3 = direct portrait URI, 4 = stock description.
         serpUILiveWriteCardPrompt(id, x, z, slot, shown, 1, summary, force);
         int line = 0;
         bool refreshTiles = force;
         int firstLine = serpUILiveSpawnLineStart[card];
         int lineStop = serpUILiveSpawnLineStart[card + 1];
         for (int detail = firstLine; detail < lineStop; detail++)
         {
            string packed = serpUILiveResolveSpawnLine(player, detail);
            if (packed != serpUILiveCardPromptText[serpUILiveCardPromptCell(slot, shown, 2, line)]) { refreshTiles = true; }
            serpUILiveWriteCardPrompt(id, x, z, slot, shown, 2, packed, force, line);
            line++;
         }
         for (int staleLine = line; staleLine < cSerpUILiveMaxSpawnLines; staleLine++)
         {
            if (serpUILiveCardPromptText[serpUILiveCardPromptCell(slot, shown, 2, staleLine)] != "") { refreshTiles = true; }
            serpUILiveWriteCardPrompt(id, x, z, slot, shown, 2, "", false, staleLine);
         }
         if (refreshTiles) { serpUILiveWriteCardTiles(id, x, slot, shown, firstLine, line, force); }
         serpUILiveWriteCardPrompt(id, x, z, slot, shown, 3, serpUILiveSpawnPortrait[card], force);
         serpUILiveWriteCardPrompt(id, x, z, slot, shown, 4, description, force);
         shown++;
      }
   }
   for (int old = shown; old < serpUILiveVisibleCardCount[slot]; old++)
   {
      serpUILiveWriteCardTiles(id, x, slot, old);
      serpUILiveWriteCardPrompt(id, x, z, slot, old, 1);
      serpUILiveWriteCardPrompt(id, x, z, slot, old, 3);
      serpUILiveWriteCardPrompt(id, x, z, slot, old, 4);
      for (int oldLine = 0; oldLine < cSerpUILiveMaxSpawnLines; oldLine++)
      {
         serpUILiveWriteCardPrompt(id, x, z, slot, old, 2, "", false, oldLine);
      }
   }
   serpUILiveVisibleCardCount[slot] = shown;
}

string serpUILiveReadDetails(int player = -1, int powerID = -1, int power = -1, int cell = -1)
{
   string tooltip = "";
   for (int damage = 0; damage < cSerpUILiveDamageCount; damage++)
   {
      int damageCell = power * cSerpUILiveDamageCount + damage;
      float amount = serpUILiveBaseDamage[damageCell];
      if (amount < 0.0)
      {
         continue;
      }

      int protoID = serpUILiveDamageProto[power];
      if (protoID >= 0)
      {
         int damageType = serpUILiveDamageTypes[damage];
         float liveDamage = kbProtoUnitGetActionDamageForType(player, protoID, "HandAttack", damageType);
         if (liveDamage >= 0.0)
         {
            tooltip = tooltip + serpUILivePackStat(serpUILiveDamageStyles[damage], serpUILiveDamageLabels[damage] + ": " + serpUILiveNumber(liveDamage));
            continue;
         }
      }
      tooltip = tooltip + serpUILivePackStat(serpUILiveDamageStyles[damage], serpUILiveDamageLabels[damage] + ": " + serpUILiveNumber(amount) + serpUITextBaseSuffix);
   }

   float baseRadius = serpUILiveBaseRadius[power];
   if (baseRadius > 0.0)
   {
      float radius = kbGodPowerGetRadius(powerID, player);
      if (radius > 0.0)
      {
         tooltip = tooltip + serpUILivePackStat(cSerpUIStatRadius, serpUITextRadius + ": " + serpUILiveNumber(radius) + " m");
      }
      else
      {
         tooltip = tooltip + serpUILivePackStat(cSerpUIStatRadius, serpUITextRadius + ": " + serpUILiveNumber(baseRadius) + " m" + serpUITextBaseSuffix);
      }
   }

   int observed = -1;
   if (cell >= 0)
   {
      observed = serpUILiveDuration[cell];
   }
   if (observed > 0)
   {
      tooltip = tooltip + serpUILivePackStat(cSerpUIStatObserved, serpUITextObserved + ": " + observed + " ms");
   }
   else if (serpUILiveBaseDuration[power] > 0.0 && serpUILiveHasPhases[power] == 0)
   {
      tooltip = tooltip + serpUILivePackStat(cSerpUIStatConfigured, serpUITextConfigured + ": " + serpUILiveNumber(serpUILiveBaseDuration[power]) + " s" + serpUITextBaseSuffix);
   }

   float recastCost = kbGodPowerGetDataCost(powerID, player);
   string recastSuffix = "";
   if (recastCost < 0.0)
   {
      recastCost = serpUILiveBaseCost[power];
      recastSuffix = serpUITextBaseSuffix;
   }
   if (recastCost >= 0.0)
   {
      tooltip = tooltip + serpUILivePackStat(cSerpUIStatRecast, serpUITextRecast + ": " + serpUILiveNumber(recastCost) + serpUITextFavor + recastSuffix);
   }

   // Keep the live readings separately for the save-based acceptance check.
   if (cell >= 0)
   {
      serpUILivePublished[cell] = serpUILiveUnpackStats(tooltip);
   }
   int textProto = serpUILiveTextProto[power];
   if (textProto >= 0)
   {
      string details = kbProtoUnitGetLongRollover(player, textProto);
      if (details != "")
      {
         tooltip = tooltip + details;
      }
   }
   return(tooltip);
}

void serpUILiveShowSlot(int slot = 0, string text = "", int player = -1, int power = -1, bool force = false)
{
   string id = "SerpUI.GodPowerSlot." + slot;
   float markerX = cSerpUILivePromptSlotX - slot;
   if (serpUILiveSlotPromptText[slot] != text || (force && text != ""))
   {
      string fallback = serpUILiveUnpackStats(text, id, markerX, cSerpUIStatMainY + 1, 0, slot * cSerpUIMainTileCacheSize, cSerpUIMainTileCacheSize, force, slot);
      serpUILivePublishPrompt(id, markerX, cSerpUIStatMainY, cSerpUILivePromptMarkerZ, fallback);
      serpUILiveSlotPromptText[slot] = text;
   }
   serpUILiveShowSpawnCards(id, markerX, cSerpUILivePromptMarkerZ, player, power, slot, force);
}

rule serpUILiveRefresh
active
highFrequency
{
   if (serpUILiveInitialized == false)
   {
      serpUILiveInit();
   }
   int now = xsGetTimeMS();
   if (now < serpUILiveNextSample)
   {
      return;
   }
   serpUILiveNextSample = now + 100;

   bool publish = now >= serpUILiveNextPublish;
   if (publish)
   {
      serpUILiveNextPublish = now + 1000;
   }
   // Periodically rebuild active prompts that may be missing after loading a save.
   int promptEpoch = now / cSerpUIPromptRefreshInterval;
   bool refreshPrompts = (publish && promptEpoch != serpUILivePromptEpoch);
   if (refreshPrompts)
   {
      serpUILivePromptEpoch = promptEpoch;
   }
   int localPlayer = trCurrentPlayer();
   for (int player = 1; player <= cNumberPlayers; player++)
   {
      if (kbPlayerIsHuman(player) == false)
      {
         continue;
      }
      for (int slot = 0; slot < cSerpUILiveSlotCount; slot++)
      {
         int powerID = kbGodPowerGetIDInSlot(slot, player);
         int slotCell = player * cSerpUILiveSlotCount + slot;
         int previous = serpUILiveSlotPowers[slotCell];
         int cell = serpUILiveCell(player, powerID);
         bool changed = previous != powerID;
         if (changed)
         {
            serpUILiveSlotPowers[slotCell] = powerID;
            int previousCell = serpUILiveCell(player, previous);
            if (previousCell >= 0 && serpUILiveOwnsPower(player, previous) == false)
            {
               serpUILiveStarted[previousCell] = -1;
               serpUILiveDuration[previousCell] = -1;
               serpUILivePublished[previousCell] = "";
            }
            if (cell >= 0)
            {
               serpUILivePublished[cell] = "";
            }
         }
         if (cell < 0)
         {
            if (player == localPlayer && (changed || publish))
            {
               serpUILiveShowSlot(slot);
            }
            continue;
         }
         int power = serpUILiveIndexByID[powerID];
         if (serpUILiveBaseDuration[power] > 0.0)
         {
            serpUILiveSampleDuration(player, powerID, cell, now);
         }
         if (publish || changed)
         {
            string details = serpUILiveReadDetails(player, powerID, power, cell);
            if (player == localPlayer)
            {
               serpUILiveShowSlot(slot, details, player, power, refreshPrompts);
            }
         }
      }
   }
}

# Arbeitsanweisungen für Age of Mythology: Retold

## Einstieg und Arbeitsweise

- Zeilenenden in Textdateien immer als CRLF speichern. LF nur verwenden,
  wenn das Dateiformat oder ein Werkzeug es zwingend erfordert.
- Unteragenten sind für Chats in diesem Projekt ausdrücklich erlaubt und sollen
  nach eigenem Ermessen eingesetzt werden, wenn dies für die Aufgabe sinnvoll ist.
- Zuerst [Documentation/README.md](Documentation/README.md) lesen. Für Datenmods
  zusätzlich [Gameplay Data](Documentation/Gameplay_Data.md), für XS, Karten, KI
  oder Trigger [XS and Scenarios](Documentation/XS_and_Scenarios.md), für Modelle,
  UI oder Audio [Assets and Editor](Documentation/Assets_and_Editor.md) lesen.
- Die installierte Steam-Version, den Snapshot und vorhandene Änderungen prüfen,
  bevor Spielfelder, IDs, Skriptsignaturen oder Modverhalten vorausgesetzt werden.
  Die Pfade und den Aktualisierungsablauf enthält [Local Snapshot](Documentation/Local_Snapshot.md).
- Unterstützte Daten-, Skript-, Editor- und Asset-Schnittstellen zuerst untersuchen.
  Für eine konkrete offene Frage zuerst offizielle Handbücher und Patchnotes,
  aktuelle Daten oder Skripte sowie vorhandene Mods heranziehen. Community-Berichte
  und ältere Builds mit Herkunft und Gültigkeitsbereich einordnen. Native Analyse
  nur als gesonderte Untersuchung einer Frage, die damit offen bleibt.
- Lokale Werkzeuge für statische native Analyse liegen unter
  `D:\CDesktopLink\Portable\Native`. Ghidra 12.1.3 liegt in
  `ghidra-12.1.3\ghidra_12.1.3_PUBLIC` und bietet
  `ghidraRun.bat` und `support\analyzeHeadless.bat`. Das passende Java liegt
  in `temurin-jdk-21.0.12.1+1\jdk-21.0.12.1+1`. Cutter 2.4.1 und seine
  Rizin-CLI (`rizin.exe`, `rz-bin.exe`) liegen in
  `Cutter-v2.4.1-Windows-x86_64\Cutter-v2.4.1-Windows-x86_64`.
- Datendateien nur additiv ändern, wenn das jeweilige Format und der betroffene
  Knoten es unterstützen. Interne Namen für neue Inhalte eindeutig wählen und
  unnötige Überschneidungen mit anderen Mods vermeiden. Feste IDs aus älteren
  Konstantenlisten vor der Verwendung gegen den aktuellen Kontext prüfen.
- Modarbeit findet in ihrem eigenen Modordner statt. Bestehende lokale Änderungen,
  andere Mods und die Steam-Installation bei Analyse und Tests erhalten. Die
  Spieldatenextrakte und mitgelieferten Handbücher bleiben lokale Referenzen.
- Neue lokale Mods als echte Paketordner unter
  `%USERPROFILE%\Games\Age of Mythology Retold\<SteamID>\mods\local\<Modname>`
  anlegen. Für Git-verwaltete Mods im Workspace eine gleichnamige Windows-Junction
  auf diesen Ordner erstellen (`<Workspace>\<Modname>` → `mods\local\<Modname>`). Retold
  soll unter `mods\local` den echten Paketordner vorfinden. Im Spielprofil
  keine Junction zum Workspace anlegen. Retold hat so eingebundene Pakete
  beim Start trotz `Enabled: false` reaktiviert.
  [Kontrolltest](AutomatisierungTest.md#if-retold-re-enables-an-excluded-local-package)

## Prüfen und dokumentieren

- Für automatisierte Spieltests und das Setzen aktiver Mods zuerst
  [AutomatisierungTest.md](AutomatisierungTest.md#prepare-a-test-without-moving-installed-mods)
  lesen. `mods`, `mods\local` und vorhandene Paketordner bei Tests an ihrem
  Platz lassen. Für neue Testpakete eigene physische Ordner mit eindeutigen
  Namen daneben anlegen. Für die Modauswahl nur `myth-mod-status.json` sichern.
  Bei geschlossenem Retold fehlende Testpaket-Einträge vorab anlegen und
  die aktive Auswahl vor dem Start setzen. Im frischen `MythLog.txt` die
  wirksame Liste prüfen, nach Spielende die Statusdatei bytegenau wiederherstellen
  und nur die eigens für den Lauf angelegten temporären Testpakete entfernen.
  Das lokale Steam-Profil während eines Laufs exklusiv verwenden und weitere
  temporäre Profiländerungen nach Spielende bytegenau zurücksetzen.
  Für globale Maus- oder Tastatureingaben
  vorher die ausdrückliche Freigabe des Nutzers einholen.
- Nach Datenänderungen XML und Referenzen statisch prüfen. Für einen Spieltest
  zunächst im lokalen Profil isoliert testen, relevante Logs und bei additiven
  Änderungen die zusammengeführten Daten prüfen. Mehrspieler, Editor, DLC und
  gespeicherte Partien gezielt prüfen, wenn die Änderung sie betrifft.
- In der englischen Dokumentation gesicherte Erkenntnisse mit Build, genauer
  Quelle und Prüfstatus ergänzen. Statische Prüfung, dokumentierte Absicht,
  historischer Versuch und beobachtetes Spielverhalten getrennt ausweisen.
- Beim Refresh nur die betroffenen Quellen neu erfassen und den geprüften
  Extrakt mit dem neuen Stand ersetzen. Bei Fehlern den vorherigen Stand
  behalten und die Abweichung dokumentieren. Commits und Veröffentlichung nur
  auf ausdrücklichen Auftrag.

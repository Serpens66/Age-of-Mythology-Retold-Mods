# Local snapshot and refresh

Snapshot verified on **2026-12-03**. The Steam manifest for app 1934680 reported
build **26901076** and `AoMRT_s.exe` reported product version **100.19.18883.0**.
[Official Retold 19.18883 notes](https://www.ageofempires.com/news/age-of-mythology-retold-update-19-18883/)

## Local roots

- **Steam installation**: `E:\ProgrammeE\Steam\steamapps\common\Age of Mythology Retold`.
  Shipped manuals are under `BANG_Documentation`.
- **Modding directory**: `D:\CDesktopLink\Unterlagen\Mods\Age of Mythology Retold`.
  It contains `game_current`, `doxygen_retail`, `doxygen_old_aber_mehr`,
  previous `game_ab*` data snapshots, `mods/test`, and `tools`.
- **Player profile**: `%USERPROFILE%\Games\Age of Mythology Retold\<SteamID>`.
  Use the profile for the current account and launch mode. See [Mod workflow](Mod_Workflow.md).

| Installed input | Bytes | SHA-256 |
| --- | ---: | --- |
| `game/data/Data.bar` | 188,598,157 | `f623f8805aa0685fcdc5bb0994bdb84611c50e2dec94f0195cc69f326ff086d4` |
| `game/ui/UI.bar` | 7,584,009 | `bc512cf7cc7a43708a6eaa8023cfa278f246c09c7eec68b6ac15776fa8b09d81` |
| `doxygen_retail.7z` | 342,987 | `2e77136b6b4ee4def98e0606fdd36ee6c912d93570de20f31747ee049eb2c7af` |

CryBar CLI **1.3.20** listed all 64 BARs and exported the full Data archive.
The checked `game_current/game/data/` tree contains **1,839 decompressed
archive entries and 327 readable XMB companions**. The converted `proto.xml`,
`techtree.xml` and `simdata.xml` parse with roots `proto`, `techtree` and
`simdatabase`. The Doxygen extract contains **51 files**, including
`index.html`. The install and both extracts are local sources outside Git.

## Refresh after a Steam update

1. Read the product version and the Steam build ID. Hash the installed Data.bar
   and Doxygen archive. Compare the hashes with the last successful snapshot.
2. If Data.bar changed, export into an empty stage with
   `crybar bar export <archive> --all --decompress -o <stage>/game/data`.
   CryBar writes paths relative to the output directory, so include the archive
   root `game/data` in the destination. For each exported XMB, use
   `crybar convert xmb-to-xml <input> -o <path-without-.XMB>` to add a readable
   companion. Preserve suffixes such as `.tactics` and `.godpowers` in the
   companion names. Stop if a companion would overwrite an existing member.
3. Compare the resulting paths with `crybar bar list <archive> --json`. Account
   separately for the companions. Parse the entire `proto.xml`, `techtree.xml`
   and `simdata.xml` as XML. Check the archive hash again before promoting the
   verified stage to `game_current`. Replace the previous directory as a unit
   so removed archive entries disappear. Keep the previous directory available
   for rollback until the new one is verified at its destination.
4. If the Doxygen hash changed, list it with `tar -tf <archive>` and extract
   with `tar -xf <archive> -C <empty-stage>`. Verify its file list and
   `index.html`, then replace `doxygen_retail` using the same staged approach.
   Open the new index and refresh the [older/retail comparison](XS_Reference_Differences.md)
   using function and variable summary tables as described there.
5. Re-list every installed BAR when refreshing the build inventory. Record any
   listing errors explicitly. Update this page and the [BAR inventory](BAR_Inventory.md).
   Review the [public release index](https://www.ageofempires.com/news/category/releases?game=aoem)
   and update relevant topic pages for currently usable features.

These checks establish integrity and provenance of the local reference.
Use a separate in-game test for load, merge and runtime behavior.

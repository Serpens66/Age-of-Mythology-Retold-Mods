# Gameplay data and additive mods

Use `game_current/game/data/gameplay/` for the installed base definitions.
The readable companions of `.XMB` files retain the inner filename. For field
semantics, see the shipped [Extended Core Data Guide](Sources.md#shipped-sources).
The archive and local mods establish paths, existing records and example syntax.

## Follow the data references

| Change | Inspect first | Follow next |
| --- | --- | --- |
| Unit, building, stats or unit group | `proto.xml`, `abstract_unit_types.xml`, `unit_type_data.xml` | ProtoAction names, `tactics/`, placement rules, asset and string IDs |
| Tech, unlock, relic or age progression | `techtree.xml`, `tech_types.xml`, `ages.xml` | Prerequisites, target kind, effect subtype, relativity and target unit or tech |
| Major god or culture | `major_gods.xml`, `minor_gods.xml`, `cultures.xml` | Age technologies, compendium and animations keyed by god or culture |
| Ability or god power | `powers.xml`, `abilities/abilities.xml` | Included `.abilities` or `.godpowers`, visible ability assignments, actions and targeting |
| Unit command or formation | `proto_unit_commands.xml`, `battle.xml` | Unit command references, UI, input context and hotkeys |
| Model or animation | ProtoUnit `animfile`, `simdata.xml` | AnimXML and referenced models, visual and synchronized animation data |

For example, the current `Hoplite` unit uses `handattack.tactics` and an
AnimXML under `greek/units/infantry/hoplite/`. It resolves its name through
`STR_UNIT_HOPLITE_NAME`. Its technology or availability may be defined
separately in `techtree.xml`. Placement rules have their own shipped reference,
and the repository's [Place Tower On Wall](<../Place Tower On Wall/game/data/gameplay/proto_mods.xml>)
shows a `placementfile` removal plus unit type and placement changes.

## Choose the additive entry point

Copy the directory shape under the mod root. The table lists entry points with
an official source or a concrete authored example. Use the filename and root
for that format, including exceptions to the usual suffix convention.

| Base | Mod file | Root or evidence |
| --- | --- | --- |
| `proto.xml` | `proto_mods.xml` | `protomods`. Local wall example above. |
| `techtree.xml` | `techtree_mods.xml` | `techtreemods`. [Passive Favor](<../Passive Favor (up to 60 per minute)/game/data/gameplay/techtree_mods.xml>) shows additional tech and effect records. |
| `proto_unit_commands.xml` | `proto_unit_command_mods.xml` | `protounitcommandsmods`. The additive filename uses singular `command`. [No Formation](<../No Formation/game/data/gameplay/proto_unit_command_mods.xml>) |
| `powers.xml` | `powers_mods.xml` | `powersmod` in the local Wandler experiment. Use its plural filename despite the singular filename in one section of the CryBar guide. |
| `abilities/abilities.xml` | `abilities/abilities_mods.xml` | `abilitiesmods`. Local Wandler experiment below. |
| `major_gods.xml` | `major_gods_mods.xml` | `civsmods` in the CryBar guide. Adding Major God IDs is officially supported. |
| `cultures.xml` | `culture_mods.xml` | Singular mod filename in the official notes. Use the installed structure and confirm the merge. |
| `simdata.xml` | `simdata_mods.xml` | `simdatabasemods` in the [WarHeroes example](<../WIP test/Unit - WarHeroes/game/data/gameplay/simdata_mods.xml>). Official additive support. |
| `strings/<language>/string_table.txt` | `strings/<language>/stringmods.txt` | Text records with `ID = "STR_MY_MOD_KEY" ; Str = "My text"`. The directory is under `game/data/`. |

[Current CryBar guide](https://github.com/CryShana/CryBarEditor/blob/main/Documentation/Modding.md) ·
[Additive God and Culture IDs](https://www.ageofempires.com/?p=136228) ·
[Additive SimData](https://www.ageofempires.com/news/age-of-mythology-retold-update-18-49472/)

The installed `powers.xml` includes both definition types from
`gameplay/god_powers/` and `gameplay/abilities/`. Add unique files and add their
`include` entries through `powers_mods.xml` when using that pattern. Then wire
the relevant tech, unit action or ability assignment. The Wandler test mod has
both pieces. Its comments about targeting and the number of visible abilities
are reports from earlier experiments. Re-test them for the relevant unit and
UI layout. Similarly, follow a ProtoUnit's `tactics` reference to a uniquely
named file when introducing new tactics. When overriding an existing
`.godpowers`, `.abilities` or `.tactics` resource, preserve its exact logical
name and verify which form the loader accepts. CryBar's guide shows repacking
the `.godpowers.XMB` override. A readable export is a reference copy.

[Wandler power includes](<../WIP test/Unit - Wandler/game/data/gameplay/powers_mods.xml>) ·
[Wandler ability assignments](<../WIP test/Unit - Wandler/game/data/gameplay/abilities/abilities_mods.xml>)

## Action targeting and hit effects

The official 19.18883 notes and shipped Extended Core Data Guide document
these fields. Test the action and its manual cast separately when changing
target eligibility.

| Field | Current behavior | PDF page |
| --- | --- | --- |
| `WorkOnNeverMoveableUnits` | ProtoAction flag enabled by default. Clear it to exclude ProtoUnits with `Immoveable` unless they have `MoveableWhenTransformed`. | 44 |
| `onlyIfEverMoveable` | Set on `Placement` with the `Unit` placement type to apply the same restriction to manual targeting. Pair it with clearing the action flag. | 117 |
| `OnHitEffect` `proto` | Names a ProtoUnit for `Reincarnation`, `Mutate`, `MutateGaia`, `Attach`, `Spawn`, `Root` and `InstantKillablePercentChance`. | 35 |
| `MutateGaia` | Transforms the target into the specified ProtoUnit and transfers it to Nature. Use this spelling for new content. `MutateNature` is still accepted as a compatibility alias in ProtoAction definitions. | 51 |
| `ProgFreezeSpeed` | Progressively reduces movement speed by `rate` and applies `freezeDuration` at zero speed. `ProgFreeze` resolves to the same OnHitEffect type. | 35, 51 |
| `ModifyRamp` | Interpolates a modifier from `init` to `final` over the effect's duration. Like `Modify`, it supports `stack` so multiple applications can coexist. | 36 |
| `CameraShake` | Supports `duration`, `strength` and `range`. The `TempUnit` power type supports it at startup, as used by Volcano and Pillar of Tlalocan. | 119 and release notes |

`DelayedTransform` can run on an immovable unit without trying to move
it to a new location. `Pull` respects immovability. The stock Siren
excludes permanently immovable targets, with a specific exception for
Chaneque in Idol form, which is stunned during Lure. The manual cast in
`abilities/greek.abilities` uses `<placement enemy="" onlyifevermoveable="">Unit</placement>`.
The Siren's `Lure` action in `proto.xml` sets
`<workonnevermoveableunits>0</workonnevermoveableunits>`. In the same file,
Lampades' `TransfigurationAttack` uses `MutateGaia` with `proto="Chicken"`.
When authoring an exception, verify both auto-targeting and a manual cast.
[Extended Core Data Guide](Sources.md#shipped-sources) ·
[Official 19.18883 notes](https://www.ageofempires.com/news/age-of-mythology-retold-update-19-18883/)

## Small first test

To exercise the ProtoUnit loader, put this in
`<ModName>/game/data/gameplay/proto_mods.xml` and enable the mod alone. On
19.18883 the base `House` has a `buildlimit` value of 16. Check that the fresh
merged ProtoUnit has the changed limit and that the intended culture's in-game
house placement reflects it. This patch is an authored test recipe.

```xml
<protomods>
  <unit name="House">
    <buildlimit mergeMode="replace">32</buildlimit>
  </unit>
</protomods>
```

## Merge matching evidence

Serp's merged CryBar contribution from October 2024 reports several distinct
matching behaviors. Treat the experiments as format-specific leads and
inspect the merged records on the current build before relying on them.
[Original PR change](https://github.com/CryShana/CryBarEditor/pull/10/changes/bda96850637c146a21bda611cb8a2c83fdc3ece7)

| Case | Use and evidence |
| --- | --- |
| Appending a TechTree effect | Use explicit `mergeMode="add"` when adding an effect. A default modification can match an existing effect with identical outer attributes even if the nested target differs. In the installed tree, `MythicAgeHera` has an `Enable` effect for `Medusa`. Check that the original and added effects both survive. |
| Removing a flag by value | The PR reports that `<flag mergeMode="remove">NotSelectable</flag>` matched the value of a repeated tag. Verify this for the target node and that its other flags are unchanged. |
| Removing then adding a relic effect | `RelicAnkhofRa` has one `Data` / `ResourceTrickleRate` / `Favor` / `Absolute` effect, with amount **0.06** in 19.18883. Serp reported success omitting the numeric amount in a unique match. If using that approach, verify uniqueness in the current base and confirm that exactly one intended effect remains after the remove/add pair. |
| Selecting a repeated `protoaction` | The installed `VillagerEgyptian` has multiple actions including `RangedAttack`. The PR reports that putting the target action's nested `name` in the patch selected it and let the mod change `maxrange`. Confirm the merged action and surrounding actions. |
| Selecting a repeated `civ` | The PR observed an edit hitting the first `civ` instead of the intended sibling. Test a minimal patch against a non-first record before relying on nested matching. The official ability to add Major God IDs in newer builds addresses a different operation. |
| Inferring support from debug output | The PR used the data dump as a discovery aid. Confirm an additive filename through documentation or a minimal game test. Missing dump output does not establish that the format is override-only. |

The CryBar guide describes `modify`, `replace`, `remove` and `add`. Its examples
are a starting point. The exact matcher, behavior on ambiguous matches, number
of attributes that can be omitted, and whether a given `replace` changes
attributes are open per loader and record type. For a regression test, compare
the baseline, the mod in isolation and the mod with any overlapping package.
Check both the intended record and unrelated siblings. [Diagnostics](Mod_Workflow.md#verify-a-change)

The public notes also describe support for modded compendium history text and
matching of `learning_material_mods.xml` categories by name and topics by value.
New Major God or Culture IDs can become save and scenario dependencies. Verify
load with the original set of mods when testing that feature.
[Official 19.16313 modding notes](https://www.ageofempires.com/?p=136228)

## Choose Any GodPower targeting

Each age groups the four Greek powers, including the stock Demeter path, in
one column on the first statue page. The three stock Aztec powers fill the
first column on the second page above Delete.
The base target and effect records were checked on Steam build **26901076**.
The sources below are under `game_current/game/data/gameplay/`. Grant costs
and cooldowns come from the original age technologies in `techtree.xml` and
the referenced power definitions. The menu routes and shared selection lock
were checked statically. Casting and menu rendering still require a game test.
[Mod technology definitions](<../Choose Any GodPower/game/data/gameplay/techtree_mods.xml>)

| Power | Target and effect checked in the stock data |
| --- | --- |
| Wither | Directional ground placement. Withers eligible vegetation and farms, including regular farms and Shennong's farms through `LogicalTypeWitherable`. |
| Arcadian Meadow | Land area. Units and buildings inside the meadow temporarily cannot attack. |
| Communal Hearth | Land placement. The spawned hearth boosts `AbstractVillager` gather rates and can convert enemy units from `LogicalTypeValidTraitorTarget`. |
| Underworld Invasion | A fully built own Town Center or Citadel Center. Sacrifices centers to resurrect eligible fallen soldiers. `LogicalTypeValidEidolon` covers units from all seven cultures, including the Naginata Rider. The stock placement tooltip estimates the number of Eidolons. |
| Blood Pact | A valid friendly unit. Boosts the target and sacrifices it when the effect ends. `LogicalTypeValidBloodPactTarget` includes villagers from all seven cultures. |
| Obsidian Mirror | An allied or enemy unit or building owned by another player. Copies that player's first power slot under the stock replacement rules. A copied ground-targeted power such as Kusanagi can be cast while hovering a unit. |
| Tailwind | Area around the cast location. Speeds up allied units. |
| Lullaby | Area containing enemy military units. Puts eligible units to sleep with the stock divine immunity and resource exclusions. |
| Agave Bloom | Ground placement. Creates a healing agave that villagers from all seven cultures can gather as `WildCrops`. |
| Infestation | Ground placement. Creates an Infested Den whose tactics produce scorpions. |
| Purge | An eligible enemy military unit. Removes nearby enemies of the same type up to the stock resource-value limit. The target types include heroes, upgraded soldiers, myth units other than Titans, and several ship classes. |
| Earth Monster | Area around the cast location. Strikes military units and swallows eligible enemies. Flying and divinely immune units are excluded. |
| Starfall | Land area. Bombards eligible enemy units and buildings and spawns Tzitzimitl. The placement reference to Tzitzimitl supplies the spawned unit's placement rules. |
| Volcano | Land placement. Creates a volcano that attacks nearby targets. |
| Pillar of Tlalocan | Land placement. Creates the attacking `MonolithOfTlaloc`, with the stock restriction on overlapping friendly objects. |
| Corrupted Ground | Area around the cast location. Damages eligible enemies other than siege weapons, reincarnates affected casualties and spawns Tlacanexquimilli. |

Source records are `god_powers/greek.godpowers` and
`god_powers/aztec.godpowers`, with supporting entries in `proto.xml`,
`techtree.xml` and `tactics/`. Both `ClassicalAgeMalinalxochitl` and
`ClassicalAgeMalinalxochitlDummy` grant Infestation in the base tree. The mod
uses the same AI-only grant path for both records.

The statue's selection technologies use mod-specific
`STR_SERP_ANYPOWER_TITLE_*` display-name IDs. Each of the 27 shipped languages
has a `stringmods.txt` that combines the localized power name and its culture
name in the title. The original `rollovertextid` still supplies the description
from the game, including description changes under the same ID. Changes to
power or culture names require regenerating their combined titles. The 92
original description references and all 27 title files were checked statically
for the title change.

The statue now exposes its active age/page in eight hidden technologies.
Each page transition sets one marker obtainable and clears the others.
The markers have no independent gameplay effects. SerpUI uses them to
associate the command grid with the actual grant records. The native
research buttons and their rollover IDs remain in Choose Any GodPower.

## Current stock behavior for gameplay overrides

These are authoring dependencies and test cases for 19.18883. The release
notes describe the runtime behavior. The two tree prototypes were checked
in `proto.xml` and `god_powers/chinese.godpowers`. For exact balance values
and complete unit lists, use the installed records and the release notes.

| Area | Behavior to preserve or verify |
| --- | --- |
| Trees and visibility | Vibrant Land creates `TreeMetasequoiaVibrantLand` and `TreeMetasequoiaAutumnVibrantLand`. Include both when patching Metasequoias by name. Opponents discover Vibrant Land and Gaia Forest trees through vision. Gaia Forest's terrain texture can still be visible through fog. Blood overlays on units with `DoppleOnlyWhenDead` require current visibility. Single-target Walking Woods supports Japanese and Aztec trees. |
| Resources and unit commands | The Economic Guild accepts Food, Wood and Gold and offers the livestock and repair-call commands. Granary, Silo, Watermill, Shrine of the Hunt and Ox Cart also offer livestock routing. Villager Priority accounts for recent manual orders, farm capacity, distance and resource depletion. |
| Attack orders | Attack Move searches up to the greater of 20 or the longest attack range in the group. When the original attack target dies as the order is issued, an attack with no subsequent queued action becomes Attack Move at that position. |
| Powers and TechTree | Den Den Drums applies its cast discount to powers acquired after research. Forest Protection ends when the protected building is destroyed or the protected-area limit is exceeded. Sacred Gate and Plenty Vault use `LogicalTypeBuildingsNotWalls` and receive the Signal Fires and Carrier Pigeons LOS effects. Infestation is eligible for the cheat's random power selection through the standard minor-god technology. |
| Unit types, abilities and relics | Nine Cauldrons covers the Amazon Archer and Onmyoji. Bow of Artemis affects Chaneque. Champion Warships affects Junkozosen's Lightning Attack range. Oni auto-use their attack boost against buildings. Kastor (Legend) has Gore and the Charisma passive, and the Gauntlet variants of Kastor, Yan Feifeng, ChiYou and Nuchou use `MajorHero`. ChiYou SPC exposes Fury Smash, and Daktyloi appears as a researched Dock passive. |
| Balance records | Stock walls have 2 LOS. Walls and Sentry Towers have 55% hack armor, herdables have 5 LOS, and villager-form Lykaon costs 2 population. The stock `AmazonArcher` has speed 4.5, LOS 28 and 14 training points. Its `RangedAttack` has range 25, 13 pierce damage, 1.75 divine damage and a 2× multiplier against `Building`. |

[Official 19.18883 notes](https://www.ageofempires.com/news/age-of-mythology-retold-update-19-18883/)

On Steam **26901076**, each tree package was tested as the sole active
mod in a Watering Hole single-player match (seed `12345`). The fresh
merged `proto.xml` contained `NonCollideable` for both Vibrant Land
variants with **Trees dont block anything** and `NonSolid` with
**Trees dont block units**. With **Respawn Resources**, both merged
trees pointed to distinct stump markers that spawn their original
variant. The tests reached the match and verified the merged records.
Pathing, placement, visibility and the full respawn cycle still require
direct gameplay checks.

## Automatic technology effects

The local [Gameplay Tweaks notes](<../WIP test/Gameplay Tweaks Serp/game/data/gameplay/techtree_mods.xml>)
report that an `OBTAINABLE` and `Volatile` startup tech can run for every
player, including the Nature player. Prerequisites such as `typecount` and
effects use the player for whom that instance runs. The notes report that
the map can assign Nature a different civilization, including Hades on
Underworld, so a civilization test alone cannot identify Nature. The
[player-type helper](<../zHelper_Is_Human_AI_Nature/game/data/gameplay/techtree_mods.xml>)
uses separate techs for human, AI and Nature detection. Its Nature check
looks for a helper unit that the prototype assigns to Nature. These
are local observations. The latest XSBridge diagnostic distinguishes
human and AI execution and does not independently retest Nature.

Use an unconditional startup tech to arm separate conditional techs.
[Passive Favor](<../Passive Favor (up to 60 per minute)/game/data/gameplay/techtree_mods.xml>)
uses a delayed `OBTAINABLE` and `Volatile` timer. Its effects make initially
`UNOBTAINABLE` techs obtainable. Those techs check `specificage`, which
acts as a minimum age in the mod's notes. The four favor increments
therefore accumulate as ages become eligible. The notes report that this
worked when enabling the mod for a save, unlike attaching the increments
only to the ordinary age-up techs.

Keep the delay on the arming tech when the condition needs to be sampled
after a wait. The local notes place prerequisite evaluation before the
delay on the same tech. They use `DelayedFirstActivation` and
`initialdelay` for the first wait and `delay` for later activations.
They also report that a directly obtainable tech can check `typecount`
during save loading and crash even with a delay. Keep such checks in the
downstream tech and test fresh games, save loads and advanced-age starts
separately. [Gameplay Tweaks notes](<../WIP test/Gameplay Tweaks Serp/game/data/gameplay/techtree_mods.xml>) ·
[Player-type helper](<../zHelper_Is_Human_AI_Nature/game/data/gameplay/techtree_mods.xml>)

The helper notes report that an active tech can also match a
`<techstatus status="obtainable">` check. The helper uses a separate status tech
that starts unobtainable and is set directly to active when an exact
two-state condition is needed. The Gameplay Tweaks notes also discuss
repeated execution with `MultipleActivation` and cleanup with
`Reversible` or `YPForceUnapply`. The latter two flags affect how a tech
is unapplied. The notes report that reversing a tech does not necessarily
undo a `TechStatus` effect it already sent to a different tech. Check the
actual gameplay effect count before using these flags for one-time actions.
[XSBridge counting probe](XS_and_Scenarios.md#detecting-a-missing-bridge-through-gameplay-data)

## Local experiments to revisit

- **Placement and socket ownership.** The wall experiments distinguish leaving
  the underlying wall, replacing it, and reverting to a socket after
  destruction. Check the placement result, ownership and rebuilding with the
  exact flags used in the new mod.
  [Gameplay Tweaks unit experiments](<../WIP test/Gameplay Tweaks Serp/game/data/gameplay/proto_mods.xml>)
- **Command wiring.** The No Formation mod links `researchTechInSelected`
  commands to tech entries. Local transform experiments tried alternate
  commands and ability paths with mixed results. Verify target ownership,
  single versus multi-selection and the active input context.
  [No Formation commands](<../No Formation/game/data/gameplay/proto_unit_command_mods.xml>)

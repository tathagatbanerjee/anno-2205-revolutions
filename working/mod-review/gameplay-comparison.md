# Gameplay comparison in progress

This guide records findings from a file comparison of the Steam installation with the English Revolutions mod at upstream commit `9e6cc22c428ca3e12a98a04d2ac6d4505d7e5360`. The mod's startup screen was observed in game, but the gameplay findings below have not been tested in game.

The current analysis compares matching assets by GUID and reports changes to their fields. It is incomplete. It does not yet reliably interpret all nested list relationships, defaults, unlocks, units, file-level group changes or localization. Do not treat omitted features as unchanged.

The community Anno modding guide says the highest-numbered archive takes precedence when files are duplicated. The comparison uses the latest matching file in `data0.rda` through `data18.rda`, with the archive recorded in the local machine-readable results. Localized archive priority and the installed game's file index still need independent verification. [Anno modding guide](https://anno-mods.github.io/modding-guide/getting-started/tools-you-need.html)

## Production chains

The new factory definitions contain these inputs and outputs. Names in parentheses are internal identifiers.

| Factory | Inputs | Output | Unlock trigger in configuration |
| --- | --- | --- | --- |
| Organic Food Factory | Rice, water | Organic Food | 200 Temperate Workers globally |
| Health Food Manufactory | Rice, fish | Fine Food | 2,500 Temperate Operators globally |
| Space Nutrition Factory | Organic Food, Moon Crops | Sustenance Packs | 150 Moon Miners globally |
| Thermal Shell Factory | Fusion Power Cells, Flax Fibers | Thermal Shells | 3,000 Arctic Scientists globally |

Factory configuration is in `data/config/mod/earth/neueproduktion/produktion.xml`, and the displayed names above come from `texts_english.xml`. Its internal names include `Sushi Manufaktur` and `Spacefood Fabrik`. Region assignments are referenced in the population build-menu definitions. The thresholds come from `ActionUnlockAsset` entries and their global population-counter conditions in `data/config/game/asset/balancing_unlock_trigger.xml`. Other game prerequisites may apply. The Space Nutrition Factory points to building-description ID `14500082`. Its original text said Moon Ice where the input specifies Moon Crops; the fork corrects the English and German descriptions to Moon Crops, pending in-game verification.

The internal goods identifiers `MoonCrops` and `PlantFibers` map to the English text **Moon Crops** and **Flax Fibers** respectively. Those names come from goods IDs `2001252` and `2001229`.

The Aeroponic Farm (`1000190`), which produces Moon Crops, moves from the baseline's global 150 Moon Officers unlock action to the mod's global 150 Moon Miners unlock action. The mod also moves its build-menu unhide reference to the earlier Moon tier. These are trigger-list differences in `balancing_unlock_trigger.xml`; other prerequisites may apply.

### Existing Temperate factories

The Rice Farm (`1000169`) has the same `Factory/Output` in the mod and the extracted `data17.rda` baseline: internal type `Rice`, amount `341336`. Its icon and building-description reference differ. The selected base-game English text for good `2001002` says **Organic Food**, while the mod says **Rice**. This distinction resolves the apparent conflict with the player-reported installation check. Runtime localization precedence has not been independently verified.

The Desalinization Plant (`1000217`) also has matching factory outputs in these two files: Water at raw amount `341336` and Algae at `136536`, with the Algae output gated by `12000274`. The English translation's author says water output was increased compared with the original Revolutions mod. That statement compares mod versions and does not establish a change from this extracted base-game factory definition.

### Goods labels and industry lists

The goods category label reference changes from `100531` (Consumer good) to `12013304` (Agriculture Good) for Organic Food, Fine Food and Sustenance Packs. Thermal Shells changes to `12013306` (Electronics Good). These are text references; they do not alone prove all industry mechanics for those goods. The Rice good changes its icon from `icon_rice_dish.png` to `icon_rice.png`.

The industry-type asset lists add the Organic Food Factory, Health Food Manufactory and Space Nutrition Factory to Agriculture; the four Solar Panel Arrays to Energy; and the Thermal Shell Factory to HiTech. The compared lists retain their other entries. Source: `data/config/game/asset/balancing_economy.xml`.

## Population needs

Compared with the extracted base-game population configuration, the mod adds references to the goods below in these population levels. Precise consumption and satisfaction values are not yet translated into displayed game units.

| Region and population level | Added goods references |
| --- | --- |
| Temperate Workers | Organic Food and Energy |
| Temperate Operators | Organic Food, Fine Food and Energy |
| Temperate Executives and Investors | Organic Food, Fine Food, Sustenance Packs and Energy |
| Arctic Protectors | Fine Food |
| Arctic Scientists | Fine Food, Sustenance Packs and Thermal Shells |
| Moon Miners and Officers | Sustenance Packs |
| Tundra Ecologists | Fine Food |
| Tundra Field Researchers | Fine Food, Luxury Food and Replicators |
| Temperate Synthetics | Energy, Sustenance Packs and Thermal Shells |

Some existing needs and values also change. Arctic Scientists' consumption list removes Luxury Food (`2001258`) and Replicators (`2001259`) and adds Sustenance Packs and Thermal Shells. The names here use the English localization. The lists above describe configuration differences, and unlock timing still needs tracing. Source file is `data/config/game/asset/balancing_population.xml`.

The Tundra DLC definitions also change Field Researchers' consumption list. Stimulants and Quantum Computers are removed from that list, while Fine Food, Luxury Food and Replicators are added. The configured amounts for All-weather Parkas and MediBots change. Both Tundra population levels gain Fine Food. These entries are in `data/dlc01/config/game/asset/balancing.xml`.

The Frontiers DLC Synthetic population definition adds an Information basic-need entry and consumption entries for Energy, Sustenance Packs and Thermal Shells. It also changes its credit and workforce output fields and several existing consumption amounts. These entries are in `data/dlc03/config/game/asset/balancing.xml`.

## Added logistics buildings

The added Central Warehouse (`14100090`) and Elevator (`14100106`) use the `StorageBuilding` template and specify raw logistics capacities of `225280` and `4096`, respectively. Both have active Credit, Workforce and Energy maintenance entries. Their definitions also contain build costs and use the distribution-center interface. The in-game effect, scale and whether the building names resolve as expected depend on localization and engine behavior. Both are configured to unlock at 20,000 global Temperate Executives. Sources: `data/config/mod/special/zentrallager/Zentrallager.xml` and `data/config/mod/special/lift/lift.xml`.

## Residence and Moon building costs

Several residence definitions add explicit credit upgrade costs where the selected baseline asset has no `Credits` entry. Temperate standard residence tiers 1-3 specify raw amounts `2`, `25` and `250`; Temperate estate tiers 1-3 specify `10`, `100` and `1000`; the Arctic tier 1 estate specifies `250`. Missing entries can inherit defaults, so these values alone do not establish the effective change charged in game.

The Temperate tier 4 estate (`1000194`) adds an `UpgradeCost` block with raw amounts of 10,000 Credits, 10,000 Biopolymers, 6,000 Robots, 8,000 Titanium Plating and two separate Superalloys entries of 10,000 each. Its item costs change from 10 each of `6000480` and `6000482` and 5 of `6000484` to 8 each of `2001399`, `6000480` and `6000482`, plus 5 of `6000484`. Duplicate Superalloys and inherited baseline costs need investigation before assuming what is charged.

The Moon Aeroponic Farm (`1000190`) changes the raw credit build-cost field from `40000` to `100000` and adds 20 of rare-resource item `6000484`. The Moon energy module (`1000395`) changes raw Credits from `400000` to `200000`, raw Titanium Plating from `50000` to `25000`, and adds 30 of item `6000484`. These are configuration values, not verified displayed prices. Source: `data/config/game/asset/objects/buildings.xml`, compared with `data17.rda`.

## Tundra and Frontiers construction

The Tundra DLC configuration changes costs and `UpgradeTime` values for seven tundra pump slots and seven pump stages, as well as costs for the seven drained-pump entries. All seven slot `UpgradeTime` values become raw `737280`, and the seven pump-stage values become `1474560`. Their baseline values vary by stage. The time scale and individual cost changes still need interpretation.

| Tundra stage | Slot `UpgradeTime`, baseline to mod | Pump `UpgradeTime`, baseline to mod |
| --- | --- | --- |
| 1 | `1228800` to `737280` | `2457600` to `1474560` |
| 2 | `2457600` to `737280` | `3686400` to `1474560` |
| 3 | `3686400` to `737280` | `4915200` to `1474560` |
| 4 | `2457600` to `737280` | `3686400` to `1474560` |
| 5 | `3686400` to `737280` | `4915200` to `1474560` |
| 6 | `2457600` to `737280` | `3686400` to `1474560` |
| 7 | `1228800` to `737280` | `2457600` to `1474560` |

The drained-pump construction `ItemCosts` change from Iridium to Petrochemicals or Magnetite. The table gives the configured item amounts. Each modded entry also gains a credit cost, whose displayed amount still needs unit conversion.

| Drained-pump stage | Baseline item cost | Mod item cost |
| --- | --- | --- |
| 1 and 7 | 100 Iridium | 30 Petrochemicals |
| 2 and 6 | 150 Iridium | 40 Petrochemicals |
| 3 and 5 | 200 Iridium | 50 Petrochemicals |
| 4 | 150 Iridium | 60 Magnetite |

The seven intermediate pump-stage item costs also change. Stages 1 and 7 require 15 Iridium and 15 Graphene. Stages 2 and 6 require 15 Graphene and 15 Petrochemicals. Stages 3 and 5 require 15 Petrochemicals and 15 Magnetite. Stage 4 requires 30 Petrochemicals and 30 Magnetite. The mod adds a Workforce product-cost entry to each pump stage. These values are from `ItemCosts` and `SimulatedUpgrade/ProductCosts` in the Tundra DLC object file.

The Frontiers DLC configuration changes all ten Arctic ice-drill slot `UpgradeTime` values from raw `1228800` to `737280`, and all ten drill-stage values from `2457600` to `737280`. These are exact configuration values, and the duration shown in game has not been established. Sources are the respective DLC `config/game/asset/objects.xml` files.

Six Temperate monumental-bridge slot definitions change their simulated construction requirements. Each removes its Robots entry and adds a Workforce entry, increases its Biopolymers amount, and reduces its raw `UpgradeTime`. The six bridge construction entries also gain or change construction costs. These findings come from `data/config/game/asset/objects_editor.xml` and `objects/buildings.xml`. The raw values and their displayed units still need interpretation.

## Quests and stock markets

The compared quest assets include 81 changes to nested timer `TimeLimit` fields across the core game and DLC files. Every changed raw limit is one fifth of its baseline value: `300000` becomes `60000`, `600000` becomes `120000`, and `900000` becomes `180000`. The affected asset names include sustainability objectives for population, energy, workforce, logistics and goods. The interpretation of each timer and its displayed duration still needs verification.

The timer changes break down as follows. Each listed record has one detected changed timer field; no other changed asset fields were detected in these four files.

| Quest file | Records | 300000 to 60000 | 600000 to 120000 | 900000 to 180000 |
| --- | ---: | ---: | ---: | ---: |
| Core game | 57 | 18 | 18 | 21 |
| Tundra DLC | 7 | 1 | 4 | 2 |
| Frontiers DLC | 9 | 2 | 4 | 3 |
| FCP01 | 8 | 2 | 3 | 3 |

Five player industry-dominance quest success actions add the Arctic, Moon and Tundra stock-market IDs (`14999992`, `14999996`, `14999994`) to their unlock lists. This is a file-level finding. The prerequisites for reaching those quests and all other ways the buildings can become available still need tracing.

Two E07 pickup-project storehouse definitions, marked inactive and active, change `StorageLimit` from `75` to `999` and `GenerationSpeed` from raw `180000` to `270000`. The meaning and units of `GenerationSpeed` need verification before describing the effect on output per minute. The entries are in `data/fcp01/config/game/asset/objects.xml`.

The FCP02 statue unlock configuration replaces a `Classic` difficulty condition with an active Temperate-region condition. Its population-counter context changes from Investors to Workers and its raw threshold changes from `1000000` to `1`. The complete combined trigger and displayed unlock behavior still need checking. The entries are in `data/fcp02/config/game/asset/balancing.xml`.

## Object death effect

The shared Dying Object asset (`1001521`) changes `DeathEffectDuration` from `23000` to `20000` in the selected `data10.rda` baseline comparison. The time units and any visible effect have not been verified. Source: `data/config/game/asset/objects.xml`.

## Videos

Fifteen movie definitions change `FadeOutDuration` to raw `32` from baseline values ranging from `4096` to `24576`. The Ubisoft intro changes `CanBeSkipped` from `0` to `1`. The Space Elevator and Climate Stabilizer attack videos gain an explicit `CanBeSkipped` value of `1`, whereas the selected baseline does not specify the field. Defaults and duration units need verification. Source is `data/config/game/asset/video.xml`.

## Regional storage and traders

The Temperate central-storage list adds Organic Food and Fine Food, the Arctic list adds Thermal Shells, and the Moon list adds Sustenance Packs. The trader pools gain Organic Food and Fine Food for the Temperate trader, Fine Food and Thermal Shells for the Arctic trader, and Sustenance Packs for the Moon trader. The definitions list offer and request weights for these goods. The exact trade timing and availability rules have not been resolved.

The `Uplay Resource Package` definition increases each of its four raw resource amounts from `2048000` to `8192000`, a fourfold change. Its unlock and actual availability still need tracing. The Tundra region's `AllowedWeather` field changes from `SnowRain` to `Rain`; the in-game weather implications have not been verified. Sources are `profiles.xml`, `regions.xml`, `items.xml` and the Tundra DLC's `regions.xml`.

## Orbit

- The five functional workshops add Sustenance Packs as an **optional input**, alongside their existing optional goods. Their astronaut input and base Knowledge output are unchanged in the compared factory definitions. The existing optional goods' output modifier values decrease from `409600` to `327680`, while Sustenance Packs use `167936`. The displayed percentages still need verification.
- In the Agriculture Chambers, the optional Antibiotics input amount changes from raw `682663` to `204798`, and Moon Crops from `3413331` to `682660`. In the Energy Cluster, optional Helium-3 changes from `409600` to `204798`. The compared Biotech Complex, Electronics Cleanroom and Heavy Industry Hall keep their existing optional input amounts. Each workshop adds Sustenance Packs at raw amount `273063`. These raw amounts are not yet converted to displayed rates.
- Ten research effects change `IncreaseOrbitBuildRadius` from `1` to `3`. Several permanent research effects increase two gifted-resource amounts. The mod's German localization describes the kit reward as 56 orbital module kits and 140 connectors, compared with 4 and 10 in the extracted baseline. The technology requirements and full set of rewards need further mapping.
- The English research descriptions still say **+4 Orbital Module Kits, +10 Orbital Links Kits** and **+1 Orbital Shield Radius** for the affected description IDs. Those descriptions conflict with the changed effect fields and German translation, which says +56 kits, +140 links and +3 radius. The displayed wording and engine interpretation have not been tested in game.
- Functional workshop definitions retain build-permission requirements. The five separate workshop-shaped ornament definitions each specify an astronaut input of raw `40960` and a Knowledge output of `0`. Their cost definitions omit `RequiresBuildPermission`, which is present and set to `1` on the corresponding functional workshops. The game may apply defaults or other rules, so in-game effects are not established by these fields alone.
- The Orbit population-group asset gains an explicit ornamental-building list containing twelve entries, including the five workshop ornaments. The selected baseline asset has no explicit list, so inherited defaults remain a question. Each functional laboratory unlock action also unlocks its corresponding ornament, and the Orbit module unhide action includes all five. These actions are in `data/dlc02/config/game/asset/balancing.xml`.

Orbit sources include `data/dlc02/config/game/asset/objects.xml`, `science.xml` and `data/config/mod/orbit/ornamente.xml`.

### Research effects affecting added goods

These names are taken from the mod's English technology definitions. Each listed effect is referenced by its named technology in `science.xml`.

| Technology | Configuration change |
| --- | --- |
| Agriculture Wholesale Deal | Adds Organic Food, Fine Food and Sustenance Packs to the goods listed under increased trade income, with `PercentageIncrease` 50 for each. |
| Rewards Program | Adds Fine Food and Thermal Shells to its population goods-input factor list, each with raw `Factor` `20480`. |
| Dietary Supplement | Adds Organic Food, Fine Food and Sustenance Packs to its population goods-input factor list, each with raw `Factor` `-61440`. |
| Consumption Damper | Adds Fine Food and Thermal Shells to its population goods-input factor list, each with raw `Factor` `20480`. |
| Austerity Policy | Adds Organic Food, Fine Food and Sustenance Packs to its population goods-input factor list, each with raw `Factor` `-40960`. |

The English technology descriptions describe Dietary Supplement as reducing agricultural consumption by 15%, and Austerity Policy as reducing goods consumption and workforce by 10% in Temperate regions. The raw factor encoding and scope of every added good still need independent verification. Two other changed effect entries were not referenced by a direct `ActiveEffect` or `PermanentEffect` link in this file, so their availability remains unresolved. Agriculture effect `12013070` adds Organic Food, Fine Food and Sustenance Packs to both increased trade income and reduced trade expense, each with a configured percentage of 50. Electronics effect `12000305` adds Thermal Shells to reduced trade expense at 50. These are effect definitions, not verified available technologies.

### Permanent station upgrades

The English names linked by the research entries are **Support Structure**, **Shield Reinforcement** and **Workshop Expansion**. Across the five adjacent industry pairs, 25 permanent effect records alter the two kit resource amounts from raw `16384` and `40960` to `229376` and `573444`. Ten effects change shield radius from `1` to `3`. The value `573444` is four units above `140 * 4096`, while the other changed value, `229376`, equals `56 * 4096`; the scale and whether the difference matters remain unverified. Some research entries reference more than one permanent effect, so these records should not be interpreted as the total grant for a completed station without tracing each technology and its unlocks.

The affected research links can be narrowed down further. The table counts changed permanent-effect references in each research asset; it does not prove how the game combines multiple referenced effects.

| Industry pair | Research tiers with one changed kit-grant effect | Tiers with two changed kit-grant effects | Tiers with a changed radius effect |
| --- | --- | --- | --- |
| Agriculture - Biotech | 01, 02, 03, 04, 05 | None | 03, 05 |
| Biotech - Electronics | 03 | 02, 04 | 03, 05 |
| Electronics - Energy | 01, 02, 03, 04, 05 | None | 03, 05 |
| Energy - Heavy Industry | 03 | 02, 04 | 03, 05 |
| Heavy Industry - Agriculture | 01, 02, 03, 04, 05 | None | 03, 05 |

A blank tier in the grant columns means no *changed* kit-grant effect was found through these direct links; it does not rule out unchanged or indirectly linked rewards. English text maps resource `12000091` to Orbital Module Kit and `12000055` to Orbital Link Kit. The five functional workshop definitions still require build permission, so these increased research grants do not by themselves establish an unlimited number of functional workshops.

## Buildings and sectors

The mod adds factory, solar installation, stock-market and decoration definitions, and changes existing building configurations and build-menu lists. Configuration findings and unresolved values are recorded below and in the production section.

### Added service and solar buildings

The English translation's changelog says the Billboard, Street Lamp, Bus Stop and Trials Fusion Arcade each supply two points of their respective service. The following global population-counter conditions are attached to their unlock actions in the mod's configuration. Other prerequisites may apply.

| Building | Configured unlock trigger |
| --- | --- |
| Billboard | 2,500 Temperate Operators |
| Street Lamp | 2,500 Temperate Operators |
| Bus Stop | 20,000 Temperate Executives |
| Trials Fusion Arcade | 100,000 Temperate Investors |
| Solar Panel Array, Temperate | 200 Temperate Workers |
| Solar Panel Array, Arctic | 150 Arctic Protectors |
| Solar Panel Array, Moon | 150 Moon Miners |
| Solar Panel Array, Tundra | 250 Tundra Ecologists |
| Central Warehouse and Elevator | 20,000 Temperate Executives |
| Fortification, Gun Fortification, Gun Emplacement, Large Gun Turret and Small Gun Turret | 1 Temperate Executive |

Each of the four solar variants defines the same raw Energy output amount, `2048000`, but has separate construction and upkeep values. The displayed output and upkeep units still need verification. Unlocks are in `data/config/game/asset/balancing_unlock_trigger.xml` and `data/dlc01/config/game/asset/balancing.xml`; the building definitions are under `data/config/mod/special/`.

The mod also adds ornamental groups for people, lighting, fences, foliage, wildlife, vehicles, parks, spaceports and military objects. Its English text assigns names to these groups in `data/config/gui/texts_english.xml`. The named fortification and turret entries above are configured as `StorageBuilding` assets. Their combat behavior, if any, has not been established.

### Existing service buildings and shared production pool

The Arctic and Tundra Community Center definitions double their raw Information capacity from `20480` to `40960`. Their active Credits, Workforce and Energy maintenance amounts also double in the compared files. Units and displayed rounding have not been independently verified.

The shared `All Good Production Facilities` upgrade pool adds the Organic Food Factory, Health Food Manufactory, Space Nutrition Factory and Thermal Shell Factory. Effects that target that pool can therefore include those factories, subject to the engine's other application rules. Sources are `data/config/game/asset/objects/buildings.xml`, `data/dlc01/config/game/asset/objects.xml` and `data/fcp02b/config/game/asset/objects.xml`.

Six existing sector-effect records change only their icon path in the detected comparison: High Insolation, Marsh Soil, Flood Plain, Katabatic Winds, Stratospheric Warming and Peak Libration. Their existing underlying effect fields are unchanged in those records. Source: `data/fcp02b/config/game/asset/sector_effects.xml`.

The sector-effect file contains 34 asset IDs absent from the corresponding extracted baseline file. Some are paired as a main effect and a linked subeffect. Their internal names, pool assignment and displayed descriptions still need checking. The following new standalone deposit effects each specify a **20% output productivity increase** for the named building.

| Region | Affected building | Effect |
| --- | --- | --- |
| Moon | Regolith Collector | +20% output productivity |
| Temperate | Silicon Mine | +20% output productivity |
| Temperate | Diamond Mine | +20% output productivity |
| Moon | Titanium Mine | +20% output productivity |

All 34 records appear under the `Permanent > Mixed` configuration group and specify `IsPermanent` as `1`. The four deposit entries have raw selection weight `5`; the main records for Overclocker and Gravitational Field use `15`, and the other 13 main paired effects use `20`. The 15 linked subeffects do not specify a weight. These fields do not establish actual selection probabilities or whether a particular sector receives an effect. Other new paired effects include internal names corresponding to natural gas, rice cultivation, deep water, artificial intelligence, high voltage, skilled workers and climate change. For example, the Tundra natural-gas effect specifies +30% output productivity for the Drilling Rig and links to an effect specifying +1 logistics usage for manufacturing facilities. The complete effects, assignment pools and display names need further mapping.

The mod's English text gives the following names and descriptions to the paired effects. These are localization descriptions, and the exact values and affected-object references still need cross-checking against their definitions.

| Effect | Region in configuration | English description, summarized |
| --- | --- | --- |
| Fossil Fuel | Tundra | Higher oil yields with greater logistics demand |
| Wetland | Temperate | Health food requires less input, vitamin production is impaired |
| Mineral Drops | Temperate | Higher wind yields, food design uses more energy |
| Deep Water | Arctic | Higher deuterium and methane yields, impaired coral and fishing production |
| Artifical Intelligence | Moon | Higher cybernetics output, more logistics for production facilities |
| High Voltage | Moon | Higher fusion power cell production, higher Energy facility maintenance |
| Technician | Arctic | Higher neuroimplant production, higher Biotech facility maintenance |
| Climate Change | All four regions | Farming needs less logistics, Heavy Industry costs more to maintain |
| Optimised Circuits | All four regions | Energy facilities use more input, Electronics facilities use less energy |
| Cheap Wages | All four regions | Lower Biotech credit demand, impaired Heavy Industry production |
| Overclocker | Arctic | Higher supercomputer production, more manpower for production facilities |
| Gravitational Field | Moon | Higher gravity compensator production, more manpower for production facilities |
| Fine Living | Temperate | Lower public-building maintenance, impaired production |
| Pristine Land | Tundra | Higher moss and drilling yields, more manpower for production facilities |
| Heavy Snowfall | Arctic | Restricted logistics and increased local production |

The localization contains at least one apparent discrepancy. Pristine Land's description mentions manpower, while its linked subeffect specifies `EnergyPercent` for the Moss Plantation and Drilling Rig. The Wetland definition also points at a Fine Food asset, so its target needs further interpretation. These descriptions should not yet be used as a definitive balance table.

The following pairs have been traced to named building or industry references. The percentages are values in the `FactoryUpgrade` fields. They are configuration findings and have not been tested in game.

| Effect | Main effect | Linked subeffect |
| --- | --- | --- |
| Fossil Fuel | +30% output productivity for Drilling Rigs | +1 logistics usage for manufacturing facilities |
| Wetland | +30% output productivity, target reference `2001254` (Fine Food) | -15% output productivity for Vitamin Condensers |
| Mineral Drops | +30% output productivity for Vineyards | +15% energy maintenance for Food Design Workshops |
| Deep Water | +30% output productivity for Deuterium Strainers and Methane Extractors | -15% output productivity for Coral Farms and Fishing Harbors |
| Artifical Intelligence | +30% output productivity for Cybernetics Factories | +1 logistics usage for manufacturing facilities |
| High Voltage | +30% output productivity for Fusion Preparation Plants | +15% credit maintenance for Energy industry facilities |
| Technician | +30% output productivity for Neuro-Module Factories | +15% credit maintenance for Biotech industry facilities |
| Climate Change | -1 logistics usage for Agriculture industry facilities | +15% credit maintenance for Heavy Industry facilities |
| Optimised Circuits | `InputDemandFactor` +15% for Energy industry facilities | -15% energy maintenance for HiTech industry facilities |
| Cheap Wages | -30% credit maintenance for Biotech industry facilities | -15% output productivity for Heavy Industry facilities |
| Overclocker | +30% output productivity for Hardware Fabrication Plants | +15% workforce maintenance for manufacturing facilities |
| Gravitational Field | +30% output productivity for Anti-G Workshops | +15% workforce maintenance for manufacturing facilities |
| Fine Living | -75% credit maintenance for the Infodrome, Security Department, Metro Station, Stadium and listed Corporation HQ components | -30% output productivity for manufacturing facilities |
| Pristine Land | +30% output productivity for Moss Plantations and Drilling Rigs | +15% energy maintenance for Moss Plantations and Drilling Rigs |
| Heavy Snowfall | +15% output productivity for manufacturing facilities | +2 logistics usage for manufacturing facilities |

Among these 34 records, 11 positive entries specify raw `OptionalBoost/OutputFactor` `122880`, including Heavy Snowfall; three negative entries specify `-61440` and one specifies `-122880`. How those values interact with the ordinary productivity field is not established.

Sources are `data/fcp02b/config/game/asset/sector_effects.xml` and the English names in `data/config/game/asset/objects/buildings.xml` and `data/config/gui/texts_english.xml`.

The Mineral Drops description says wind yields increase, while its referenced object `1000214` is named Vineyard in the English building definition. The fork also removes a stray `>` from this effect's metadata; this does not change its configured target or values. Wetland's main target is a good rather than an identified building. Heavy Snowfall's main effect has a 15% productivity field but an `OptionalBoost/OutputFactor` of `122880`, the same raw value used by the 30% effects. These cases need engine interpretation before treating the displayed descriptions or all numeric fields as equivalent.

## Comparison limitations

The [asset inventory](asset-inventory.md) lists 364 detected asset records across 45 files, with their changed field paths and baseline archives. The local structured output is `C:\Users\tatha\code\games\expts\anno-2205-analysis\structured-comparison.json`. The revised experimental script keeps nested asset blocks and list items together. It successfully parsed all asset blocks it identified in the compared files, but it does not automatically interpret changes outside those blocks or determine whether an asset moved between files. It compares whole lists rather than pairing every list item by identity. Localization requires a separate comparison, and archive precedence, defaults and units remain to be verified.

An initial English text comparison against the extracted `data18.rda` copy found 147 IDs with different entry lists, including 130 IDs absent from that baseline file. Three IDs appear twice with different English text, and five entries contain placeholder benefit labels. The five placeholder IDs are referenced by hard-difficulty share-effect lists for the five industries. See the [fix list](fix-list.md). A targeted extraction found no `texts_english.xml` in the installed `English(US)0.rda` through `English(US)9.rda` archives. File-index precedence has not yet been independently checked, so these counts remain preliminary.

The English localization also changes the startup text IDs `117360` and `117640` from the selected baseline's health-warning heading and body to the Revolutions heading and attribution shown at launch. This is a text replacement in the compared file. Whether the warning is shown elsewhere at runtime has not been checked.

A separate file-skeleton comparison found changes outside asset blocks in four files: the economy group hierarchy, object file references, properties and sector-effect groups. The mod adds its own configuration file reference, moves four goods definitions between economy groups, changes goods-category lists, and adds sector-effect entries. The properties file also duplicates the Rice ID in a news-ticker list; its impact is recorded in the [fix list](fix-list.md). A full interpretation of group and file-level changes remains open.

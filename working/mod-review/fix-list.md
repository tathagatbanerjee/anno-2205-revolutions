# Fix and investigation list

This list tracks issues found in the English Revolutions files and reported by players. A configuration difference can be intentional, so each entry records its evidence and what still needs checking before a fix is chosen.

## Text and installation

### Placeholder benefit labels in English text

- **Evidence** - English text IDs `14002320`, `14002310`, `14002300`, `14002290` and `14002240` originally contained test labels. Each is referenced by a hard-difficulty share-effect list for a specific industry, and other English benefit entries provide matching industry names.
- **Change made** - replaced the five placeholders with Electronics, Heavy Industry, Biotech, Energy and Agriculture Benefits, respectively.
- **Status** - configuration text corrected; display in game remains unverified.

### Duplicate English localization IDs

- **Evidence** - IDs `117907` and `121309` still each have two different English entries. Their wording differs, particularly Manpower Cost versus Employee Administration; the local mod tree has no other direct numeric references to these two IDs.
- **Change made** - resolved duplicate `14000945` by retaining the mod's Temperate Stock Market name and removing the older Trading Floor entry. That ID belongs to the Temperate stock-market building and is used in its unlock and population-menu references. Its embedded fallback text remains Trading Floor; runtime localization precedence is not verified.
- **Next investigation** - trace the remaining two IDs through UI resources or engine lookups before selecting a value, and check the displayed stock-market name.
- **Status** - two duplicate English IDs remain; runtime impact unknown.

### Orbit ornament description implies expertise production

- **Evidence** - the five workshop-shaped ornament definitions specify zero Knowledge output but originally referenced building-description ID `12000170`, which says the building provides Expertise and enables technologies. The same ID is referenced by all five functional workshops.
- **Change made** - assigned the ornaments separate description ID `14500120`, with English and German text describing them as decorative and saying they do not produce Expertise. The five functional workshops retain their original description.
- **Status** - file-level text corrected; runtime display and behavior remain unverified. Other language localization for the new ID has not been added.

### Orbit research descriptions show base-game values

- **Evidence** - English description IDs `12013022` and `12013024` originally showed +4 module kits, +10 links and +1 shield radius. The mod's effect records use larger values, and the German text says +56 kits, +140 links and +3 radius.
- **Change made** - aligned the English descriptions with the German mod text and changed effect fields: +56 module kits, +140 link kits and +3 shield radius.
- **Status** - text corrected; displayed values, raw rounding and in-game behavior remain unverified.

### Space Nutrition Factory descriptions disagree with its inputs

- **Evidence** — factory `14100082` lists Organic Food and `MoonCrops`, but its `BuildingDescriptionText` points to `14500082`, whose original text said Organic Food and Moon Ice. Another text entry, `103482`, mentions Rice and Moon Ice, but its relationship to this factory is unconfirmed.
- **Next investigation** — verify that the corrected description is displayed by the game and investigate whether text ID `103482` is used for this building. The `MoonCrops` good maps to Moon Crops in English and Monderträge in German.
- **Status** — English and German text `14500082` now refers to Moon Crops. The text change has not been tested in game.

### Installation check and localization precedence

- **Evidence** — a player reports the branded loading screen can be absent. Both compared factory definitions use internal type `Rice`, but the selected baseline English text names good `2001002` Organic Food and the mod names it Rice, consistent with the player's suggested check.
- **Next investigation** — verify runtime localization precedence and identify a distinctive mod-only building or good as another check.
- **Status** — apparent conflict resolved at file level; runtime precedence remains open.

### Startup branding replaces health-warning text

- **Evidence** — English text IDs `117360` and `117640` contain the baseline health-warning heading and body, but the mod replaces them with its title and attribution.
- **Next investigation** — determine whether the game presents the warning elsewhere, then decide how to preserve both the warning and mod identification.
- **Status** — text replacement confirmed in files; runtime presentation not established.

## Sector effects

### Pristine Land description disagrees with configured target and upkeep

- **Evidence** — the English description mentions extra manpower for production facilities. The linked effect specifies +15% energy maintenance for Moss Plantations and Drilling Rigs.
- **Next investigation** — determine intended behavior from the original mod's data and engine semantics before changing the description or values.
- **Status** — discrepancy confirmed in files; intended fix unresolved.

### Fine Vintage description and target differed

- **Evidence** - the original English text called this effect Mineral Drops and mentioned wind yields. Its target `1000214` is Vineyard, and the German text describes higher vineyard yields and increased energy for food production.
- **Change made** - renamed the English effect Fine Vintage and updated its description to refer to Vineyards and Food Design Workshops, matching the configured targets and German text.
- **Status** - English text corrected at file level; the displayed text and effect remain unverified in game.

### Overclocker description used an imprecise name and typo

- **Evidence** - the original English description referred to supercomputer production with a spelling error. The configured target is the Hardware Fabrication Plant, which produces Quantum Computers; the German description refers to that building.
- **Change made** - updated the English description to name Hardware Fabrication Plants and correct the spelling.
- **Status** - text corrected against the configured target; game display remains unverified.

### Wetland uses a goods ID as its effect target

- **Evidence** — its main effect refers to `2001254`, identified as Fine Food, through `ObjectOrPool`.
- **Next investigation** — establish whether the engine accepts goods IDs in this field and whether the intended target is a factory or an object pool.
- **Status** — suspicious configuration; engine behavior unknown.

### Heavy Snowfall productivity values differ

- **Evidence** — the main effect specifies a 15% `OutputProductivityFactor` and raw `OptionalBoost/OutputFactor` of `122880`, which also appears in 30% effects.
- **Next investigation** — establish how both fields are applied before changing either value.
- **Status** — discrepancy observed in files; impact unknown.

## Configuration cleanup

### Malformed XML and incomplete container structure

- **Evidence** - a whole-file XML validator reports errors in 17 of 50 mod XML files, including bare ampersands in English and German text, mismatched group boundaries, and unmatched trailing `Asset` openings in the Elevator and Trials files. All 31 selected matching extracted baseline XML files pass the same check. See [method validation](method-validation.md) for the first error in each file.
- **Next investigation** - map each file to its include and intended nesting, identify all errors rather than just the first, and determine a minimal correction. Check the game loader before assuming any particular reported issue is caused by these errors.
- **Status** - container cleanup applied to 14 included files; production groups were aligned with the base-game hierarchy, and bare ampersands were escaped in both localization files. All 50 mod XML files now pass both XML parsers. Captured asset blocks and decoded localization text were preserved. Game-loader impact remains unverified.

### Orbit link-kit raw amount is slightly above the apparent round value

- **Evidence** - 25 Orbit permanent effects set resource `12000055` to raw `573444`. This is four units above `140 * 4096`; the German description says 140 connectors, and the same effects use `229376` for the other kit, equal to `56 * 4096`.
- **Next investigation** - establish the resource scale, rounding and intended value before changing all 25 occurrences. The difference may have no visible effect.
- **Status** - configuration discrepancy identified; a defect and its impact are not established.

### Space Nutrition Factory optional input is unusually high

- **Evidence** - factory `14100082` specifies Biocatalysts optional-input amount `1024000`. The other two new Biocatalysts factories and the selected base-game Aeroponic Farm and Space Galley each specify `68263`.
- **Next investigation** - establish how the engine interprets optional input amounts and compare intended production balance before changing the value.
- **Status** - discrepancy confirmed in files; it may be intentional and its impact is unverified.

### Rice removed from the Temperate settlement unlock action

- **Evidence** - the upstream mod removed Rice good `2001002` from settlement trigger `2002351` while retaining the other two goods. The selected base game explicitly unlocks Rice there; both the good and the selected game `Goods` template have empty `Locked` blocks with no explicit `DefaultLockedState`. Early population needs and the Rice Farm still use Rice, and no replacement action was found in the inspected mod unlock file.
- **Change made** - restored the base-game Rice entry to that existing settlement action. No other action or condition was changed.
- **Status** - configuration restored to the selected base-game action and statically checked; actual game behavior remains unverified.

### Unresolved early Temperate unlock references

- **Evidence** - upstream trigger `2001157` added ten even-numbered IDs from `14400090` to `14400108`. No definitions were found in the mod tree or locally extracted configuration files. Each shares a suffix with a defined special building, resembling the factory-to-module numbering pattern; the solar arrays instead reference shared module IDs.
- **Change made** - removed the ten references from this unlock action, following the decision to treat them as likely copy-paste leftovers. The corresponding buildings and their actual module lists were left unchanged.
- **Status** - configuration cleaned and statically checked; absence from every game archive, original intent and runtime behavior remain unverified.

### Duplicate Security Department blocking elements

- **Evidence** - the Temperate Security Department asset `1000181` contains two `Blocking` elements: one empty and one with ground-decal asset `1000911`. The selected baseline has only the empty element.
- **Next investigation** - determine the loader and schema behavior for duplicate elements, and compare the placement and decal definition before merging or removing one. No connection to the reported solar-panel issue has been established.
- **Status** - duplicate confirmed in files; placement impact unknown.

### Duplicate Superalloys upgrade cost on the Temperate tier 4 estate

- **Evidence** - residence `1000194` has two `Superalloys` elements, each with amount `10000`, inside the same `UpgradeCost` block. The selected baseline asset has no corresponding block.
- **Related records** - the preceding Temperate estate tiers each use a single Superalloys element where one is present: tier 2 has raw `4000` and tier 3 has `8000`. The selected baseline tier 4 estate has no `UpgradeCost` block, so it does not reveal the intended tier 4 materials or amount.
- **Next investigation** - establish the XML schema and loader behavior, then determine whether one entry is accidental or another good was intended before changing it.
- **Status** - duplicate confirmed in files; the effective charged cost is unknown.

### Duplicate rice entry in news-ticker goods

- **Evidence** — `data/config/game/asset/properties.xml` lists Rice (`2001002`) twice in `GoodsCategories/NewsTickerGoods`. The extracted `data18.rda` baseline has one entry.
- **Next investigation** — check whether the game deduplicates the list or uses entries as weights before removing either entry.
- **Status** — duplicate confirmed in files; runtime impact unknown.

## Reported gameplay issues

### Solar-panel placement can leave a collision area

- **Evidence** — a player reports a failed placement can leave an invisible obstruction and that reloading clears it. [Upstream issue](https://github.com/Geniuswas/Anno-2205-Revolutions-Mod-English/issues/12)
- **Next investigation** — reproduce the issue and inspect placement, blocking and model definitions.
- **Status** — externally reported; not reproduced here.

### Mod buildings missing in an existing save

- **Evidence** — a player reports buildings missing from an older save's build menu while available in a new save. [Upstream issue](https://github.com/Geniuswas/Anno-2205-Revolutions-Mod-English/issues/11)
- **Configuration lead** - several population levels replace their `BuildingsBottom` lists with ornament or fortification categories. The relationship to the reported issue is unproven.
- **Next investigation** - trace those lists and unlocks, and establish save and version history and mod load state.
- **Status** — externally reported; cause and fix unknown.

## Possible enhancement

### Functional Orbit workshop limits

- **Evidence** — functional workshop definitions retain build-permission requirements. All five workshop-shaped ornament definitions specify zero Knowledge output and omit the `RequiresBuildPermission` cost field. Players report the ornaments do not produce expertise.
- **Next investigation** — document the actual limit and intended design. Changing it is a gameplay choice and should be evaluated separately from correcting an error.
- **Status** — behaviour under investigation; no change selected.

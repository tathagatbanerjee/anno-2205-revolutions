# Fix and investigation list

This list tracks issues found in the English Revolutions files and reported by players. A configuration difference can be intentional, so each entry records its evidence and what still needs checking before a fix is chosen.

## Text and installation

### Placeholder benefit labels in English text

- **Evidence** - English text IDs `14002320`, `14002310`, `14002300`, `14002290` and `14002240` originally contained test labels. Each is referenced by a hard-difficulty share-effect list for a specific industry, and other English benefit entries provide matching industry names.
- **Change made** - replaced the five placeholders with Electronics, Heavy Industry, Biotech, Energy and Agriculture Benefits, respectively.
- **Status** - configuration text corrected; display in game remains unverified.

### Duplicate English localization IDs

- **Evidence** - upstream English entries for `117907` and `121309` each appeared twice. The selected base-game text assets identify `117907` as the corporation information title and `121309` as the global-bar employee-administration cost row. A selected base-game tooltip explicitly references `121309`.
- **Change made** - retained one corporation-level entry, standardized as Current Level, and one Employee Administration entry matching the selected base-game text asset. The earlier duplicate `14000945` was resolved separately by retaining Temperate Stock Market.
- **Status** - no duplicate GUIDs remain among English text entries found by the local check. Actual UI wording and localization precedence remain unverified in game.

### Orbit ornament description implies expertise production

- **Evidence** - the five workshop-shaped ornament definitions specify zero Knowledge output but originally referenced building-description ID `12000170`, which says the building provides Expertise and enables technologies. The same ID is referenced by all five functional workshops.
- **Change made** - assigned the ornaments separate description ID `14500120`, with English and German text describing them as decorative and saying they do not produce Expertise. The five functional workshops retain their original description.
- **Status** - file-level text corrected; runtime display and behavior remain unverified. Other language localization for the new ID has not been added.

### Orbit research descriptions show base-game values

- **Evidence** - English description IDs `12013022` and `12013024` originally showed +4 module kits, +10 links and +1 shield radius. The mod's effect records use larger values, and the German text says +56 kits, +140 links and +3 radius.
- **Change made** - aligned the English descriptions with the German mod text and changed effect fields: +56 module kits, +140 link kits and +3 shield radius.
- **Status** - text corrected; displayed values, raw rounding and in-game behavior remain unverified.

### Space Nutrition Factory descriptions disagree with its inputs

- **Evidence** - factory `14100082` directly references description `14500082`, whose original text said Moon Ice despite the configured Moon Crops input. The fork corrected this description in English and German.
- **Other text** - `103482` is unchanged from the selected base-game English and German text and is identified by the extracted game text asset as a Vacuum packing station object-menu description. No reference from the mod's Space Nutrition Factory to that ID was found. Its original wording is retained; other engine or unextracted uses cannot be ruled out.
- **Status** - directly referenced description corrected; actual game display remains unverified.

### Installation check and localization precedence

- **Evidence** — a player reports the branded loading screen can be absent. Both compared factory definitions use internal type `Rice`, but the selected baseline English text names good `2001002` Organic Food and the mod names it Rice, consistent with the player's suggested check.
- **Next investigation** — verify runtime localization precedence and identify a distinctive mod-only building or good as another check.
- **Status** — apparent conflict resolved at file level; runtime precedence remains open.

### Startup branding replaces health-warning text

- **Evidence** — English text IDs `117360` and `117640` contain the baseline health-warning heading and body, but the mod replaces them with its title and attribution.
- **Next investigation** — determine whether the game presents the warning elsewhere, then decide how to preserve both the warning and mod identification.
- **Status** — text replacement confirmed in files; runtime presentation not established.

## Sector effects

### Pristine Land description disagreed with configured upkeep

- **Evidence** - the original English and German descriptions mentioned workforce for all production facilities, while the linked effect specifies +15% energy maintenance for Moss Plantations and Drilling Rigs.
- **Change made** - updated both descriptions to match the configured targets and energy field. The gameplay values were not changed.
- **Status** - description aligned with the files; original intent and game behavior remain unverified.

### Fine Vintage description and target differed

- **Evidence** - the original English text called this effect Mineral Drops and mentioned wind yields. Its target `1000214` is Vineyard, and the German text describes higher vineyard yields and increased energy for food production.
- **Change made** - renamed the English effect Fine Vintage and updated its description to refer to Vineyards and Food Design Workshops, matching the configured targets and German text.
- **Status** - English text corrected at file level; the displayed text and effect remain unverified in game.

### Overclocker description used an imprecise name and typo

- **Evidence** - the original English description referred to supercomputer production with a spelling error. The configured target is the Hardware Fabrication Plant, which produces Quantum Computers; the German description refers to that building.
- **Change made** - updated the English description to name Hardware Fabrication Plants and correct the spelling.
- **Status** - text corrected against the configured target; game display remains unverified.

### Wetland uses a goods ID as its effect target

- **Evidence** - the original main effect referred to Fine Food good `2001254` through `ObjectOrPool`, while its German description named the Sushi Manufactory, called the Health Food Manufactory in English. That factory, `14100080`, is the only Fine Food factory found in the 50 mod XML files. Among the 114 sector-effect object references inspected, this was the only target that resolved to a Goods asset.
- **Change made** - changed the main target to factory `14100080` and corrected both descriptions to say its output increases. The linked Vitamin Condenser effect is unchanged.
- **Status** - configuration corrected based on the available definitions; in-game effect remains unverified.

### Heavy Snowfall productivity values differed

- **Evidence** - upstream `OutputProductivityFactor` is 15%, while `OptionalBoost/OutputFactor` was raw `122880`. In the selected sector-effect comparison, all 54 other modded pairs and all 40 baseline pairs used a raw factor equal to the percentage multiplied by 4096.
- **Change made** - set the raw optional factor to `61440`, consistent with 15%, retaining the primary 15% field and linked logistics effect.
- **Status** - fields made consistent with the observed pattern; engine interpretation and in-game result remain unverified.

## Configuration cleanup

### Malformed XML and incomplete container structure

- **Evidence** - a whole-file XML validator reports errors in 17 of 50 mod XML files, including bare ampersands in English and German text, mismatched group boundaries, and unmatched trailing `Asset` openings in the Elevator and Trials files. All 31 selected matching extracted baseline XML files pass the same check. See [method validation](method-validation.md) for the first error in each file.
- **Next investigation** - map each file to its include and intended nesting, identify all errors rather than just the first, and determine a minimal correction. Check the game loader before assuming any particular reported issue is caused by these errors.
- **Status** - container cleanup applied to 14 included files; production groups were aligned with the base-game hierarchy, and bare ampersands were escaped in both localization files. All 50 mod XML files now pass both XML parsers. Captured asset blocks and decoded localization text were preserved. Game-loader impact remains unverified.

### Orbit link-kit raw amount was slightly above the apparent round value

- **Evidence** - 25 upstream effects specify raw `573444` for the Orbital Link Kit, four above `140 * 4096`. The selected baseline uses `40960` for ten links, the other changed kit field is `229376` for 56, and German text describes 140 links.
- **Change made** - set all 25 link-kit entries to `573440`, exactly `140 * 4096`, leaving the other resource and research fields unchanged.
- **Status** - raw values normalized to the supported pattern; scaling, rounding and in-game result remain unverified.

### Space Nutrition Factory optional input is unusually high

- **Evidence** - upstream factory `14100082` specifies a raw Biocatalysts amount of `1024000`. The two other new Biocatalysts factories and the selected base-game Aeroponic Farm and Space Galley use `68263`. Base-game buildings use a range of amounts, including larger values, so the intended balance cannot be established from the number alone.
- **Change made** - set the factory's raw Biocatalysts amount to `68263` as a consistent starting point with those comparable food factories, at the user's request. This is a balance choice, not a verified upstream correction.
- **Status** - configuration updated; displayed consumption, productivity and balance remain untested in game.

### Rice removed from the Temperate settlement unlock action

- **Evidence** - the upstream mod removed Rice good `2001002` from settlement trigger `2002351` while retaining the other two goods. The selected base game explicitly unlocks Rice there; both the good and the selected game `Goods` template have empty `Locked` blocks with no explicit `DefaultLockedState`. Early population needs and the Rice Farm still use Rice, and no replacement action was found in the inspected mod unlock file.
- **Change made** - restored the base-game Rice entry to that existing settlement action. No other action or condition was changed.
- **Status** - configuration restored to the selected base-game action and statically checked; actual game behavior remains unverified.

### Unresolved early Temperate unlock references

- **Evidence** - upstream trigger `2001157` added ten even-numbered IDs from `14400090` to `14400108`. No definitions were found in the mod tree or locally extracted configuration files. Each shares a suffix with a defined special building, resembling the factory-to-module numbering pattern; the solar arrays instead reference shared module IDs.
- **Change made** - removed the ten references from this unlock action, following the decision to treat them as likely copy-paste leftovers. The corresponding buildings and their actual module lists were left unchanged.
- **Status** - configuration cleaned and statically checked; absence from every game archive, original intent and runtime behavior remain unverified.

### Duplicate Security Department blocking elements

- **Evidence** - upstream Security Department `1000181` contained two `Blocking` elements: one empty and one with ground-decal asset `1000911`. The selected baseline had only the empty element. Among the 50 mod XML files and 31 selected same-path baseline files checked, this was the only asset with duplicate direct `Blocking` elements.
- **Change made** - removed the empty duplicate and retained the populated ground-decal definition.
- **Status** - duplicate removed and statically checked; runtime placement and the loader's former behavior remain unverified.

### Duplicate Superalloys upgrade cost on the Temperate tier 4 estate

- **Evidence** - upstream residence `1000194` contained two identical `Superalloys` elements, each with raw amount `10000`, inside one `UpgradeCost` block. The preceding estate tiers specify one element, and no other repeated upgrade-cost Superalloys field was found across the 50 mod XML files or 31 selected baseline files.
- **Change made** - removed one identical duplicate, retaining a single raw `10000` entry. The user chose to remove the duplicate.
- **Status** - duplicate removed and statically checked. If the game previously summed duplicate fields, the effective cost could change; actual loader behavior and in-game cost remain unverified.

### Duplicate goods in news-ticker list

- **Evidence** - upstream `NewsTickerGoods` lists both Rice (`2001002`) and Organic Food (`2001004`) twice. In each case an annotated entry duplicates a later entry. The selected baseline lists each once.
- **Change made** - removed the two annotated duplicates and retained one of each. The resulting goods sequence matches the selected baseline list.
- **Status** - list cleaned and statically checked. The original loader's deduplication or weighting behavior remains unknown.

## Historical reports, not validated on this fork

### Solar-panel placement can leave a collision area

- **Evidence** — a player reports a failed placement can leave an invisible obstruction and that reloading clears it. [Upstream issue](https://github.com/Geniuswas/Anno-2205-Revolutions-Mod-English/issues/12)
- **Next investigation** — reproduce the issue and inspect placement, blocking and model definitions.
- **Status** - historical upstream report; not treated as an active issue for this fork unless reproduced. It has not been verified fixed.

### Mod buildings missing in an existing save

- **Evidence** — a player reports buildings missing from an older save's build menu while available in a new save. [Upstream issue](https://github.com/Geniuswas/Anno-2205-Revolutions-Mod-English/issues/11)
- **Configuration lead** - several population levels replace their `BuildingsBottom` lists with ornament or fortification categories. The relationship to the reported issue is unproven.
- **Next investigation** - trace those lists and unlocks, and establish save and version history and mod load state.
- **Status** - historical upstream report; not treated as an active issue for this fork unless reproduced. It has not been verified fixed.

## Chosen gameplay change

### Functional Orbit workshop limits

- **Evidence** - upstream functional workshops require permission item `12000058` (Orbital Workshop Kit), distinct from the Orbital Module Kit. The selected baseline and upstream science files each contain ten research-effect grants of raw `4096` for that item. The workshop-shaped ornaments specify zero Knowledge output.
- **Change made** - at the user's request, set `RequiresBuildPermission` to `0` and removed `PermissionCost` on all five functional workshops. Their construction costs, output, unlocks and placement configuration remain unchanged.
- **Sanity check** - the 80 research records have 130 direct prerequisite references, all resolved within the research file. Under their configured OR-prerequisite relationships, all 80 are reachable from five starting records. All 96 direct research-effect references also resolve in the science file. All 80 research-node configurations match the selected baseline; the mod changes some referenced effect values.
- **Status** - the separate workshop-kit requirement is disabled in configuration. Exact limits, shield-boundary enforcement, research availability and behavior remain unverified in game. Normal unlocks, astronauts, construction resources, Expertise costs and any engine-level restrictions may still apply.

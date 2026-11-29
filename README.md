# Anno 2205 Revolutions

Revolutions expands Anno 2205 with new goods and production chains, buildings and ornaments, sector effects, and changes to the Orbit DLC. This repository contains the English-language version.

## Requirements and compatibility

- An installed copy of Anno 2205 on Windows. The upstream instructions cover Steam and Ubisoft Connect installations.
- The mod includes changes for the game's DLCs, including Orbit and Tundra. The full DLC requirements, supported game versions and compatibility with other mods still need verification.
- Back up your saves before trying the mod with an existing corporation.

## Install

1. Download this repository as a ZIP from GitHub. Extract it to a short path such as `C:\temp\anno`. Deeply nested paths can cause extraction to fail on Windows.
2. Find your Anno 2205 installation folder. In Steam, open the game's **Properties**, select **Installed Files**, then **Browse**. In Ubisoft Connect, open the game's properties and locate its installation folder.
3. Copy the extracted `data` folder into the game installation folder, next to folders such as `Bin` and `maindata`. The upstream instructions expect no existing folder to be overwritten. If one exists, inspect it and back it up before merging files.
4. Run the game once to create its configuration, then close it.
5. Open `Documents\Anno 2205\config\engine.ini` in a text editor. Your Documents folder may be under OneDrive.
6. Change `"PreferLocalFiles": false` to `"PreferLocalFiles": true`, save the file, and launch the game.

## Check the mod is working

During startup, look for a loading screen headed **Anno 2205 Revolution Mod v1.8** with a credit for Geniuswas's English translation. We observed this screen on a Steam installation with the mod enabled, confirming that the game loaded the mod's startup content.

One player reported that the screen did not appear even though the mod was working. As another check, inspect the rice farm's output in a new corporation. The selected base-game English text names good `2001002` “Organic Food”, while the mod names it “Rice”, consistent with the player's report. The factory definition uses the internal identifier `Rice` in both versions. [Installation discussion](https://github.com/Geniuswas/Anno-2205-Revolutions-Mod-English/issues/1)

## Gameplay changes

The mod adds production chains for Organic Food, Fine Food, Sustenance Packs and Thermal Shells. This fork adjusts the Space Nutrition Factory's optional Biocatalysts amount to match comparable food producers; the balance remains untested. Population requirements change across the Temperate, Arctic, Moon and Tundra regions, including the Frontiers DLC's Synthetics. Orbit workshops have an additional optional Sustenance Packs input, and the mod adds sector effects, buildings and ornaments.

The factory unlock configuration lists 200 Workers for Organic Food, 2,500 Operators for Fine Food, 150 Miners for Sustenance Packs and 3,000 Scientists for Thermal Shells. These are global population counters, and other prerequisites may apply.

The fork restores the base-game Rice unlock in the Temperate settlement trigger; the runtime result has not been tested. The Moon's Aeroponic Farm has an earlier configured unlock, moving from 150 Officers to 150 Miners in the compared game files. Three Frontiers ornament triggers also move from Synthetic-population thresholds to one Temperate Worker; see the [unlock comparison](working/mod-review/gameplay-comparison.md#unlock-configuration).

The mod also adds small service buildings, regional stock markets, ornament groups and Solar Panel Arrays for Temperate, Arctic, Moon and Tundra regions. Their configured population unlocks are listed in the [gameplay comparison](working/mod-review/gameplay-comparison.md#added-service-and-solar-buildings).

The mod also adds Central Warehouse and Elevator logistics buildings. Their configuration and unlocks are described in the [gameplay comparison](working/mod-review/gameplay-comparison.md#added-logistics-buildings).

The Arctic and Tundra Community Center definitions double both their raw Information capacity and active maintenance amounts compared with the selected base-game files.

Orbit research also changes module-kit and link-kit grants and shield-radius values across the five industry pairs. Some research tiers reference multiple changed kit-grant effects; the game's combined result has not been verified.

Orbit includes workshop-shaped ornaments in addition to functional workshops. The fork gives these ornaments a separate description explaining that they do not produce Expertise. The ornament definitions specify zero Knowledge output. The fork disables the separate workshop-kit requirement for all five functional workshops; their normal costs, unlocks and placement configuration remain. See the [Orbit comparison](working/mod-review/gameplay-comparison.md#orbit) for the file-level findings.

The files also change Temperate bridge construction requirements, Tundra pump and Arctic ice-drill settings, and a pickup-project storehouse's storage limit. Details and unresolved units are in the [gameplay comparison](working/mod-review/gameplay-comparison.md).

The file comparison also found shorter timer values in many sector-project objectives and extra stock-market unlock references in industry-dominance quests. Their complete in-game effects are still being reviewed.

Regional storage and trader pools include the new goods in the Temperate, Arctic and Moon regions. The [gameplay comparison](working/mod-review/gameplay-comparison.md#regional-storage-and-traders) lists the goods by region.

The [gameplay comparison](working/mod-review/gameplay-comparison.md) documents the file-level changes. All detected asset records have an initial review, while localization, graphics references, archive precedence and game behavior remain under investigation. See the [coverage checklist](working/mod-review/coverage-checklist.md) and [fix list](working/mod-review/fix-list.md) for the remaining work.

## Historical reports and validation

The upstream issues below are historical reports and are not treated as active against this changed fork unless reproduced. They have not been verified as resolved. The current fork includes XML structure corrections, localization fixes, a Wetland target correction and duplicate-field cleanup. All 50 mod XML files pass strict XML parsing. The changes have not yet been tested in game.

- A player reported that a failed solar-panel placement can leave an invisible collision area. They reported that reloading the game cleared it. [Issue #12](https://github.com/Geniuswas/Anno-2205-Revolutions-Mod-English/issues/12)
- A player reported mod buildings disappearing from an existing save's build menu while remaining available in a new save. The cause is unconfirmed. [Issue #11](https://github.com/Geniuswas/Anno-2205-Revolutions-Mod-English/issues/11)
- The corrected Orbit research descriptions and normalized link-kit amounts have not been verified in game. See the [Orbit comparison](working/mod-review/gameplay-comparison.md#orbit).
- The corrected English UI text has not yet been verified in game. See the [fix list](working/mod-review/fix-list.md).

## Uninstall

1. Close the game and back up any saves you want to keep.
2. Remove the mod's files from the installation folder's `data` directory. If you copied the mod into a previously empty `data` folder, remove that folder. If it contained other files, restore your backup or remove only the files you added.
3. If no other installed mods need local files, change `"PreferLocalFiles": true` back to `false` in `engine.ini`.
4. Start the game and check your saves. The effects of removing the mod from an existing corporation have not been verified.

## Credits

Revolutions Mod "Universus" v1.8 was created by Annothek. Geniuswas published the [English translation](https://github.com/Geniuswas/Anno-2205-Revolutions-Mod-English), on which this fork is based. The upstream README reserves rights to the original creator.

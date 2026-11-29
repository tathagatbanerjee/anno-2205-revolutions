# Anno 2205 Revolutions

Revolutions expands Anno 2205 with new production chains, population needs, buildings, sector effects and Orbit changes. This fork updates the English translation, cleans up configuration issues and adjusts Orbit workshop access.

## Compatibility

- Windows installation of Anno 2205. The mod contains changes for Tundra, Orbit, Frontiers and the free content updates; the complete DLC requirements have not yet been verified.
- The release includes English and German, plus French, Spanish (Spain), Polish and Russian. For each of the four additional languages, 46 changed entries have translations and 102 use the English value, including language-neutral references. These translations have not been independently reviewed or tested in game.
- Back up your saves and any existing installation `data` folder before installing or updating.
- Version 1.9 changes are based on file analysis and have not yet been validated in game.

## Install

1. Download [anno-2205-revolutions-1.9.zip](https://github.com/tathagatbanerjee/anno-2205-revolutions/releases/download/2026.11.29.1/anno-2205-revolutions-1.9.zip) from the [1.9 release](https://github.com/tathagatbanerjee/anno-2205-revolutions/releases/tag/2026.11.29.1). Download the named ZIP, not the automatically generated source-code archives.
2. Extract the ZIP to a short path such as `C:\temp\anno`. It contains a single `data` folder with the mod files.
3. Locate the game's installation folder using Steam's **Properties > Installed Files > Browse**, or the equivalent Ubisoft Connect option. Back up any existing `data` folder and inspect conflicts with other mods before merging.
4. Copy the package's `data` folder into the game installation folder, next to `Bin` and `maindata`.
5. Run the game once if needed, then close it. Open `Documents\Anno 2205\config\engine.ini`; Documents may be under OneDrive.
6. Change `"PreferLocalFiles": false` to `"PreferLocalFiles": true`, save the file and launch the game.

The 1.9 startup text identifies Revolutions and credits Annothek, Geniuswas and this fork. The 1.9 screen has been observed in one local game launch; gameplay and other languages still need testing. Other mods that replace the same files may conflict.

## Gameplay changes

These are configuration findings compared with the selected local game files. Unlock counters are global and other prerequisites may apply. Actual rates, placement and research behavior still need in-game verification. The [detailed comparison](docs/gameplay/changes.md) contains values and open questions.

### Temperate

- Workers and higher tiers gain Organic Food and Energy needs; Operators and above also gain Fine Food, and Executives and Investors gain Sustenance Packs.
- The Organic Food Factory converts Rice and Water into Organic Food; its unlock trigger is 200 Workers. The Health Food Manufactory converts Rice and Fish into Fine Food; its trigger is 2,500 Operators.
- New buildings include solar arrays, small service buildings, a Central Warehouse, an Elevator, fortifications and ornament groups. Bridge construction costs and timers also change.
- The fork restores the base-game Rice unlock in the settlement trigger. The actual unlock and menu behavior remain unverified.

### Arctic

- Protectors gain Fine Food; Scientists gain Fine Food, Sustenance Packs and Thermal Shells. The Scientist consumption list removes Luxury Food and Replicators.
- The Thermal Shell Factory converts Fusion Power Cells and Flax Fibers into Thermal Shells; its trigger is 3,000 Scientists.
- An Arctic solar array and stock market are added. The Community Center's configured Information capacity and active maintenance are doubled, and Arctic ice-drill construction timers change.

### Moon

- Miners and Officers gain Sustenance Packs. The Space Nutrition Factory makes them from Organic Food and Moon Crops, with a trigger at 150 Miners.
- The Aeroponic Farm's configured unlock moves from 150 Officers to 150 Miners. A lunar solar array and stock market are added.
- The fork reduces the Space Nutrition Factory's optional Biocatalysts amount to match comparable food producers. This is a balance choice that needs testing.

### Tundra

- Ecologists gain Fine Food. Field Researchers gain Fine Food, Luxury Food and Replicators, while Stimulants and Quantum Computers are removed from their consumption list; other amounts change.
- Pump and drained-pump costs and timers change. The mod adds a Tundra solar array and stock market, and doubles the Community Center's configured Information capacity and active maintenance.

### Orbit

- Functional workshops gain an optional Sustenance Packs input, and some existing optional-input amounts and modifiers change. Research grants larger module/link kit amounts and changes shield-radius values.
- This fork disables the separate workshop-kit requirement for all five functional workshops. Normal unlocks, astronauts, construction costs and placement rules remain. Whether workshops remain limited by shield coverage or engine rules needs testing.
- Workshop-shaped ornaments are separate from functional workshops and specify zero Knowledge output. The research dependency graph passes a file-level reachability check, but full access and simultaneous effects have not been verified in game.

### Cross-region and Frontiers

- Temperate Synthetics gain Information, Energy, Sustenance Packs and Thermal Shells in their configuration, with other population values adjusted.
- The mod adds and changes sector effects, regional trading and storage entries, and several project timer and construction settings. See the [detailed comparison](docs/gameplay/changes.md) for region-specific effects and exact recorded fields.

## Uninstall

Close the game and back up saves. Remove only the mod files you installed, or restore your prior `data` backup if the folder contained other files. If no other mod needs local files, set `PreferLocalFiles` back to `false`. Removing the mod from an existing corporation has not been verified.

## Development and validation

Run `powershell -NoProfile -File scripts/validate-mod.ps1` from the repository root to check XML and mod-owned include paths. See [architecture](docs/architecture/README.md), [localization](docs/architecture/localization.md), [validation](docs/testing/mod-validation.md) and [outstanding work](working/OUTSTANDING.md). The old mod review is [archived](docs/archive/2026.11.29/mod-review/README.md).

## Credits

Revolutions Mod "Universus" v1.8 was created by Annothek. Geniuswas published the [English translation](https://github.com/Geniuswas/Anno-2205-Revolutions-Mod-English), on which this fork is based. Version 1.9 is maintained in this fork by Tathagat Banerjee. The upstream README reserves rights to the original creator.

## License

This fork is offered under the [MIT License](LICENSE) to the extent of the rights held by its contributors. The license does not grant rights in third-party material: the upstream Revolutions mod, its translation and Anno 2205 game content remain subject to their respective owners' rights. Redistribution permissions for that material have not been verified.

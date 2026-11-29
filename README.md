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

One player reported that the screen did not appear even though the mod was working. As another check, inspect the rice farm's output in a new corporation. That player reported rice with the mod installed and organic food in the base game. [Installation discussion](https://github.com/Geniuswas/Anno-2205-Revolutions-Mod-English/issues/1)

## Gameplay changes

The upstream author describes new resources and production chains, buildings and ornaments, sector effects, balance adjustments and an Orbit DLC rework. The English version also changes several service buildings, water production and solar-panel costs.

The exact changes are being investigated. See the [work-in-progress findings](working/mod-review/findings.md) and [review checklist](working/mod-review/README.md) for the current evidence, including the Space Food Factory and Orbit questions.

## Reported issues

- A player reported that a failed solar-panel placement can leave an invisible collision area. They reported that reloading the game cleared it. [Issue #12](https://github.com/Geniuswas/Anno-2205-Revolutions-Mod-English/issues/12)
- A player reported mod buildings disappearing from an existing save's build menu while remaining available in a new save. The cause is unconfirmed. [Issue #11](https://github.com/Geniuswas/Anno-2205-Revolutions-Mod-English/issues/11)

## Uninstall

1. Close the game and back up any saves you want to keep.
2. Remove the mod's files from the installation folder's `data` directory. If you copied the mod into a previously empty `data` folder, remove that folder. If it contained other files, restore your backup or remove only the files you added.
3. If no other installed mods need local files, change `"PreferLocalFiles": true` back to `false` in `engine.ini`.
4. Start the game and check your saves. The effects of removing the mod from an existing corporation have not been verified.

## Credits

Revolutions Mod "Universus" v1.8 was created by Annothek. Geniuswas published the [English translation](https://github.com/Geniuswas/Anno-2205-Revolutions-Mod-English), on which this fork is based. The upstream README reserves rights to the original creator.

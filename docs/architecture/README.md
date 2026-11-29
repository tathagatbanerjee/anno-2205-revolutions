# Mod architecture

## Game-facing layout

The release package contains a `data` folder copied next to the game's `maindata` folder. With `PreferLocalFiles` enabled, its paths override corresponding game files. Preserve the paths under `data/config/game`, `data/dlc01`, `data/dlc02`, `data/dlc03`, `data/fcp01`, `data/fcp02`, `data/fcp02b` and game graphics paths unless the loader's behavior is established.

The game-facing `data/config/game/asset/objects.xml` includes `data/config/mod/registry.xml`. The registry includes the mod-owned production, stock-market, special-building and Orbit definitions. Their filenames use English names; existing asset GUIDs and internal names are retained. Localized text lives in `data/config/gui`. Graphics configurations can refer to paths within `data/config/mod_graphics` and game archives; those dependencies require separate review.

## Maintaining the mod

- [Asset inventory](asset-inventory.md) indexes the original comparison snapshot by file, asset ID and field.
- [Coverage checklist](coverage-checklist.md) records the first review of that snapshot, not proof of in-game behavior.
- [Mod path map](mod-paths.md) maps historical mod paths to the current registry paths.
- [Comparison method](comparison-method.md) records baseline assumptions and the limits of the analysis.
- [Gameplay changes](../gameplay/changes.md) explains current file-level findings.
- [Outstanding work](../../working/OUTSTANDING.md) lists remaining tasks.

The local extraction and raw machine-readable comparison contain game-owned research material and are kept outside the repository. Verify redistribution rights before publishing game files or raw comparisons. Changes to mod paths must update the registry and pass [mod validation](../testing/mod-validation.md). XML validation cannot establish that the game loads a file or interprets its values as expected.

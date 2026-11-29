# Outstanding work

This list contains work still open for the current fork. Completed fixes and the evidence behind them are in the [archived mod review](../docs/archive/2026.11.29/mod-review/README.md).

## Configuration and documentation

- [ ] Investigate the English startup health warning replaced by mod branding; determine whether it is shown elsewhere and preserve it appropriately.
- [ ] Verify archive and localization precedence, installed game version and enabled DLCs; confirm the selected comparison files match the game's effective base configuration.
- [ ] Review remaining localization, non-asset XML structures, includes and graphics references, including the availability of referenced game models and textures.
- [ ] Resolve raw value scales and inherited defaults where possible, and reconcile the player-facing README with the completed review.
- [ ] Review and improve French, Spanish, Polish and Russian translations and their English fallbacks; test language loading and integration in game.
- [ ] Establish redistribution rights for the mod and game-derived localization included in the published 1.9 package.

## Installation and gameplay verification

- [ ] Establish a reliable secondary installation check and verify which localization the game actually loads.
- [ ] Verify the corrected descriptions, sector effects, Rice unlock, building placement and estate cost in game.
- [ ] Test the Space Nutrition Factory's chosen Biocatalysts rate and adjust it if the balance is unsuitable.
- [ ] Verify that multiple functional Orbit workshops can be built within shield coverage and that the full research tree is accessible under normal unlocks and resource costs.
- [ ] Verify that the renamed mod-owned XML paths and registry groups load correctly in game.
- [ ] Verify the effect of the XML cleanup and remaining value assumptions in game, including Orbit kit grants and Heavy Snowfall.

In-game checks require backing up affected game files and saves first. Archive precedence, engine defaults and full research-tree access are not established by XML parsing alone.

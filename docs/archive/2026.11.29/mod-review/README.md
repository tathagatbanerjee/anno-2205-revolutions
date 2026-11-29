# Mod review

> Archived snapshot. Current documentation is in [architecture](../../../architecture/README.md) and [gameplay changes](../../../gameplay/changes.md); remaining work is in [outstanding work](../../../../working/OUTSTANDING.md).

The goal is to document the mod's changes from the base game and investigate reported issues.

## Starting point

The upstream English translation is based on Annothek's Revolutions Universus v1.8. A prior raw file comparison found changes to production, buildings, population, research and sectors. That comparison assumed archive load order and has not been fully interpreted or validated in game.

The earlier raw comparison was removed with the old investigation folder. Regenerate it from the installed game when needed, verify archive load order, and keep extracted game text outside this repository pending review.

The [gameplay comparison](gameplay-comparison.md) summarizes preliminary file findings. The [asset inventory](asset-inventory.md) indexes detected changes by file, asset and field. [Coverage checklist](coverage-checklist.md) tracks the field-by-field audit, the [path map](mod-paths.md) connects original and current mod paths, [method validation](method-validation.md) records baseline and scanner limitations, [findings](findings.md) records evidence, and the [fix and investigation list](fix-list.md) tracks potential corrections and open questions.

## Work to do

- [ ] Record game version, enabled DLCs, mod revision and archive sources.
- [ ] Verify how the game resolves files across its archives and identify the correct base-game versions.
- [ ] Compare assets by identifier, resolve their names and units, and record player-facing changes.
- [ ] Check the Space Nutrition Factory descriptions against its configured inputs and in-game behaviour.
- [ ] Reproduce reported solar-panel placement and missing-building issues before changing behaviour.
- [ ] Document the Orbit changes and distinguish functional workshops from ornaments.
- [ ] Validate proposed fixes with suitable in-game checks and record results.

# Mod review findings

Use a separate entry for each finding. Include evidence, unresolved questions and test results so that file observations and confirmed gameplay remain distinguishable.

## Finding template

- **Feature or issue**
- **Status** — reported, observed in files, reproduced in game, or verified fixed
- **Game version and DLCs**
- **Mod revision**
- **Base-game archive and asset ID**
- **Mod file and asset ID**
- **Observed difference**
- **Reproduction and result**
- **Remaining questions and sources**

## Space Food Factory inputs

- **Status** — observed in files, pending in-game verification.
- **Mod revision** — upstream commit `9e6cc22c428ca3e12a98a04d2ac6d4505d7e5360`.
- **Mod files** — `data/config/mod/earth/neueproduktion/produktion.xml` and `data/config/gui/texts_english.xml`.
- **Observed difference** — the factory definition lists `organicfood` and `MoonCrops` as inputs. English descriptions mention organic food and moon ice in one place, and rice and moon ice in another.
- **Remaining questions** — confirm which text the game displays, the displayed names of the configured inputs, and actual production in game.

## Orbit limits

- **Status** — observed in files and reported by players, pending in-game verification.
- **Mod revision** — upstream commit `9e6cc22c428ca3e12a98a04d2ac6d4505d7e5360`.
- **Mod files** — `data/dlc02/config/game/asset/science.xml`, `objects.xml`, and `data/config/mod/orbit/ornamente.xml`.
- **Observed difference** — the mod increases certain shield-radius research values and retains build-permission requirements. Players report that additional workshop-shaped ornaments do not generate expertise.
- **Remaining questions and sources** — verify module kit grants, functional workshop limits and ornaments in game. [Player discussion](https://www.reddit.com/r/anno/comments/1btaeq9/anno_2205_revolution_all_orbital_modules/)
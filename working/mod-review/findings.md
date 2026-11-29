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

## Space Nutrition Factory inputs

- **Status** — observed in files, pending in-game verification.
- **Mod revision** — upstream commit `9e6cc22c428ca3e12a98a04d2ac6d4505d7e5360`.
- **Mod files** — `data/config/mod/earth/neueproduktion/produktion.xml` and `data/config/gui/texts_english.xml`.
- **Observed difference** — the factory definition lists `organicfood` and `MoonCrops` as inputs. Its `BuildingDescriptionText` points to `14500082`, whose original English text said organic food and moon ice. The fork now names Moon Crops in both English and German descriptions. Entry `103482` says rice and moon ice; the selected base-game text asset identifies it as a Vacuum packing station object-menu description, and no direct link from the mod factory was found. The text is unchanged from the selected baseline.
- **Name resolution** — `MoonCrops` maps to good `2001252`, named Moon Crops in the mod's English localization.
- **Remaining questions** — confirm which factory description the game displays and actual production in game.

## Orbit limits

- **Status** — observed in files and reported by players, pending in-game verification.
- **Mod revision** — upstream commit `9e6cc22c428ca3e12a98a04d2ac6d4505d7e5360`.
- **Mod files** — `data/dlc02/config/game/asset/science.xml`, `objects.xml`, and `data/config/mod/orbit/ornamente.xml`.
- **Observed difference** - upstream increases some shield-radius research values but retains workshop-kit requirements. The fork disables the workshop-kit requirement on all five functional workshops at the user's request; gameplay remains unverified.
- **Workshop inputs** — all five functional workshop definitions add Sustenance Packs under `FactoryOptionalInputPredefined`. Their astronaut input and base Knowledge output match the extracted baseline. Existing optional-input output modifiers change from `409600` to `327680` in the compared definitions, while Sustenance Packs use `167936`.
- **Ornament definitions** - all five workshop-shaped ornaments specify raw astronaut input `40960` and Knowledge output `0`. Their original cost definitions omit `RequiresBuildPermission`; the functional workshops now explicitly set it to `0` in this fork.
- **Static research check** - 80 research records, 130 OR-prerequisite links and 96 direct research-effect references resolve; a graph traversal reaches all 80 from five root records. This does not check runtime unlocks, costs or shield placement.
- **Remaining questions and sources** - verify actual workshop construction, shield limits and tech-tree access in game. [Player discussion](https://www.reddit.com/r/anno/comments/1btaeq9/anno_2205_revolution_all_orbital_modules/)

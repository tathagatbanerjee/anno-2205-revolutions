# Mod-owned XML path map

The asset inventory and coverage checklist preserve the original comparison paths. The current fork uses the paths below. Only mod-owned include paths were renamed; game-facing override paths and graphics paths were retained. Internal asset identifiers and upstream asset names were not translated.

| Original path | Current path |
| --- | --- |
| `data/config/mod/verteiler.xml` | `data/config/mod/registry.xml` |
| `data/config/mod/arctic/boerse/boerse.xml` | `data/config/mod/arctic/stock-market/stock-market.xml` |
| `data/config/mod/moon/boerse/boerse.xml` | `data/config/mod/moon/stock-market/stock-market.xml` |
| `data/config/mod/tundra/boerse/boerse.xml` | `data/config/mod/tundra/stock-market/stock-market.xml` |
| `data/config/mod/earth/neueproduktion/produktion.xml` | `data/config/mod/earth/production/factories.xml` |
| `data/config/mod/orbit/ornamente.xml` | `data/config/mod/orbit/ornaments.xml` |
| `data/config/mod/special/solaranlage/solaranlage.xml` | `data/config/mod/special/solar-arrays/solar-arrays.xml` |
| `data/config/mod/special/zentrallager/Zentrallager.xml` | `data/config/mod/special/central-warehouse/central-warehouse.xml` |
| `data/config/mod/special/zierelemente/zierelemente.xml` | `data/config/mod/special/ornaments/ornaments.xml` |
| `data/config/mod/special/bushaltestelle/bushaltestelle.xml` | `data/config/mod/special/bus-stop/bus-stop.xml` |
| `data/config/mod/special/laterne/laterne.xml` | `data/config/mod/special/street-lamp/street-lamp.xml` |
| `data/config/mod/special/werbetafel/werbetafel.xml` | `data/config/mod/special/billboard/billboard.xml` |
| `data/config/mod/special/lift/lift.xml` | `data/config/mod/special/elevator/elevator.xml` |
| `data/config/mod/special/trails/trails.xml` | `data/config/mod/special/trials/trials.xml` |
| `data/config/mod/special/mauer_1/mauer_1.xml` | `data/config/mod/special/fortification/fortification.xml` |
| `data/config/mod/special/mauer_2/mauer_2.xml` | `data/config/mod/special/gun-fortification/gun-fortification.xml` |
| `data/config/mod/special/kleines_geschuetz/kleines_geschuetz.xml` | `data/config/mod/special/small-gun-turret/small-gun-turret.xml` |
| `data/config/mod/special/grosses_geschuetz/grosses_geschuetz.xml` | `data/config/mod/special/large-gun-turret/large-gun-turret.xml` |
| `data/config/mod/special/boden_geschuetz/boden_geschuetz.xml` | `data/config/mod/special/gun-emplacement/gun-emplacement.xml` |

The registry is loaded by `data/config/game/asset/objects.xml`. Validate mod-owned includes with [the validation guide](../../docs/testing/mod-validation.md). In-game loading after the rename remains unverified.

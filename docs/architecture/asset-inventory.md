# Asset comparison inventory

This generated inventory records the original 364-record analysis snapshot, before the Rice unlock was restored. It lists identified asset-block differences against the highest-numbered extracted matching game archive from data0 through data18. It is a navigation aid for the ongoing review, not a complete gameplay changelog. Mod-owned paths in this snapshot were later renamed; see the [path map](mod-paths.md).

The scanner only validates captured closed asset blocks. Whole-file validation found malformed XML and unmatched asset openings in some mod files, so this inventory is provisional; see [method validation](comparison-method.md).

Changed field paths identify areas to investigate. New or missing entries are relative to the corresponding file and may have moved between files. Whole-list differences can include unchanged list members. GUI text, changes outside asset blocks, inherited defaults, engine behavior and archive-index precedence are not covered.

## data/config/game/asset/balancing_economy.xml

Baseline data17.rda.

- `2001004` organic food - changed - `Values/Goods/ProductCategoryName`.
- `2001254` fine food - changed - `Values/Goods/ProductCategoryName`.
- `2001053` sustenance packs - changed - `Values/Goods/ProductCategoryName`.
- `2001002` rice - changed - `Values/Standard/IconFilename`.
- `2001262` thermal shells - changed - `Values/Goods/ProductCategoryName`.
- `2002478` IndustryTypesList - changed - `Values/IndustryTypeList/IndustryTypeArray/Agriculture/AssetList/Item`, `Values/IndustryTypeList/IndustryTypeArray/Energy/AssetList/Item`, `Values/IndustryTypeList/IndustryTypeArray/HiTech/AssetList/Item`.

## data/config/game/asset/balancing_population.xml

Baseline data17.rda.

- `2001005` population group earth - changed - `Values/PopulationGroup/Level/Item`, `Values/PopulationGroup/OrnamentalBuildings/Item`.
- `2001006` population group arctic - changed - `Values/PopulationGroup/Level/Item`, `Values/PopulationGroup/OrnamentalBuildings`.
- `2001007` population group moon - changed - `Values/PopulationGroup/Level/Item`, `Values/PopulationGroup/OrnamentalBuildings/Item`.
- `2001008` population level earth 1 - changed - `Values/PopulationLevel/ConsumptionNeeds/Item`.
- `2001009` population level earth 2 - changed - `Values/PopulationLevel/ConsumptionNeeds/Item`.
- `2001010` population level earth 3 - changed - `Values/PopulationLevel/ConsumptionNeeds/Item`.
- `2001011` population level earth 4 - changed - `Values/PopulationLevel/ConsumptionNeeds/Item`.
- `2001017` population level arctic 1 - changed - `Values/PopulationLevel/ConsumptionNeeds/Item`.
- `2001018` population level arctic 2 - changed - `Values/PopulationLevel/ConsumptionNeeds/Item`.
- `2001015` population level moon 1 - changed - `Values/PopulationLevel/ConsumptionNeeds/Item`.
- `2001016` population level moon 2 - changed - `Values/PopulationLevel/ConsumptionNeeds/Item`.

## data/config/game/asset/balancing_unlock_trigger.xml

Baseline data16.rda.

- `2002351` unhide earth goods - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnlockAssets/Item`.
- `2001157` intermediate earth 1.0 - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnhideAssets/Item`, `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnlockAssets/Item`.
- `2002308` intermediate earth 1.1 - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnlockAssets/Item`.
- `2001109` intermediate earth 1.4 - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnlockAssets/Item`.
- `2001106` intermediate earth 2.0 - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnhideAssets/Item`, `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnlockAssets/Item`.
- `2001328` intermediate earth 2.4 - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnlockAssets/Item`.
- `2001081` intermediate earth 3.0 - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnhideAssets/Item`, `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnlockAssets/Item`.
- `2001332` intermediate earth 3.3 - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnlockAssets/Item`.
- `2001082` intermediate earth 4.0 - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnhideAssets/Item`.
- `2001337` intermediate earth 4.3 - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnlockAssets/Item`.
- `2001357` intermediate arctic 1.0 - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnhideAssets/Item`.
- `2001343` intermediate arctic 1.4 - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnlockAssets/Item`.
- `2001358` intermediate arctic 2.0 - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnhideAssets/Item`.
- `2001361` intermediate arctic 2.5 - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnlockAssets/Item`.
- `2001362` intermediate moon 1.0 - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnhideAssets/Item`.
- `2001365` intermediate moon 1.4 - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnlockAssets/Item`.
- `2001114` intermediate moon 2.0 - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnhideAssets/Item`.
- `2001366` intermediate moon 2.1 - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnlockAssets/Item`.

## data/config/game/asset/items.xml

Baseline data17.rda.

- `6000567` Uplay Resource Package - changed - `Values/ResourcePackage/Resources/Item`.

## data/config/game/asset/objects/buildings.xml

Baseline data17.rda.

- `1000005` residence tier01 earth - changed - `Values/Upgradable/UpgradeCost/Credits`.
- `1000152` residence tier02 earth - changed - `Values/Upgradable/UpgradeCost/Credits`.
- `1000153` residence tier03 earth - changed - `Values/Upgradable/UpgradeCost/Credits`.
- `1000151` residence tier01 earth estate - changed - `Values/Upgradable/UpgradeCost/Credits`.
- `1000192` residence tier02 earth estate - changed - `Values/Upgradable/UpgradeCost/Credits`.
- `1000193` residence tier03 earth estate - changed - `Values/Upgradable/UpgradeCost/Credits`.
- `1000194` residence tier04 earth estate - changed - `Values/Upgradable/UpgradeCost`, `Values/Upgradable/UpgradeItemCost/Item`.
- `1000181` public earth 02 - changed - `Values/Blocking`.
- `1000169` production agriculture earth facility 01 - changed - `Values/Building/BuildingDescriptionText`, `Values/Standard/IconFilename`.
- `1000364` production agriculture earth facility module 01 tier 01 - changed - `Values/Standard/IconFilename`.
- `1000123` logistic earth - changed - `Values/Object/Variations/Item`.
- `1003351` FireworksFountain - changed - `Values/Object/Variations/Item`.
- `1001297` monumental bridge earth 01 01 - changed - `Values/Cost/GoodsCosts`.
- `1001298` monumental bridge earth 01 02 - changed - `Values/Cost/GoodsCosts`.
- `1001299` monumental bridge earth 01 03 - changed - `Values/Cost/GoodsCosts`.
- `1001300` monumental bridge earth 01 04 - changed - `Values/Cost/GoodsCosts`.
- `1001301` monumental bridge earth 01 05 - changed - `Values/Cost/GoodsCosts`.
- `1001302` monumental bridge earth 01 06 - changed - `Values/Cost/GoodsCosts`, `Values/Cost/ItemCosts/Item/Amount`.
- `1000247` residence tier01 arctic estate - changed - `Values/Upgradable/UpgradeCost/Credits`.
- `1000245` public arctic 01 - changed - `Values/Logistic/LogisticCapacity/BasicNeed1/Capacity`, `Values/Maintenance/ActiveCosts/Item`, `Values/Object/Variations/Item`.
- `1000267` logistic arctic - changed - `Values/Object/Variations/Item`.
- `1000190` production food moon facility 01 - changed - `Values/Cost/GoodsCosts/Credits/Amount`, `Values/Cost/ItemCosts`.
- `1000395` production energy moon facility module 02 tier 01 - changed - `Values/Cost/GoodsCosts/Credits/Amount`, `Values/Cost/GoodsCosts/TitaniumPlating/Amount`, `Values/Cost/ItemCosts`.
- `1000185` logistic moon - changed - `Values/Object/Variations/Item`.

## data/config/game/asset/objects.xml

Baseline data10.rda.

- `1001521` Dying Object - changed - `Values/Dying/DeathEffectDuration`.

## data/config/game/asset/objects_editor.xml

Baseline data17.rda.

- `1001283` slot monumental bridge earth 01 01 - changed - `Values/SimulatedUpgrade/ProductCosts/Biopolymers/Amount`, `Values/SimulatedUpgrade/ProductCosts/Robots`, `Values/SimulatedUpgrade/ProductCosts/Workforce`, `Values/SimulatedUpgrade/UpgradeTime`.
- `1001285` slot monumental bridge earth 01 02 - changed - `Values/SimulatedUpgrade/ProductCosts/Biopolymers/Amount`, `Values/SimulatedUpgrade/ProductCosts/Robots`, `Values/SimulatedUpgrade/ProductCosts/Workforce`, `Values/SimulatedUpgrade/UpgradeTime`.
- `1001286` slot monumental bridge earth 01 03 - changed - `Values/SimulatedUpgrade/ProductCosts/Biopolymers/Amount`, `Values/SimulatedUpgrade/ProductCosts/Robots`, `Values/SimulatedUpgrade/ProductCosts/Workforce`, `Values/SimulatedUpgrade/UpgradeTime`.
- `1001287` slot monumental bridge earth 01 04 - changed - `Values/SimulatedUpgrade/ProductCosts/Biopolymers/Amount`, `Values/SimulatedUpgrade/ProductCosts/Robots`, `Values/SimulatedUpgrade/ProductCosts/Workforce`, `Values/SimulatedUpgrade/UpgradeTime`.
- `1001288` slot monumental bridge earth 01 05 - changed - `Values/SimulatedUpgrade/ProductCosts/Biopolymers/Amount`, `Values/SimulatedUpgrade/ProductCosts/Robots`, `Values/SimulatedUpgrade/ProductCosts/Workforce`, `Values/SimulatedUpgrade/UpgradeTime`.
- `1001289` slot monumental bridge earth 01 06 - changed - `Values/SimulatedUpgrade/ProductCosts/Biopolymers/Amount`, `Values/SimulatedUpgrade/ProductCosts/Robots`, `Values/SimulatedUpgrade/ProductCosts/Workforce`, `Values/SimulatedUpgrade/UpgradeTime`.

## data/config/game/asset/profiles.xml

Baseline data17.rda.

- `4` Earth Trader - changed - `Values/Trader/Tradingpool/Item`.
- `5` Arctic Trader - changed - `Values/Trader/Tradingpool/Item`.
- `6` Moon Trader - changed - `Values/Trader/Tradingpool/Item`.

## data/config/game/asset/regions.xml

Baseline data17.rda.

- `5000000` Earth - changed - `Values/Region/CentralStorageGoods/Item`.
- `5000001` Arctic - changed - `Values/Region/CentralStorageGoods/Item`.
- `5000002` Moon - changed - `Values/Region/CentralStorageGoods/Item`.

## data/config/game/asset/session_story_quests.xml

Baseline data17.rda.

- `3002613` SSQ E2-P1-Q2 SUS Residences - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002615` SSQ E2-P1-Q4 SUS Drinks - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002620` SSQ E2-P2-Q2 SUS Police - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3003017` SSQ E2-P2-Q4 SUS Workforce - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002625` SSQ E2-P3-Q2 SUS Energy - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3003020` SSQ E2-P3-Q4 SUS Titanium - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002025` SSQ E5-P1-Q2 SUS Workforce - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002027` SSQ E5-P1-Q4 SUS Energy - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002576` SSQ E5-P2-Q2 SUS Logistic - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3003005` SSQ E5-P2-Q4 SUS Construct-o-Bots - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3003006` SSQ E5-P3-Q2 SUS Police Stations - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002029` SSQ E5-P3-Q5 SUS Credits - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3003009` SSQ E5-P3-Q7 SUS LVL2 Population - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002628` SSQ E6-P1-Q2 SUS Credits - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002630` SSQ E6-P1-Q4 SUS Biopolymers - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002999` SSQ E6-P2-Q2 SUS Credits - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002635` SSQ E6-P2-Q4 SUS Workforce - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3003001` SSQ E6-P3-Q1 SUS Qubit Processors - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3003002` SSQ E6-P3-Q3 SUS Energy - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002640` SSQ E6-P3-Q5 SUS Population - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002643` SSQ A3-P1-Q2 SUS Scientists Population - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002645` SSQ A3-P1-Q4 SUS Energy - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002650` SSQ A3-P2-Q2 SUS Microchips - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3003023` SSQ A3-P2-Q4 SUS Neuroimplants - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002655` SSQ A3-P3-Q2 SUS Laboratory - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3003026` SSQ A3-P3-Q4 SUS Energy - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002658` SSQ A2-P1-Q2 SUS Low Population - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002660` SSQ A2-P1-Q4 SUS Aluminium - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002665` SSQ A2-P2-Q2 SUS Materials - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3003027` SSQ A2-P2-Q4 SUS Scientist Experts - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002670` SSQ A2-P3-Q2 SUS Overpower - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3003030` SSQ A2-P3-Q4 SUS Workforce - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002675` SSQ A1-P1-Q2 SUS Scientists - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002677` SSQ A1-P1-Q4 SUS Energy - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002682` SSQ A1-P2-Q3 SUS Superalloys - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002928` SSQ A1-P2-Q5 SUS Methane Ice - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002687` SSQ A1-P3-Q2 SUS Cantine - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002934` SSQ A1-P3-Q4 SUS Scientists - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002690` SSQ M1-P1-Q2 SUS Logistic - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002692` SSQ M1-P1-Q4 SUS Additional Materials - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002697` SSQ M1-P1-Q2 SUS Food Packs - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3003032` SSQ M1-P2-Q4 SUS Energy - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002702` SSQ M1-P3-Q2 SUS Hospitals - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3003034` SSQ M1-P3-Q4 SUS Officers - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002705` SSQ M2-P1-Q2 SUS Workforce - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002707` SSQ M2-P1-Q4 SUS Titanium - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002712` SSQ M2-P2-Q2 SUS Health Centres - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3003037` SSQ M2-P2-Q4 SUS Miners - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002717` SSQ M2-P3-Q2 SUS Officers - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3003039` SSQ M2-P3-Q4 SUS Energy - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002720` SSQ M3-P1-Q2 SUS Service Personnel - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002722` SSQ M3-P1-Q4 SUS Population - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002727` SSQ M3-P2-Q2 SUS Enhancers - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3003042` SSQ M3-P2-Q4 SUS Construct-o-Bots - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3002732` SSQ M3-P3-Q2 SUS Natural Food - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3003043` SSQ M3-P3-Q4 SUS Beef - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `3003045` SSQ M3-P3-Q6 SUS Energy - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.

## data/config/game/asset/video.xml

Baseline data13.rda.

- `9900033` Movie Intro Ubi - changed - `Values/Video/CanBeSkipped`, `Values/Video/FadeOutDuration`.
- `9900000` Movie Intro Bluebyte - changed - `Values/Video/FadeOutDuration`.
- `9900063` Movie Intro Anno - changed - `Values/Video/FadeOutDuration`.
- `9900064` Movie Intro SAM - changed - `Values/Video/FadeOutDuration`.
- `9900062` Movie Intro Space Program - changed - `Values/Video/FadeOutDuration`.
- `9900056` Movie Act I - Intro Act I - changed - `Values/Video/FadeOutDuration`.
- `9900036` Movie Act I - Intro Orbital Watch - changed - `Values/Video/FadeOutDuration`.
- `9900035` Movie Act I - Space Elevator - changed - `Values/Video/CanBeSkipped`, `Values/Video/FadeOutDuration`.
- `9900037` Movie Act II - Intro Act II - changed - `Values/Video/FadeOutDuration`.
- `9900051` Movie Act II - Attack on Climate Stabilizer - changed - `Values/Video/CanBeSkipped`, `Values/Video/FadeOutDuration`.
- `9900028` Movie Act II - Rocket Start - changed - `Values/Video/FadeOutDuration`.
- `9900058` Movie Act III - Intro Act III - changed - `Values/Video/FadeOutDuration`.
- `9900053` Movie Act III - Space Port Moon - changed - `Values/Video/FadeOutDuration`.
- `9900060` Movie Act III - Outro Act III - changed - `Values/Video/FadeOutDuration`.
- `9900057` Movie Act IV - Mars Teaser - changed - `Values/Video/FadeOutDuration`.

## data/config/mod/arctic/boerse/boerse.xml

Baseline no matching extracted file.

- `14999992` stock market arctic - not-in-same-baseline-file.

## data/config/mod/earth/neueproduktion/produktion.xml

Baseline no matching extracted file.

- `14100080` Sushi Manufaktur - not-in-same-baseline-file.
- `14100082` Spacefood Fabrik - not-in-same-baseline-file.
- `14100084` Thermalhüllenfabrik - not-in-same-baseline-file.
- `14100088` Biokost - not-in-same-baseline-file.
- `14400080` Sushi Module - not-in-same-baseline-file.
- `14400082` Modul Nahrungspack - not-in-same-baseline-file.
- `14400084` Modul Thermalhüllen - not-in-same-baseline-file.
- `14400088` Module Biokost Fabrik - not-in-same-baseline-file.

## data/config/mod/moon/boerse/boerse.xml

Baseline no matching extracted file.

- `14999996` stock market arctic - not-in-same-baseline-file.

## data/config/mod/orbit/ornamente.xml

Baseline no matching extracted file.

- `20008028` orbit laboratory 01 - not-in-same-baseline-file.
- `20008030` orbit laboratory 02 - not-in-same-baseline-file.
- `20008032` orbit laboratory 03 - not-in-same-baseline-file.
- `20008034` orbit laboratory 04 - not-in-same-baseline-file.
- `20008036` orbit laboratory 05 - not-in-same-baseline-file.

## data/config/mod/special/boden_geschuetz/boden_geschuetz.xml

Baseline no matching extracted file.

- `14100114` public earth 01 - not-in-same-baseline-file.

## data/config/mod/special/bushaltestelle/bushaltestelle.xml

Baseline no matching extracted file.

- `14100100` Bushaltestelle - not-in-same-baseline-file.

## data/config/mod/special/grosses_geschuetz/grosses_geschuetz.xml

Baseline no matching extracted file.

- `14100116` public earth 01 - not-in-same-baseline-file.

## data/config/mod/special/kleines_geschuetz/kleines_geschuetz.xml

Baseline no matching extracted file.

- `14100118` public earth 01 - not-in-same-baseline-file.

## data/config/mod/special/laterne/laterne.xml

Baseline no matching extracted file.

- `14100104` public earth 01 - not-in-same-baseline-file.

## data/config/mod/special/lift/lift.xml

Baseline no matching extracted file.

- `14100106` logistic earth - not-in-same-baseline-file.

## data/config/mod/special/mauer_1/mauer_1.xml

Baseline no matching extracted file.

- `14100110` public earth 01 - not-in-same-baseline-file.

## data/config/mod/special/mauer_2/mauer_2.xml

Baseline no matching extracted file.

- `14100112` public earth 01 - not-in-same-baseline-file.

## data/config/mod/special/solaranlage/solaranlage.xml

Baseline no matching extracted file.

- `14100092` Solaranlage Erde - not-in-same-baseline-file.
- `14100094` Solaranlage Arktis - not-in-same-baseline-file.
- `14100096` Solaranlage Mond - not-in-same-baseline-file.
- `14100098` Solaranlage Tundra - not-in-same-baseline-file.

## data/config/mod/special/trails/trails.xml

Baseline no matching extracted file.

- `14100108` public earth 04 - not-in-same-baseline-file.

## data/config/mod/special/werbetafel/werbetafel.xml

Baseline no matching extracted file.

- `14100102` public earth 01 - not-in-same-baseline-file.

## data/config/mod/special/zentrallager/Zentrallager.xml

Baseline no matching extracted file.

- `14100090` Zentrallager - not-in-same-baseline-file.

## data/config/mod/special/zierelemente/zierelemente.xml

Baseline no matching extracted file.

- `20008000` Personen - not-in-same-baseline-file.
- `20008002` Zierelemente - not-in-same-baseline-file.
- `20008004` Zierelemente - not-in-same-baseline-file.
- `20008006` lampen - not-in-same-baseline-file.
- `20008008` zäune etc - not-in-same-baseline-file.
- `20008010` Büsche Bäumer Gräser - not-in-same-baseline-file.
- `20008012` wildlife - not-in-same-baseline-file.
- `20008014` Werbetafeln - not-in-same-baseline-file.
- `20008016` steine - not-in-same-baseline-file.
- `20008018` minenzubehör - not-in-same-baseline-file.
- `20008020` parkteile - not-in-same-baseline-file.
- `20008024` HQ + Module - not-in-same-baseline-file.
- `20008022` Zier Raumhäfen - not-in-same-baseline-file.
- `20008026` Zier Militär - not-in-same-baseline-file.

## data/config/mod/tundra/boerse/boerse.xml

Baseline no matching extracted file.

- `14999994` stock market arctic - not-in-same-baseline-file.

## data/dlc01/config/game/asset/balancing.xml

Baseline data17.rda.

- `7000000` population group tundra - changed - `Values/PopulationGroup/Level/Item`, `Values/PopulationGroup/OrnamentalBuildings`.
- `7000001` population level tundra 1 - changed - `Values/PopulationLevel/ConsumptionNeeds/Item`.
- `7000002` population level tundra 2 - changed - `Values/PopulationLevel/ConsumptionNeeds/Item`.
- `7000056` intermediate tundra 1.0 - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnhideAssets/Item`.
- `7001358` intermediate tundra 1.3 - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnlockAssets/Item`.

## data/dlc01/config/game/asset/objects.xml

Baseline data17.rda.

- `7000007` residence tier01 tundra estate - changed - `Values/Upgradable/UpgradeCost/Credits`.
- `7000012` public tundra 01 - changed - `Values/Logistic/LogisticCapacity/BasicNeed1/Capacity`, `Values/Maintenance/ActiveCosts/Item`.
- `7000036` logistic tundra - changed - `Values/Object/Variations/Item`.
- `7001400` tundra pump slot 01 - changed - `Values/SimulatedUpgrade/ProductCosts/Aluminum`, `Values/SimulatedUpgrade/ProductCosts/Robots`, `Values/SimulatedUpgrade/ProductCosts/Superalloys`, `Values/SimulatedUpgrade/UpgradeTime`.
- `7001401` tundra pump slot 02 - changed - `Values/SimulatedUpgrade/ProductCosts/Robots/Amount`, `Values/SimulatedUpgrade/ProductCosts/Superalloys/Amount`, `Values/SimulatedUpgrade/UpgradeTime`.
- `7001402` tundra pump slot 03 - changed - `Values/SimulatedUpgrade/ProductCosts/Robots/Amount`, `Values/SimulatedUpgrade/ProductCosts/Superalloys`, `Values/SimulatedUpgrade/ProductCosts/Titanium`, `Values/SimulatedUpgrade/UpgradeTime`.
- `7001403` tundra pump slot 04 - changed - `Values/SimulatedUpgrade/ProductCosts/Robots/Amount`, `Values/SimulatedUpgrade/ProductCosts/Superalloys`, `Values/SimulatedUpgrade/ProductCosts/TitaniumPlating`, `Values/SimulatedUpgrade/UpgradeTime`.
- `7001404` tundra pump slot 05 - changed - `Values/SimulatedUpgrade/ProductCosts/Robots/Amount`, `Values/SimulatedUpgrade/ProductCosts/Superalloys`, `Values/SimulatedUpgrade/ProductCosts/Titanium`, `Values/SimulatedUpgrade/UpgradeTime`.
- `7001405` tundra pump slot 06 - changed - `Values/SimulatedUpgrade/ProductCosts/Robots/Amount`, `Values/SimulatedUpgrade/ProductCosts/Superalloys/Amount`, `Values/SimulatedUpgrade/UpgradeTime`.
- `7001406` tundra pump slot 07 - changed - `Values/SimulatedUpgrade/ProductCosts/Aluminum`, `Values/SimulatedUpgrade/ProductCosts/Robots`, `Values/SimulatedUpgrade/ProductCosts/Superalloys`, `Values/SimulatedUpgrade/UpgradeTime`.
- `7001407` tundra pump 01 - changed - `Values/Cost/ItemCosts/Item`, `Values/SimulatedUpgrade/ProductCosts/Energy/Amount`, `Values/SimulatedUpgrade/ProductCosts/Workforce`, `Values/SimulatedUpgrade/UpgradeTime`.
- `7001408` tundra pump 02 - changed - `Values/Cost/ItemCosts/Item`, `Values/SimulatedUpgrade/ProductCosts/Energy/Amount`, `Values/SimulatedUpgrade/ProductCosts/Workforce`, `Values/SimulatedUpgrade/UpgradeTime`.
- `7001409` tundra pump 03 - changed - `Values/Cost/ItemCosts/Item`, `Values/SimulatedUpgrade/ProductCosts/Workforce`, `Values/SimulatedUpgrade/UpgradeTime`.
- `7001410` tundra pump 04 - changed - `Values/Cost/ItemCosts/Item`, `Values/SimulatedUpgrade/ProductCosts/Energy/Amount`, `Values/SimulatedUpgrade/ProductCosts/Workforce`, `Values/SimulatedUpgrade/UpgradeTime`.
- `7001411` tundra pump 05 - changed - `Values/Cost/ItemCosts/Item`, `Values/SimulatedUpgrade/ProductCosts/Workforce`, `Values/SimulatedUpgrade/UpgradeTime`.
- `7001412` tundra pump 06 - changed - `Values/Cost/ItemCosts/Item`, `Values/SimulatedUpgrade/ProductCosts/Energy/Amount`, `Values/SimulatedUpgrade/ProductCosts/Workforce`, `Values/SimulatedUpgrade/UpgradeTime`.
- `7001413` tundra pump 07 - changed - `Values/Cost/ItemCosts/Item`, `Values/SimulatedUpgrade/ProductCosts/Energy/Amount`, `Values/SimulatedUpgrade/ProductCosts/Workforce`, `Values/SimulatedUpgrade/UpgradeTime`.
- `7001414` tundra drained pump 01 - changed - `Values/Cost/GoodsCosts`, `Values/Cost/ItemCosts/Item/Amount`, `Values/Cost/ItemCosts/Item/Ingredient`.
- `7001415` tundra drained pump 02 - changed - `Values/Cost/GoodsCosts`, `Values/Cost/ItemCosts/Item/Amount`, `Values/Cost/ItemCosts/Item/Ingredient`.
- `7001416` tundra drained pump 03 - changed - `Values/Cost/GoodsCosts`, `Values/Cost/ItemCosts/Item/Amount`, `Values/Cost/ItemCosts/Item/Ingredient`.
- `7001417` tundra drained pump 04 - changed - `Values/Cost/GoodsCosts`, `Values/Cost/ItemCosts/Item/Amount`, `Values/Cost/ItemCosts/Item/Ingredient`.
- `7001418` tundra drained pump 05 - changed - `Values/Cost/GoodsCosts`, `Values/Cost/ItemCosts/Item/Amount`, `Values/Cost/ItemCosts/Item/Ingredient`.
- `7001419` tundra drained pump 06 - changed - `Values/Cost/GoodsCosts`, `Values/Cost/ItemCosts/Item/Amount`, `Values/Cost/ItemCosts/Item/Ingredient`.
- `7001420` tundra drained pump 07 - changed - `Values/Cost/GoodsCosts`, `Values/Cost/ItemCosts/Item/Amount`, `Values/Cost/ItemCosts/Item/Ingredient`.

## data/dlc01/config/game/asset/regions.xml

Baseline data16.rda.

- `7000010` Tundra - changed - `Values/Region/AllowedWeather`.

## data/dlc01/config/game/asset/session_story_quest.xml

Baseline data17.rda.

- `7000207` SSQ T1-P1-Q2 SUS Workforce - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `7000208` SSQ T1-P1-Q5 SUS Methane - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `7000209` SSQ T1-P2-Q3 SUS Logistic - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `7000210` SSQ T1-P2-Q5 SUS Energy - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `7000211` SSQ T1-P3-Q3 SUS Vitapills - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `7000212` SSQ T1-P3-Q5 SUS Laboratories - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `7000214` SSQ T1-P3-Q9 SUS 2nd Workforce - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.

## data/dlc02/config/game/asset/balancing.xml

Baseline data16.rda.

- `12000027` population group orbit - changed - `Values/PopulationGroup/OrnamentalBuildings`.
- `12000479` Unhide Orbit Modules - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnhideAssets/Item`.
- `12000474` Unlock Agriculture Laboratory - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnlockAssets/Item`.
- `12000475` Unlock Biotech Laboratory - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnlockAssets/Item`.
- `12000476` Unlock Electronics Laboratory - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnlockAssets/Item`.
- `12000477` Unlock Energy Laboratory - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnlockAssets/Item`.
- `12000478` Unlock Energy Laboratory - changed - `Values/Trigger/TriggerActions/Item/TriggerAction/Values/ActionUnlockAsset/UnlockAssets/Item`.

## data/dlc02/config/game/asset/objects.xml

Baseline data17.rda.

- `12000015` orbit laboratory 01 - changed - `Values/FactoryOptionalInputPredefined/PredefinedOptionalInput/Item`.
- `12000016` orbit laboratory 02 - changed - `Values/FactoryOptionalInputPredefined/PredefinedOptionalInput/Item`.
- `12000017` orbit laboratory 03 - changed - `Values/FactoryOptionalInputPredefined/PredefinedOptionalInput/Item`.
- `12000041` orbit laboratory 04 - changed - `Values/FactoryOptionalInputPredefined/PredefinedOptionalInput/Item`.
- `12000042` orbit laboratory 05 - changed - `Values/FactoryOptionalInputPredefined/PredefinedOptionalInput/Item`.

## data/dlc02/config/game/asset/science.xml

Baseline data17.rda.

- `12000269` Active Effect Agriculture 07a - changed - `Values/ScienceEffect/ScienceIncreasedIncomeForTradedGoods/Item`.
- `12013070` Active Effect Agriculture 07b - changed - `Values/ScienceEffect/ScienceIncreasedIncomeForTradedGoods/Item`, `Values/ScienceEffect/ScienceReducedTradeExpenseForGoods/Item`.
- `12000275` Active Effect Agriculture 10 - changed - `Values/PopulationUpgrade/ProductInputFactor/Item`.
- `12000277` Active Effect Agriculture 11 - changed - `Values/PopulationUpgrade/ProductInputFactor/Item`.
- `12000293` Active Effect Biotech 10 - changed - `Values/PopulationUpgrade/ProductInputFactor/Item`.
- `12000305` Active Effect Electronics 07a - changed - `Values/ScienceEffect/ScienceReducedTradeExpenseForGoods/Item`.
- `12000347` Active Effect Heavy Industry 10 - changed - `Values/PopulationUpgrade/ProductInputFactor/Item`.
- `12000369` Permanent Effect Agriculture - Biotech 01 - changed - `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12000371` Permanent Effect Agriculture - Biotech 03 - changed - `Values/ScienceEffect/IncreaseOrbitBuildRadius`, `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12000373` Permanent Effect Agriculture - Biotech 05 - changed - `Values/ScienceEffect/IncreaseOrbitBuildRadius`, `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12013522` Permanent Effect Agriculture - Biotech Vehicle 02 - changed - `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12013523` Permanent Effect Agriculture - Biotech Vehicle 03 - changed - `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12000388` Permanent Effect Biotech - Electronics 02 - changed - `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12000389` Permanent Effect Biotech - Electronics 03 - changed - `Values/ScienceEffect/IncreaseOrbitBuildRadius`, `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12000390` Permanent Effect Biotech - Electronics 04 - changed - `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12000391` Permanent Effect Biotech - Electronics 05 - changed - `Values/ScienceEffect/IncreaseOrbitBuildRadius`.
- `12013525` Permanent Effect Biotech - Electronics Vehicle 02 - changed - `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12013524` Permanent Effect Biotech - Electronics Vehicle 03 - changed - `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12000405` Permanent Effect Electronics - Energy 01 - changed - `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12000407` Permanent Effect Electronics - Energy 03 - changed - `Values/ScienceEffect/IncreaseOrbitBuildRadius`, `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12000409` Permanent Effect Electronics - Energy 05 - changed - `Values/ScienceEffect/IncreaseOrbitBuildRadius`, `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12013526` Permanent Effect Electronics - Energy Vehicle 02 - changed - `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12013527` Permanent Effect Electronics - Energy Vehicle 03 - changed - `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12000424` Permanent Effect Energy - Heavy Industry 02 - changed - `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12000425` Permanent Effect Energy - Heavy Industry 03 - changed - `Values/ScienceEffect/IncreaseOrbitBuildRadius`, `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12000426` Permanent Effect Energy - Heavy Industry 04 - changed - `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12000427` Permanent Effect Energy - Heavy Industry 05 - changed - `Values/ScienceEffect/IncreaseOrbitBuildRadius`.
- `12013528` Permanent Effect Energy - Heavy Industry Vehicle 02 - changed - `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12013529` Permanent Effect Energy - Heavy Industry Vehicle 03 - changed - `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12000441` Permanent Effect Heavy Industry - Agriculture 01 - changed - `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12000443` Permanent Effect Heavy Industry - Agriculture 03 - changed - `Values/ScienceEffect/IncreaseOrbitBuildRadius`, `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12000445` Permanent Effect Heavy Industry - Agriculture 05 - changed - `Values/ScienceEffect/IncreaseOrbitBuildRadius`, `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12013530` Permanent Effect Heavy Industry - Agriculture Vehicle 02 - changed - `Values/ScienceEffect/ScienceGiftedResources/Item`.
- `12013531` Permanent Effect Heavy Industry - Agriculture Vehicle 03 - changed - `Values/ScienceEffect/ScienceGiftedResources/Item`.

## data/dlc03/config/game/asset/balancing.xml

Baseline data17.rda.

- `13000393` population level earth 5 - changed - `Values/PopulationLevel/BasicNeeds`, `Values/PopulationLevel/ConsumptionNeeds/Item`, `Values/PopulationLevel/Outputs/Item`.
- `13001051` sculpture unlock - changed - `Values/Trigger/TriggerCondition/Values/ConditionPlayerCounter/Context`, `Values/Trigger/TriggerCondition/Values/ConditionPlayerCounter/CounterAmount`.
- `13001052` solar unlock - changed - `Values/Trigger/TriggerCondition/Values/ConditionPlayerCounter/Context`, `Values/Trigger/TriggerCondition/Values/ConditionPlayerCounter/CounterAmount`.
- `13001053` logo unlock - changed - `Values/Trigger/TriggerCondition/Values/ConditionPlayerCounter/Context`, `Values/Trigger/TriggerCondition/Values/ConditionPlayerCounter/CounterAmount`.

## data/dlc03/config/game/asset/objects.xml

Baseline data17.rda.

- `13000253` arctic ice drill slot 01 - changed - `Values/SimulatedUpgrade/UpgradeTime`.
- `13000394` arctic ice drill slot 02 - changed - `Values/SimulatedUpgrade/UpgradeTime`.
- `13000395` arctic ice drill slot 03 - changed - `Values/SimulatedUpgrade/UpgradeTime`.
- `13000396` arctic ice drill slot 04 - changed - `Values/SimulatedUpgrade/UpgradeTime`.
- `13000397` arctic ice drill slot 05 - changed - `Values/SimulatedUpgrade/UpgradeTime`.
- `13000398` arctic ice drill slot 06 - changed - `Values/SimulatedUpgrade/UpgradeTime`.
- `13000399` arctic ice drill slot 07 - changed - `Values/SimulatedUpgrade/UpgradeTime`.
- `13000400` arctic ice drill slot 08 - changed - `Values/SimulatedUpgrade/UpgradeTime`.
- `13000401` arctic ice drill slot 09 - changed - `Values/SimulatedUpgrade/UpgradeTime`.
- `13000402` arctic ice drill slot 10 - changed - `Values/SimulatedUpgrade/UpgradeTime`.
- `13000254` arctic ice dril 01 - changed - `Values/SimulatedUpgrade/UpgradeTime`.
- `13000403` arctic ice dril 02 - changed - `Values/SimulatedUpgrade/UpgradeTime`.
- `13000404` arctic ice dril 03 - changed - `Values/SimulatedUpgrade/UpgradeTime`.
- `13000405` arctic ice dril 04 - changed - `Values/SimulatedUpgrade/UpgradeTime`.
- `13000406` arctic ice dril 05 - changed - `Values/SimulatedUpgrade/UpgradeTime`.
- `13000407` arctic ice dril 06 - changed - `Values/SimulatedUpgrade/UpgradeTime`.
- `13000408` arctic ice dril 07 - changed - `Values/SimulatedUpgrade/UpgradeTime`.
- `13000409` arctic ice dril 08 - changed - `Values/SimulatedUpgrade/UpgradeTime`.
- `13000410` arctic ice dril 09 - changed - `Values/SimulatedUpgrade/UpgradeTime`.
- `13000411` arctic ice dril 10 - changed - `Values/SimulatedUpgrade/UpgradeTime`.

## data/dlc03/config/game/asset/session_story_quests.xml

Baseline data17.rda.

- `13000082` SSQ E8-P1-Q2 SUS Workers - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `13000084` SSQ E8-P1-Q4 SUS Energy - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `13000089` SSQ E8-P2-Q1 SUS Workforce - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `13000091` SSQ E8-P2-Q3 SUS Logistic - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `13000093` SSQ E8-P2-Q5 SUS Superalloys - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `13000095` SSQ E8-P2-Q7 SUS Executives - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `13000099` SSQ E8-P3-Q2 SUS Bio Enhancers - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `13000103` SSQ E8-P3-Q6 SUS Energy - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `13000105` SSQ E8-P3-Q8 SUS Biopolymers - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.

## data/fcp01/config/game/asset/objects.xml

Baseline data17.rda.

- `10000129` PProj E07 Storehouse - Inactive - changed - `Values/PickupProject/GenerationSpeed`, `Values/PickupProject/StorageLimit`.
- `10000130` PProj E07 Storehouse - Active - changed - `Values/PickupProject/GenerationSpeed`, `Values/PickupProject/StorageLimit`.

## data/fcp01/config/game/asset/quests.xml

Baseline data17.rda.

- `10000090` SSQ E7-P1-Q3 SUS Workforce - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `10000092` SSQ E7-P1-Q5 SUS Cobalt - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `10000096` SSQ E7-P2-Q1 SUS Workers - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `10000098` SSQ E7-P2-Q3 SUS Energy - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `10000101` SSQ E7-P2-Q6 SUS Logistic - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `10000106` SSQ E7-P3-Q2 SUS Titanium - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `10000108` SSQ E7-P3-Q4 SUS Energy - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.
- `10000110` SSQ E7-P3-Q6 SUS Androids - changed - `Values/Quest/WinConditions/Item/Trigger/Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionTimer/TimeLimit`.

## data/fcp02/config/game/asset/balancing.xml

Baseline data15.rda.

- `11000252` statue unhide - changed - `Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Template`, `Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionActiveRegion`, `Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionCorporationDifficulty`.
- `11000253` statue unlock - changed - `Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Template`, `Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionActiveRegion`, `Values/Trigger/SubTriggers/Item/SubTrigger/Values/Trigger/TriggerCondition/Values/ConditionCorporationDifficulty`, `Values/Trigger/TriggerCondition/Values/ConditionPlayerCounter/Context`, `Values/Trigger/TriggerCondition/Values/ConditionPlayerCounter/CounterAmount`.

## data/fcp02b/config/game/asset/objects.xml

Baseline data17.rda.

- `14001650` All Good Production Facilities - changed - `Values/UpgradePool/Pool/Item`.

## data/fcp02b/config/game/asset/quests.xml

Baseline data17.rda.

- `14001513` DQ Player Dominance Biotech - changed - `Values/Quest/OnQuestSucceeded/Values/ActionList/Actions/Item`.
- `14001514` DQ Player Dominance Electronics - changed - `Values/Quest/OnQuestSucceeded/Values/ActionList/Actions/Item`.
- `14001515` DQ Player Dominance Energy - changed - `Values/Quest/OnQuestSucceeded/Values/ActionList/Actions/Item`.
- `14001516` DQ Player Dominance Heavy - changed - `Values/Quest/OnQuestSucceeded/Values/ActionList/Actions/Item`.
- `14001031` DQ Player Dominance Agriculture - changed - `Values/Quest/OnQuestSucceeded/Values/ActionList/Actions/Item`.

## data/fcp02b/config/game/asset/sector_effects.xml

Baseline data17.rda.

- `14001654` High Insolation negative - changed - `Values/Standard/IconFilename`.
- `14001658` Marsh Soil negative - changed - `Values/Standard/IconFilename`.
- `14002104` Flood Plain positive - changed - `Values/Standard/IconFilename`.
- `14002114` Katabatic Winds negative - changed - `Values/Standard/IconFilename`.
- `14002129` Stratospheric Warming positive - changed - `Values/Standard/IconFilename`.
- `14002145` Peak Libration negative - changed - `Values/Standard/IconFilename`.
- `140000019` Reiche Helium-3-Vorkommen - not-in-same-baseline-file.
- `140000020` Tiefe Silikon-Vorkommen - not-in-same-baseline-file.
- `140000022` Tiefe Diamanten-Vorkommen - not-in-same-baseline-file.
- `140000024` Tiefe Titan-Vorkommen - not-in-same-baseline-file.
- `140000026` Naturgas positive - not-in-same-baseline-file.
- `140000028` Naturgas negative - not-in-same-baseline-file.
- `140000030` Nassreisanbau positive - not-in-same-baseline-file.
- `140000032` Nassreisanbau negative - not-in-same-baseline-file.
- `140000034` Edler Tropfen positive - not-in-same-baseline-file.
- `140000036` Edler Tropfen negative - not-in-same-baseline-file.
- `140000038` Tiefes Wasser positive - not-in-same-baseline-file.
- `140000040` Tiefe Wasser negative - not-in-same-baseline-file.
- `140000042` Kuenstliche Intelligenz positive - not-in-same-baseline-file.
- `140000044` Kuenstliche Intelligenz negative - not-in-same-baseline-file.
- `140000046` Hochspannung positive - not-in-same-baseline-file.
- `140000048` Hochspannung negative - not-in-same-baseline-file.
- `140000050` Fachpersonal positive - not-in-same-baseline-file.
- `140000052` Fachpersonal negative - not-in-same-baseline-file.
- `140000054` Klimawandel positive - not-in-same-baseline-file.
- `140000056` Klimawandel negative - not-in-same-baseline-file.
- `140000058` Optimierte Schaltkreise positive - not-in-same-baseline-file.
- `140000060` Optimierte Schaltkreise negative - not-in-same-baseline-file.
- `140000062` Billig Löhne positive - not-in-same-baseline-file.
- `140000064` Billig Löhne negative - not-in-same-baseline-file.
- `140000066` Quantencomputer positive - not-in-same-baseline-file.
- `140000068` Quantencomputer negative - not-in-same-baseline-file.
- `140000070` Anti-G-Werkstätten positive - not-in-same-baseline-file.
- `140000072` Anti-G-Werkstätten negative - not-in-same-baseline-file.
- `140000074` schöner wohnen positive - not-in-same-baseline-file.
- `140000076` schöner wohnen negative - not-in-same-baseline-file.
- `140000078` unberühtes Land positive - not-in-same-baseline-file.
- `140000080` unberühtes Land negative - not-in-same-baseline-file.
- `140000082` Highway Thru Hell positive - not-in-same-baseline-file.
- `140000084` Highway Thru Hell negative - not-in-same-baseline-file.

# Asset review coverage checklist

This checklist tracks the original snapshot of 364 changed, added or missing asset records in [the asset inventory](asset-inventory.md), identified by file and asset ID. The Rice unlock was subsequently restored and ten unresolved references were removed, so a fresh local comparison now reports 363 records; this checklist retains the original record as reviewed history. It is a conservative audit of the existing comparison, not a measure of all mod files or of verified gameplay. The original mod-owned paths were later renamed; see the [path map](mod-paths.md).

- [x] means the detected fields for this record have been reviewed against the local comparison and summarized in the [gameplay comparison](../gameplay/changes.md), with unresolved behavior identified where needed. It does not mean the game behavior has been verified or that a fix has been made.
- [ ] means the record still needs a complete field-by-field audit for this checklist. Some unchecked records already have partial or substantial coverage in the guide.

The comparison uses the highest-numbered matching extracted base-game archive, whose effective precedence still needs verification. Records newly added to a file may be defined elsewhere; inspect their definitions and references. Whole-list changes require checking individual members. GUI text, structures outside asset blocks, omitted source files, inheritance, numeric units and engine behavior are not counted here. Keep extracted game files and full raw diffs outside the repository.

**Provisional:** whole-file XML validation exposed malformed containers and two unmatched asset openings that the block scanner did not report. After XML cleanup, an independent parser count check matches the scanner for all 50 mod files and 31 selected baselines; the post-XML-cleanup rerun reported the same 364 asset changes. A later rerun after restoring Rice and removing the ten references reports 363. This checks counts and recorded fields, not archive priority, omitted content or engine behavior. The audited count tracks review of captured differences, not validation of the files themselves. See [method validation](comparison-method.md).

**Checklist progress: 364 of 364 records audited.** This is a conservative recount, not a percentage of the complete mod analysis.

## Additional coverage outside this checklist

- [ ] Verify archive and localization precedence and identify all relevant game and DLC versions.
- [ ] Complete review of English localization and conflicting or duplicate IDs.
- [ ] Complete review of group structure, includes and other changes outside asset blocks.
- [ ] Resolve inherited defaults, numerical scales and cross-file references where possible.
- [ ] Investigate gaps in the comparison and additional changed mod files or non-asset formats.
- [ ] Reconcile the player-facing README and fix list with the finished review.

## Asset records

### data/config/game/asset/balancing_economy.xml

Baseline: `data17.rda`.

- [x] `2001004` organic food - changed.
- [x] `2001254` fine food - changed.
- [x] `2001053` sustenance packs - changed.
- [x] `2001002` rice - changed.
- [x] `2001262` thermal shells - changed.
- [x] `2002478` IndustryTypesList - changed.

### data/config/game/asset/balancing_population.xml

Baseline: `data17.rda`.

- [x] `2001005` population group earth - changed.
- [x] `2001006` population group arctic - changed.
- [x] `2001007` population group moon - changed.
- [x] `2001008` population level earth 1 - changed.
- [x] `2001009` population level earth 2 - changed.
- [x] `2001010` population level earth 3 - changed.
- [x] `2001011` population level earth 4 - changed.
- [x] `2001017` population level arctic 1 - changed.
- [x] `2001018` population level arctic 2 - changed.
- [x] `2001015` population level moon 1 - changed.
- [x] `2001016` population level moon 2 - changed.

### data/config/game/asset/balancing_unlock_trigger.xml

Baseline: `data16.rda`.

- [x] `2002351` unhide earth goods - changed.
- [x] `2001157` intermediate earth 1.0 - changed.
- [x] `2002308` intermediate earth 1.1 - changed.
- [x] `2001109` intermediate earth 1.4 - changed.
- [x] `2001106` intermediate earth 2.0 - changed.
- [x] `2001328` intermediate earth 2.4 - changed.
- [x] `2001081` intermediate earth 3.0 - changed.
- [x] `2001332` intermediate earth 3.3 - changed.
- [x] `2001082` intermediate earth 4.0 - changed.
- [x] `2001337` intermediate earth 4.3 - changed.
- [x] `2001357` intermediate arctic 1.0 - changed.
- [x] `2001343` intermediate arctic 1.4 - changed.
- [x] `2001358` intermediate arctic 2.0 - changed.
- [x] `2001361` intermediate arctic 2.5 - changed.
- [x] `2001362` intermediate moon 1.0 - changed.
- [x] `2001365` intermediate moon 1.4 - changed.
- [x] `2001114` intermediate moon 2.0 - changed.
- [x] `2001366` intermediate moon 2.1 - changed.

### data/config/game/asset/items.xml

Baseline: `data17.rda`.

- [x] `6000567` Uplay Resource Package - changed.

### data/config/game/asset/objects/buildings.xml

Baseline: `data17.rda`.

- [x] `1000005` residence tier01 earth - changed.
- [x] `1000152` residence tier02 earth - changed.
- [x] `1000153` residence tier03 earth - changed.
- [x] `1000151` residence tier01 earth estate - changed.
- [x] `1000192` residence tier02 earth estate - changed.
- [x] `1000193` residence tier03 earth estate - changed.
- [x] `1000194` residence tier04 earth estate - changed.
- [x] `1000181` public earth 02 - changed.
- [x] `1000169` production agriculture earth facility 01 - changed.
- [x] `1000364` production agriculture earth facility module 01 tier 01 - changed.
- [x] `1000123` logistic earth - changed.
- [x] `1003351` FireworksFountain - changed.
- [x] `1001297` monumental bridge earth 01 01 - changed.
- [x] `1001298` monumental bridge earth 01 02 - changed.
- [x] `1001299` monumental bridge earth 01 03 - changed.
- [x] `1001300` monumental bridge earth 01 04 - changed.
- [x] `1001301` monumental bridge earth 01 05 - changed.
- [x] `1001302` monumental bridge earth 01 06 - changed.
- [x] `1000247` residence tier01 arctic estate - changed.
- [x] `1000245` public arctic 01 - changed.
- [x] `1000267` logistic arctic - changed.
- [x] `1000190` production food moon facility 01 - changed.
- [x] `1000395` production energy moon facility module 02 tier 01 - changed.
- [x] `1000185` logistic moon - changed.

### data/config/game/asset/objects.xml

Baseline: `data10.rda`.

- [x] `1001521` Dying Object - changed.

### data/config/game/asset/objects_editor.xml

Baseline: `data17.rda`.

- [x] `1001283` slot monumental bridge earth 01 01 - changed.
- [x] `1001285` slot monumental bridge earth 01 02 - changed.
- [x] `1001286` slot monumental bridge earth 01 03 - changed.
- [x] `1001287` slot monumental bridge earth 01 04 - changed.
- [x] `1001288` slot monumental bridge earth 01 05 - changed.
- [x] `1001289` slot monumental bridge earth 01 06 - changed.

### data/config/game/asset/profiles.xml

Baseline: `data17.rda`.

- [x] `4` Earth Trader - changed.
- [x] `5` Arctic Trader - changed.
- [x] `6` Moon Trader - changed.

### data/config/game/asset/regions.xml

Baseline: `data17.rda`.

- [x] `5000000` Earth - changed.
- [x] `5000001` Arctic - changed.
- [x] `5000002` Moon - changed.

### data/config/game/asset/session_story_quests.xml

Baseline: `data17.rda`.

- [x] `3002613` SSQ E2-P1-Q2 SUS Residences - changed.
- [x] `3002615` SSQ E2-P1-Q4 SUS Drinks - changed.
- [x] `3002620` SSQ E2-P2-Q2 SUS Police - changed.
- [x] `3003017` SSQ E2-P2-Q4 SUS Workforce - changed.
- [x] `3002625` SSQ E2-P3-Q2 SUS Energy - changed.
- [x] `3003020` SSQ E2-P3-Q4 SUS Titanium - changed.
- [x] `3002025` SSQ E5-P1-Q2 SUS Workforce - changed.
- [x] `3002027` SSQ E5-P1-Q4 SUS Energy - changed.
- [x] `3002576` SSQ E5-P2-Q2 SUS Logistic - changed.
- [x] `3003005` SSQ E5-P2-Q4 SUS Construct-o-Bots - changed.
- [x] `3003006` SSQ E5-P3-Q2 SUS Police Stations - changed.
- [x] `3002029` SSQ E5-P3-Q5 SUS Credits - changed.
- [x] `3003009` SSQ E5-P3-Q7 SUS LVL2 Population - changed.
- [x] `3002628` SSQ E6-P1-Q2 SUS Credits - changed.
- [x] `3002630` SSQ E6-P1-Q4 SUS Biopolymers - changed.
- [x] `3002999` SSQ E6-P2-Q2 SUS Credits - changed.
- [x] `3002635` SSQ E6-P2-Q4 SUS Workforce - changed.
- [x] `3003001` SSQ E6-P3-Q1 SUS Qubit Processors - changed.
- [x] `3003002` SSQ E6-P3-Q3 SUS Energy - changed.
- [x] `3002640` SSQ E6-P3-Q5 SUS Population - changed.
- [x] `3002643` SSQ A3-P1-Q2 SUS Scientists Population - changed.
- [x] `3002645` SSQ A3-P1-Q4 SUS Energy - changed.
- [x] `3002650` SSQ A3-P2-Q2 SUS Microchips - changed.
- [x] `3003023` SSQ A3-P2-Q4 SUS Neuroimplants - changed.
- [x] `3002655` SSQ A3-P3-Q2 SUS Laboratory - changed.
- [x] `3003026` SSQ A3-P3-Q4 SUS Energy - changed.
- [x] `3002658` SSQ A2-P1-Q2 SUS Low Population - changed.
- [x] `3002660` SSQ A2-P1-Q4 SUS Aluminium - changed.
- [x] `3002665` SSQ A2-P2-Q2 SUS Materials - changed.
- [x] `3003027` SSQ A2-P2-Q4 SUS Scientist Experts - changed.
- [x] `3002670` SSQ A2-P3-Q2 SUS Overpower - changed.
- [x] `3003030` SSQ A2-P3-Q4 SUS Workforce - changed.
- [x] `3002675` SSQ A1-P1-Q2 SUS Scientists - changed.
- [x] `3002677` SSQ A1-P1-Q4 SUS Energy - changed.
- [x] `3002682` SSQ A1-P2-Q3 SUS Superalloys - changed.
- [x] `3002928` SSQ A1-P2-Q5 SUS Methane Ice - changed.
- [x] `3002687` SSQ A1-P3-Q2 SUS Cantine - changed.
- [x] `3002934` SSQ A1-P3-Q4 SUS Scientists - changed.
- [x] `3002690` SSQ M1-P1-Q2 SUS Logistic - changed.
- [x] `3002692` SSQ M1-P1-Q4 SUS Additional Materials - changed.
- [x] `3002697` SSQ M1-P1-Q2 SUS Food Packs - changed.
- [x] `3003032` SSQ M1-P2-Q4 SUS Energy - changed.
- [x] `3002702` SSQ M1-P3-Q2 SUS Hospitals - changed.
- [x] `3003034` SSQ M1-P3-Q4 SUS Officers - changed.
- [x] `3002705` SSQ M2-P1-Q2 SUS Workforce - changed.
- [x] `3002707` SSQ M2-P1-Q4 SUS Titanium - changed.
- [x] `3002712` SSQ M2-P2-Q2 SUS Health Centres - changed.
- [x] `3003037` SSQ M2-P2-Q4 SUS Miners - changed.
- [x] `3002717` SSQ M2-P3-Q2 SUS Officers - changed.
- [x] `3003039` SSQ M2-P3-Q4 SUS Energy - changed.
- [x] `3002720` SSQ M3-P1-Q2 SUS Service Personnel - changed.
- [x] `3002722` SSQ M3-P1-Q4 SUS Population - changed.
- [x] `3002727` SSQ M3-P2-Q2 SUS Enhancers - changed.
- [x] `3003042` SSQ M3-P2-Q4 SUS Construct-o-Bots - changed.
- [x] `3002732` SSQ M3-P3-Q2 SUS Natural Food - changed.
- [x] `3003043` SSQ M3-P3-Q4 SUS Beef - changed.
- [x] `3003045` SSQ M3-P3-Q6 SUS Energy - changed.

### data/config/game/asset/video.xml

Baseline: `data13.rda`.

- [x] `9900033` Movie Intro Ubi - changed.
- [x] `9900000` Movie Intro Bluebyte - changed.
- [x] `9900063` Movie Intro Anno - changed.
- [x] `9900064` Movie Intro SAM - changed.
- [x] `9900062` Movie Intro Space Program - changed.
- [x] `9900056` Movie Act I - Intro Act I - changed.
- [x] `9900036` Movie Act I - Intro Orbital Watch - changed.
- [x] `9900035` Movie Act I - Space Elevator - changed.
- [x] `9900037` Movie Act II - Intro Act II - changed.
- [x] `9900051` Movie Act II - Attack on Climate Stabilizer - changed.
- [x] `9900028` Movie Act II - Rocket Start - changed.
- [x] `9900058` Movie Act III - Intro Act III - changed.
- [x] `9900053` Movie Act III - Space Port Moon - changed.
- [x] `9900060` Movie Act III - Outro Act III - changed.
- [x] `9900057` Movie Act IV - Mars Teaser - changed.

### data/config/mod/arctic/boerse/boerse.xml

Baseline: `no matching file`.

- [x] `14999992` stock market arctic - not-in-same-baseline-file.

### data/config/mod/earth/neueproduktion/produktion.xml

Baseline: `no matching file`.

- [x] `14100080` Sushi Manufaktur - not-in-same-baseline-file.
- [x] `14100082` Spacefood Fabrik - not-in-same-baseline-file.
- [x] `14100084` Thermalhüllenfabrik - not-in-same-baseline-file.
- [x] `14100088` Biokost - not-in-same-baseline-file.
- [x] `14400080` Sushi Module - not-in-same-baseline-file.
- [x] `14400082` Modul Nahrungspack - not-in-same-baseline-file.
- [x] `14400084` Modul Thermalhüllen - not-in-same-baseline-file.
- [x] `14400088` Module Biokost Fabrik - not-in-same-baseline-file.

### data/config/mod/moon/boerse/boerse.xml

Baseline: `no matching file`.

- [x] `14999996` stock market arctic - not-in-same-baseline-file.

### data/config/mod/orbit/ornamente.xml

Baseline: `no matching file`.

- [x] `20008028` orbit laboratory 01 - not-in-same-baseline-file.
- [x] `20008030` orbit laboratory 02 - not-in-same-baseline-file.
- [x] `20008032` orbit laboratory 03 - not-in-same-baseline-file.
- [x] `20008034` orbit laboratory 04 - not-in-same-baseline-file.
- [x] `20008036` orbit laboratory 05 - not-in-same-baseline-file.

### data/config/mod/special/boden_geschuetz/boden_geschuetz.xml

Baseline: `no matching file`.

- [x] `14100114` public earth 01 - not-in-same-baseline-file.

### data/config/mod/special/bushaltestelle/bushaltestelle.xml

Baseline: `no matching file`.

- [x] `14100100` Bushaltestelle - not-in-same-baseline-file.

### data/config/mod/special/grosses_geschuetz/grosses_geschuetz.xml

Baseline: `no matching file`.

- [x] `14100116` public earth 01 - not-in-same-baseline-file.

### data/config/mod/special/kleines_geschuetz/kleines_geschuetz.xml

Baseline: `no matching file`.

- [x] `14100118` public earth 01 - not-in-same-baseline-file.

### data/config/mod/special/laterne/laterne.xml

Baseline: `no matching file`.

- [x] `14100104` public earth 01 - not-in-same-baseline-file.

### data/config/mod/special/lift/lift.xml

Baseline: `no matching file`.

- [x] `14100106` logistic earth - not-in-same-baseline-file.

### data/config/mod/special/mauer_1/mauer_1.xml

Baseline: `no matching file`.

- [x] `14100110` public earth 01 - not-in-same-baseline-file.

### data/config/mod/special/mauer_2/mauer_2.xml

Baseline: `no matching file`.

- [x] `14100112` public earth 01 - not-in-same-baseline-file.

### data/config/mod/special/solaranlage/solaranlage.xml

Baseline: `no matching file`.

- [x] `14100092` Solaranlage Erde - not-in-same-baseline-file.
- [x] `14100094` Solaranlage Arktis - not-in-same-baseline-file.
- [x] `14100096` Solaranlage Mond - not-in-same-baseline-file.
- [x] `14100098` Solaranlage Tundra - not-in-same-baseline-file.

### data/config/mod/special/trails/trails.xml

Baseline: `no matching file`.

- [x] `14100108` public earth 04 - not-in-same-baseline-file.

### data/config/mod/special/werbetafel/werbetafel.xml

Baseline: `no matching file`.

- [x] `14100102` public earth 01 - not-in-same-baseline-file.

### data/config/mod/special/zentrallager/Zentrallager.xml

Baseline: `no matching file`.

- [x] `14100090` Zentrallager - not-in-same-baseline-file.

### data/config/mod/special/zierelemente/zierelemente.xml

Baseline: `no matching file`.

- [x] `20008000` Personen - not-in-same-baseline-file.
- [x] `20008002` Zierelemente - not-in-same-baseline-file.
- [x] `20008004` Zierelemente - not-in-same-baseline-file.
- [x] `20008006` lampen - not-in-same-baseline-file.
- [x] `20008008` zäune etc - not-in-same-baseline-file.
- [x] `20008010` Büsche Bäumer Gräser - not-in-same-baseline-file.
- [x] `20008012` wildlife - not-in-same-baseline-file.
- [x] `20008014` Werbetafeln - not-in-same-baseline-file.
- [x] `20008016` steine - not-in-same-baseline-file.
- [x] `20008018` minenzubehör - not-in-same-baseline-file.
- [x] `20008020` parkteile - not-in-same-baseline-file.
- [x] `20008024` HQ + Module - not-in-same-baseline-file.
- [x] `20008022` Zier Raumhäfen - not-in-same-baseline-file.
- [x] `20008026` Zier Militär - not-in-same-baseline-file.

### data/config/mod/tundra/boerse/boerse.xml

Baseline: `no matching file`.

- [x] `14999994` stock market arctic - not-in-same-baseline-file.

### data/dlc01/config/game/asset/balancing.xml

Baseline: `data17.rda`.

- [x] `7000000` population group tundra - changed.
- [x] `7000001` population level tundra 1 - changed.
- [x] `7000002` population level tundra 2 - changed.
- [x] `7000056` intermediate tundra 1.0 - changed.
- [x] `7001358` intermediate tundra 1.3 - changed.

### data/dlc01/config/game/asset/objects.xml

Baseline: `data17.rda`.

- [x] `7000007` residence tier01 tundra estate - changed.
- [x] `7000012` public tundra 01 - changed.
- [x] `7000036` logistic tundra - changed.
- [x] `7001400` tundra pump slot 01 - changed.
- [x] `7001401` tundra pump slot 02 - changed.
- [x] `7001402` tundra pump slot 03 - changed.
- [x] `7001403` tundra pump slot 04 - changed.
- [x] `7001404` tundra pump slot 05 - changed.
- [x] `7001405` tundra pump slot 06 - changed.
- [x] `7001406` tundra pump slot 07 - changed.
- [x] `7001407` tundra pump 01 - changed.
- [x] `7001408` tundra pump 02 - changed.
- [x] `7001409` tundra pump 03 - changed.
- [x] `7001410` tundra pump 04 - changed.
- [x] `7001411` tundra pump 05 - changed.
- [x] `7001412` tundra pump 06 - changed.
- [x] `7001413` tundra pump 07 - changed.
- [x] `7001414` tundra drained pump 01 - changed.
- [x] `7001415` tundra drained pump 02 - changed.
- [x] `7001416` tundra drained pump 03 - changed.
- [x] `7001417` tundra drained pump 04 - changed.
- [x] `7001418` tundra drained pump 05 - changed.
- [x] `7001419` tundra drained pump 06 - changed.
- [x] `7001420` tundra drained pump 07 - changed.

### data/dlc01/config/game/asset/regions.xml

Baseline: `data16.rda`.

- [x] `7000010` Tundra - changed.

### data/dlc01/config/game/asset/session_story_quest.xml

Baseline: `data17.rda`.

- [x] `7000207` SSQ T1-P1-Q2 SUS Workforce - changed.
- [x] `7000208` SSQ T1-P1-Q5 SUS Methane - changed.
- [x] `7000209` SSQ T1-P2-Q3 SUS Logistic - changed.
- [x] `7000210` SSQ T1-P2-Q5 SUS Energy - changed.
- [x] `7000211` SSQ T1-P3-Q3 SUS Vitapills - changed.
- [x] `7000212` SSQ T1-P3-Q5 SUS Laboratories - changed.
- [x] `7000214` SSQ T1-P3-Q9 SUS 2nd Workforce - changed.

### data/dlc02/config/game/asset/balancing.xml

Baseline: `data16.rda`.

- [x] `12000027` population group orbit - changed.
- [x] `12000479` Unhide Orbit Modules - changed.
- [x] `12000474` Unlock Agriculture Laboratory - changed.
- [x] `12000475` Unlock Biotech Laboratory - changed.
- [x] `12000476` Unlock Electronics Laboratory - changed.
- [x] `12000477` Unlock Energy Laboratory - changed.
- [x] `12000478` Unlock Energy Laboratory - changed.

### data/dlc02/config/game/asset/objects.xml

Baseline: `data17.rda`.

- [x] `12000015` orbit laboratory 01 - changed.
- [x] `12000016` orbit laboratory 02 - changed.
- [x] `12000017` orbit laboratory 03 - changed.
- [x] `12000041` orbit laboratory 04 - changed.
- [x] `12000042` orbit laboratory 05 - changed.

### data/dlc02/config/game/asset/science.xml

Baseline: `data17.rda`.

- [x] `12000269` Active Effect Agriculture 07a - changed.
- [x] `12013070` Active Effect Agriculture 07b - changed.
- [x] `12000275` Active Effect Agriculture 10 - changed.
- [x] `12000277` Active Effect Agriculture 11 - changed.
- [x] `12000293` Active Effect Biotech 10 - changed.
- [x] `12000305` Active Effect Electronics 07a - changed.
- [x] `12000347` Active Effect Heavy Industry 10 - changed.
- [x] `12000369` Permanent Effect Agriculture - Biotech 01 - changed.
- [x] `12000371` Permanent Effect Agriculture - Biotech 03 - changed.
- [x] `12000373` Permanent Effect Agriculture - Biotech 05 - changed.
- [x] `12013522` Permanent Effect Agriculture - Biotech Vehicle 02 - changed.
- [x] `12013523` Permanent Effect Agriculture - Biotech Vehicle 03 - changed.
- [x] `12000388` Permanent Effect Biotech - Electronics 02 - changed.
- [x] `12000389` Permanent Effect Biotech - Electronics 03 - changed.
- [x] `12000390` Permanent Effect Biotech - Electronics 04 - changed.
- [x] `12000391` Permanent Effect Biotech - Electronics 05 - changed.
- [x] `12013525` Permanent Effect Biotech - Electronics Vehicle 02 - changed.
- [x] `12013524` Permanent Effect Biotech - Electronics Vehicle 03 - changed.
- [x] `12000405` Permanent Effect Electronics - Energy 01 - changed.
- [x] `12000407` Permanent Effect Electronics - Energy 03 - changed.
- [x] `12000409` Permanent Effect Electronics - Energy 05 - changed.
- [x] `12013526` Permanent Effect Electronics - Energy Vehicle 02 - changed.
- [x] `12013527` Permanent Effect Electronics - Energy Vehicle 03 - changed.
- [x] `12000424` Permanent Effect Energy - Heavy Industry 02 - changed.
- [x] `12000425` Permanent Effect Energy - Heavy Industry 03 - changed.
- [x] `12000426` Permanent Effect Energy - Heavy Industry 04 - changed.
- [x] `12000427` Permanent Effect Energy - Heavy Industry 05 - changed.
- [x] `12013528` Permanent Effect Energy - Heavy Industry Vehicle 02 - changed.
- [x] `12013529` Permanent Effect Energy - Heavy Industry Vehicle 03 - changed.
- [x] `12000441` Permanent Effect Heavy Industry - Agriculture 01 - changed.
- [x] `12000443` Permanent Effect Heavy Industry - Agriculture 03 - changed.
- [x] `12000445` Permanent Effect Heavy Industry - Agriculture 05 - changed.
- [x] `12013530` Permanent Effect Heavy Industry - Agriculture Vehicle 02 - changed.
- [x] `12013531` Permanent Effect Heavy Industry - Agriculture Vehicle 03 - changed.

### data/dlc03/config/game/asset/balancing.xml

Baseline: `data17.rda`.

- [x] `13000393` population level earth 5 - changed.
- [x] `13001051` sculpture unlock - changed.
- [x] `13001052` solar unlock - changed.
- [x] `13001053` logo unlock - changed.

### data/dlc03/config/game/asset/objects.xml

Baseline: `data17.rda`.

- [x] `13000253` arctic ice drill slot 01 - changed.
- [x] `13000394` arctic ice drill slot 02 - changed.
- [x] `13000395` arctic ice drill slot 03 - changed.
- [x] `13000396` arctic ice drill slot 04 - changed.
- [x] `13000397` arctic ice drill slot 05 - changed.
- [x] `13000398` arctic ice drill slot 06 - changed.
- [x] `13000399` arctic ice drill slot 07 - changed.
- [x] `13000400` arctic ice drill slot 08 - changed.
- [x] `13000401` arctic ice drill slot 09 - changed.
- [x] `13000402` arctic ice drill slot 10 - changed.
- [x] `13000254` arctic ice dril 01 - changed.
- [x] `13000403` arctic ice dril 02 - changed.
- [x] `13000404` arctic ice dril 03 - changed.
- [x] `13000405` arctic ice dril 04 - changed.
- [x] `13000406` arctic ice dril 05 - changed.
- [x] `13000407` arctic ice dril 06 - changed.
- [x] `13000408` arctic ice dril 07 - changed.
- [x] `13000409` arctic ice dril 08 - changed.
- [x] `13000410` arctic ice dril 09 - changed.
- [x] `13000411` arctic ice dril 10 - changed.

### data/dlc03/config/game/asset/session_story_quests.xml

Baseline: `data17.rda`.

- [x] `13000082` SSQ E8-P1-Q2 SUS Workers - changed.
- [x] `13000084` SSQ E8-P1-Q4 SUS Energy - changed.
- [x] `13000089` SSQ E8-P2-Q1 SUS Workforce - changed.
- [x] `13000091` SSQ E8-P2-Q3 SUS Logistic - changed.
- [x] `13000093` SSQ E8-P2-Q5 SUS Superalloys - changed.
- [x] `13000095` SSQ E8-P2-Q7 SUS Executives - changed.
- [x] `13000099` SSQ E8-P3-Q2 SUS Bio Enhancers - changed.
- [x] `13000103` SSQ E8-P3-Q6 SUS Energy - changed.
- [x] `13000105` SSQ E8-P3-Q8 SUS Biopolymers - changed.

### data/fcp01/config/game/asset/objects.xml

Baseline: `data17.rda`.

- [x] `10000129` PProj E07 Storehouse - Inactive - changed.
- [x] `10000130` PProj E07 Storehouse - Active - changed.

### data/fcp01/config/game/asset/quests.xml

Baseline: `data17.rda`.

- [x] `10000090` SSQ E7-P1-Q3 SUS Workforce - changed.
- [x] `10000092` SSQ E7-P1-Q5 SUS Cobalt - changed.
- [x] `10000096` SSQ E7-P2-Q1 SUS Workers - changed.
- [x] `10000098` SSQ E7-P2-Q3 SUS Energy - changed.
- [x] `10000101` SSQ E7-P2-Q6 SUS Logistic - changed.
- [x] `10000106` SSQ E7-P3-Q2 SUS Titanium - changed.
- [x] `10000108` SSQ E7-P3-Q4 SUS Energy - changed.
- [x] `10000110` SSQ E7-P3-Q6 SUS Androids - changed.

### data/fcp02/config/game/asset/balancing.xml

Baseline: `data15.rda`.

- [x] `11000252` statue unhide - changed.
- [x] `11000253` statue unlock - changed.

### data/fcp02b/config/game/asset/objects.xml

Baseline: `data17.rda`.

- [x] `14001650` All Good Production Facilities - changed.

### data/fcp02b/config/game/asset/quests.xml

Baseline: `data17.rda`.

- [x] `14001513` DQ Player Dominance Biotech - changed.
- [x] `14001514` DQ Player Dominance Electronics - changed.
- [x] `14001515` DQ Player Dominance Energy - changed.
- [x] `14001516` DQ Player Dominance Heavy - changed.
- [x] `14001031` DQ Player Dominance Agriculture - changed.

### data/fcp02b/config/game/asset/sector_effects.xml

Baseline: `data17.rda`.

- [x] `14001654` High Insolation negative - changed.
- [x] `14001658` Marsh Soil negative - changed.
- [x] `14002104` Flood Plain positive - changed.
- [x] `14002114` Katabatic Winds negative - changed.
- [x] `14002129` Stratospheric Warming positive - changed.
- [x] `14002145` Peak Libration negative - changed.
- [x] `140000019` Reiche Helium-3-Vorkommen - not-in-same-baseline-file.
- [x] `140000020` Tiefe Silikon-Vorkommen - not-in-same-baseline-file.
- [x] `140000022` Tiefe Diamanten-Vorkommen - not-in-same-baseline-file.
- [x] `140000024` Tiefe Titan-Vorkommen - not-in-same-baseline-file.
- [x] `140000026` Naturgas positive - not-in-same-baseline-file.
- [x] `140000028` Naturgas negative - not-in-same-baseline-file.
- [x] `140000030` Nassreisanbau positive - not-in-same-baseline-file.
- [x] `140000032` Nassreisanbau negative - not-in-same-baseline-file.
- [x] `140000034` Edler Tropfen positive - not-in-same-baseline-file.
- [x] `140000036` Edler Tropfen negative - not-in-same-baseline-file.
- [x] `140000038` Tiefes Wasser positive - not-in-same-baseline-file.
- [x] `140000040` Tiefe Wasser negative - not-in-same-baseline-file.
- [x] `140000042` Kuenstliche Intelligenz positive - not-in-same-baseline-file.
- [x] `140000044` Kuenstliche Intelligenz negative - not-in-same-baseline-file.
- [x] `140000046` Hochspannung positive - not-in-same-baseline-file.
- [x] `140000048` Hochspannung negative - not-in-same-baseline-file.
- [x] `140000050` Fachpersonal positive - not-in-same-baseline-file.
- [x] `140000052` Fachpersonal negative - not-in-same-baseline-file.
- [x] `140000054` Klimawandel positive - not-in-same-baseline-file.
- [x] `140000056` Klimawandel negative - not-in-same-baseline-file.
- [x] `140000058` Optimierte Schaltkreise positive - not-in-same-baseline-file.
- [x] `140000060` Optimierte Schaltkreise negative - not-in-same-baseline-file.
- [x] `140000062` Billig Löhne positive - not-in-same-baseline-file.
- [x] `140000064` Billig Löhne negative - not-in-same-baseline-file.
- [x] `140000066` Quantencomputer positive - not-in-same-baseline-file.
- [x] `140000068` Quantencomputer negative - not-in-same-baseline-file.
- [x] `140000070` Anti-G-Werkstätten positive - not-in-same-baseline-file.
- [x] `140000072` Anti-G-Werkstätten negative - not-in-same-baseline-file.
- [x] `140000074` schöner wohnen positive - not-in-same-baseline-file.
- [x] `140000076` schöner wohnen negative - not-in-same-baseline-file.
- [x] `140000078` unberühtes Land positive - not-in-same-baseline-file.
- [x] `140000080` unberühtes Land negative - not-in-same-baseline-file.
- [x] `140000082` Highway Thru Hell positive - not-in-same-baseline-file.
- [x] `140000084` Highway Thru Hell negative - not-in-same-baseline-file.

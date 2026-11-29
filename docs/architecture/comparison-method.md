# Comparison method validation

## Scope and baseline

The local Steam installation identifies itself as app 375910, build 10985393 in its Steam manifest. This is a Steam build identifier, not a verified game version or a list of enabled DLCs. The mod revision under review is upstream commit `9e6cc22c428ca3e12a98a04d2ac6d4505d7e5360`.

The comparison selects the highest-numbered matching extracted file from data0 through data18. This is based on a community modding guide, and the game's own file-index and language precedence are not independently confirmed. Thirty-one of the 50 compared mod XML paths have an extracted matching file selected as a baseline. Other files do not have an extracted same-path baseline; that does not prove their asset IDs are new to the game.

## Asset scanner checks

The scanner validates and parses individual closed outer `Asset` blocks, compares nested values by same-file GUID, and treats changed arrays as whole-list differences. It excludes creator and edit metadata. It does not validate full files, compare outside-asset structures, expand inheritance or interpret engine behavior. Its zero invalid-block count only applies to the blocks it captured. In particular, it silently ignores unmatched opening tags at end of input. The two unbalanced `Asset` openings in `lift.xml` and `trails.xml` demonstrate this gap. The existing inventory and checked status are provisional until the method and coverage are re-audited.

As an independent spot check, Windows System.Xml parsed both selected video files and selected the Ubisoft intro asset by GUID. It confirmed `CanBeSkipped` 0 to 1 and `FadeOutDuration` 4096 to 32. A second System.Xml spot check confirmed the Agriculture workshop optional-input amounts and output modifiers for Sustenance Packs, Antibiotics and Moon Crops against the selected data17 files. These are two samples, not validation of all checked records. No self-closing `Asset` tags were found in the 50 mod XML files. The scanner's tag-matching and ignored metadata rules still need broader adversarial tests.

## Independent scanner audit

A second local scanner was written to report unmatched opening and closing asset tags, recognize self-closing asset tags, and ignore asset-like text in comments and CDATA. Six small edge-case checks passed. Running it over all 50 mod XML files retained the same captured asset-block and GUID counts as the original scanner and explicitly flagged the unmatched openings in `lift.xml` and `trails.xml`. This is evidence about the captured blocks, not proof that the surrounding files load correctly or that no definitions are missing.

As a separate count check, Windows System.Xml loaded 33 of the 50 mod XML files and all 31 selected same-path baselines. For each successfully loaded file, an XPath count of asset records with a standard GUID matched the original scanner's count. System.Xml rejected the other 17 mod files, so this test cannot independently validate their asset counts. These are count comparisons only: field values, archive priority and engine behavior still require their own checks. The alternative scanner and full comparison outputs remain local research tools.

## Whole-file XML validation

The following table records the upstream snapshot before the first cleanup. Its mod-owned paths were later renamed; see the [path map](mod-paths.md). After the subsequent cleanup, all 50 mod XML files pass strict validation in the current worktree. The source revision remains the upstream comparison point; the local changes are documented below.

The Node fast-xml-parser validator reports that 17 of 50 mod XML files are not well-formed XML. All 31 selected matching extracted baseline XML files passed this same check. The table shows only the first reported error in each file, so other errors may remain. The game could use a tolerant or custom loader, and observed startup does not establish that every included file loads successfully.

| Mod file | First validation error | Line |
| --- | --- | ---: |
| `data/config/gui/texts_english.xml` | char '&' is not expected. | 448 |
| `data/config/gui/texts_german.xml` | char '&' is not expected. | 456 |
| `data/config/mod/earth/neueproduktion/produktion.xml` | Multiple possible root nodes found. | 832 |
| `data/config/mod/orbit/ornamente.xml` | Closing tag 'Groups' has not been opened. | 936 |
| `data/config/mod/special/boden_geschuetz/boden_geschuetz.xml` | Closing tag 'Groups' has not been opened. | 152 |
| `data/config/mod/special/bushaltestelle/bushaltestelle.xml` | Closing tag 'Groups' has not been opened. | 143 |
| `data/config/mod/special/grosses_geschuetz/grosses_geschuetz.xml` | Closing tag 'Groups' has not been opened. | 152 |
| `data/config/mod/special/kleines_geschuetz/kleines_geschuetz.xml` | Closing tag 'Groups' has not been opened. | 152 |
| `data/config/mod/special/laterne/laterne.xml` | Closing tag 'Groups' has not been opened. | 143 |
| `data/config/mod/special/lift/lift.xml` | Expected closing tag 'Asset' (opened in line 138, col 13) instead of closing tag 'Assets'. | 139 |
| `data/config/mod/special/mauer_1/mauer_1.xml` | Closing tag 'Groups' has not been opened. | 152 |
| `data/config/mod/special/mauer_2/mauer_2.xml` | Closing tag 'Groups' has not been opened. | 152 |
| `data/config/mod/special/solaranlage/solaranlage.xml` | Unclosed tag 'Group'. | 1 |
| `data/config/mod/special/trails/trails.xml` | Expected closing tag 'Asset' (opened in line 148, col 13) instead of closing tag 'Assets'. | 149 |
| `data/config/mod/special/werbetafel/werbetafel.xml` | Closing tag 'Groups' has not been opened. | 140 |
| `data/config/mod/special/zentrallager/Zentrallager.xml` | Unclosed tag 'Group'. | 1 |
| `data/config/mod/special/zierelemente/zierelemente.xml` | Unclosed tag 'Group'. | 1 |

The English and German localization files contain bare ampersands in text; the first English occurrence is `Antennas, Generators & Energy Devices`. Some asset include files have mismatched or missing container closures; `lift.xml` and `trails.xml` each have a trailing unmatched `Asset` opening. The production file is reported as having multiple roots. These are standards-level findings, not proof of a game-load failure or its cause. Before changing them, compare the intended group nesting and references and check for repeated errors after each correction.

## First configuration cleanup

The include registry `data/config/mod/verteiler.xml` references the Elevator (`lift.xml`), Trials Fusion Arcade (`trails.xml`) and Bus Stop (`bushaltestelle.xml`) files. Each contained an extra final `</Groups>`; the Elevator and Trials files also had a stray `<Asset>` immediately before `</Assets>`. Removing those tags balances the existing root and group nesting without changing the text of any enclosed asset definition.

Both fast-xml-parser and Windows System.Xml parse the three corrected files. The enclosed asset block in each was compared byte-for-byte at the text level with its pre-cleanup content and preserved. The count of files failing strict validation fell from 17 to 14. The game loader and actual placement behavior were not tested. These corrections have not been deployed to the installed game.

## Further container corrections

Eight more includes had an extra final `</Groups>`, and three lacked the closing root `</Group>`. Their current versions now parse with both fast-xml-parser and Windows System.Xml. Together with the first three, all 14 edited files contain 34 captured asset blocks; their contents match the original repository revision after normalizing line endings. Only container endings and the two stray openings were changed.

At that point, the remaining three files were English and German localization and `produktion.xml`. Their subsequent cleanup is documented below. Valid XML does not prove the game accepts the file or that gameplay issues are fixed. The corrections have not been installed into the game.

## Production and localization cleanup

The selected base-game building configuration places `Facilities` and `Facility Modules` as sibling groups below `Production`. The mod's production file prematurely closed its parent groups before `Facility Modules`; those closures were moved to the end so the groups follow the same relationship. All eight captured production asset blocks are unchanged. This is a structural correction based on the base-game pattern; game behavior remains untested.

The English and German localization files contained 8 and 14 bare ampersands respectively, all in text nodes. They were encoded as `&amp;`, which preserves the decoded XML text. No other text was intentionally changed.

After these corrections both fast-xml-parser and Windows System.Xml accept all 50 mod XML files. System.Xml's GUID-bearing asset counts now match the original scanner for all 50 files and all 31 selected same-path baselines. Re-running the structured comparison produced the same 364 asset records and matching recorded field differences as the pre-cleanup output. This validates counts and unchanged captured differences, not archive priority, omitted content or in-game behavior. The changes have not been installed into the game.

## Other coverage gaps

The mod's `data` tree also contains 10 CFG, 6 FC, 7 IFO, 112 DDS, 28 RDM and 1 TXT files. These assets and their relationships are not covered by the 50-XML asset comparison. The two language text files and changes outside `Asset` blocks also need separate treatment. Keep game extracts and complete baseline diffs local.

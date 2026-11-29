# Project instructions

- Read the README and relevant documentation before making changes.
- Keep credentials in .secrets/ and never print or commit them. See docs/secrets.md.
- Record meaningful changes in docs/CHANGELOG.md and put detailed change notes in docs/changelog/YYYY.MM.DD/YYYY.MM.DD.N.md.
- Keep design decisions in docs/architecture/, procedures in docs/runbooks/, and validation guidance in docs/testing/.
- Retain useful superseded documentation in docs/archive/YYYY.MM.DD/ and index it in docs/archive/README.md.
- Verify changes with appropriate checks and update relevant documentation.
- Preserve attribution and distinguish upstream behaviour, proposed changes and verified fixes.
- Treat extracted game files and raw comparisons as local research material. Verify redistribution rights before publishing them.
- Back up affected game files and saves before testing changes to an installed game.

## Project workflow

- Start with `docs/architecture/README.md`, `docs/gameplay/changes.md` and `working/OUTSTANDING.md`; the archived mod review is historical evidence.
- Preserve the game-facing override layout under `data`; update `data/config/mod/registry.xml` when moving mod-owned includes. Consult `docs/architecture/mod-paths.md` for historical names.
- Run `powershell -NoProfile -File scripts/validate-mod.ps1` after XML or include changes. Its checks do not replace in-game testing.
- Build distribution packages with the documented release workflow and keep extracted game files and complete raw comparisons out of version control.
- Maintain mod-specific translations in `localization/translations.json`; generate the four ignored, game-derived language files locally as documented in `docs/architecture/localization.md`. Do not publish generated files or packages containing them until redistribution rights are established.

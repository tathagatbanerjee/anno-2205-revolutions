# Localization

Anno 2205 lists English, German, French, Spanish (Spain), Polish and Russian as interface languages. The mod already replaces the complete English and German text exports. Its attribution appears in the startup text; the German text retains its existing health warning. The English warning replaced upstream remains an open investigation.

`localization/translations.json` contains mod-specific translations for the four other languages. `scripts/generate-localizations.ps1` compares the mod's English text to a locally extracted English baseline, then applies only changed or new entries to each corresponding locally extracted language file. It uses the translated value where supplied and the mod's English value otherwise. It checks bracketed placeholders and preserves the existing localized startup warning after the new attribution. Existing unmodified game text stays in the selected language.

With the current baseline, 148 English entries differ: each added language has 46 translated entries and 102 English fallbacks, including language-neutral references. The translations are provisional, not native-speaker reviewed, and may use terms that differ from the game's terminology. Baseline archive selection, XML precedence and rendering require in-game checks. If the mod's English text or comparison baseline changes, these counts can change.

The generated complete text files contain game-derived material. They are ignored by Git; acquire the baseline from your own game and follow the [release runbook](../runbooks/releasing.md). Do not distribute the generated files or a package containing them until redistribution rights are established. The existing English and German files likewise require rights review before publication.

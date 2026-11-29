# Preparing a release package

The six-language build needs local game text files for English, French, Spanish, Polish and Russian. Extract these from the game into a private directory, then run from the repository root on Windows (replace the example path):

```powershell
powershell -NoProfile -File scripts/generate-localizations.ps1 -BaselineGuiPath C:\path\to\extracted\data\config\gui
powershell -NoProfile -File scripts/build-release.ps1 -Version 1.9
```

The script checks XML and includes and verifies that all six localizations have identical, unique text GUIDs, then creates `dist/anno-2205-revolutions-1.9.zip`. The ZIP contains only the installable `data/` tree. It refuses to overwrite an existing ZIP; move or remove an obsolete build deliberately before rebuilding.

The four generated language files contain game-derived baseline text, are ignored by Git, and are included in the resulting local package. The 1.9 package has been published, but redistribution rights for its game-derived material and upstream mod remain unverified. Before publishing further packages, verify their contents and redistribution rights, test installation on the intended game version and review localization coverage. Building the archive does not publish it. Keep extracted source game files and raw comparison outputs outside the repository.

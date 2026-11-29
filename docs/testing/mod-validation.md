# Mod validation

Run the following from the repository root on Windows:

```powershell
powershell -NoProfile -File scripts/validate-mod.ps1
```

The checker parses every XML file under `data`, verifies that each `data/config/mod/` file reference exists with exact casing and canonical separators, reports unreferenced mod-owned XML files, and checks that each mod XML file is reachable from the game-facing `objects.xml` include graph.

It does not prove that the game loads the files, validate engine behavior, inspect graphics and binary asset dependencies, or check references to files provided by the base game. Run in-game checks separately after backing up affected game files and saves. See the [outstanding work](../../working/OUTSTANDING.md).

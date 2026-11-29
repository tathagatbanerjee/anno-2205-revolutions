param(
    [string]$Root = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = 'Stop'
$rootPath = (Resolve-Path -LiteralPath $Root).Path
$dataPath = Join-Path $rootPath 'data'
$modPath = Join-Path $dataPath 'config/mod'
$references = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::Ordinal)
$files = @(Get-ChildItem -LiteralPath $dataPath -Filter '*.xml' -File -Recurse)
$graph = @{}

foreach ($file in $files) {
    $graph[$file.FullName] = @()
    $document = [System.Xml.XmlDocument]::new()
    try { $document.Load($file.FullName) }
    catch { throw "Invalid XML in $($file.FullName): $($_.Exception.Message)" }

    $nodes = $document.SelectNodes('//*[translate(local-name(), "ABCDEFGHIJKLMNOPQRSTUVWXYZ", "abcdefghijklmnopqrstuvwxyz")="filename"]')
    foreach ($node in $nodes) {
        $reference = $node.InnerText.Trim()
        if ($reference -notmatch '^data[\\/]config[\\/]mod[\\/]') { continue }
        if ($reference.Contains('\') -or $reference.Contains('//')) {
            throw "Noncanonical mod include '$reference' in $($file.FullName)"
        }
        $current = $rootPath
        foreach ($part in ($reference -split '/')) {
            if ($part -eq '' -or $part -eq '.' -or $part -eq '..') { throw "Unsafe mod include '$reference'" }
            if (-not (Test-Path -LiteralPath $current -PathType Container)) { throw "Missing directory for '$reference'" }
            $match = @(Get-ChildItem -LiteralPath $current -Force | Where-Object { $_.Name -ceq $part })
            if ($match.Count -ne 1) { throw "Missing or incorrectly cased mod include '$reference' in $($file.FullName)" }
            $current = $match[0].FullName
        }
        if (-not (Test-Path -LiteralPath $current -PathType Leaf)) { throw "Mod include is not a file: '$reference'" }
        [void]$references.Add($reference)
        $graph[$file.FullName] += $current
    }
}

$modFiles = @(Get-ChildItem -LiteralPath $modPath -Filter '*.xml' -File -Recurse)
foreach ($file in $modFiles) {
    $relative = 'data/config/mod/' + $file.FullName.Substring($modPath.Length).TrimStart('\','/').Replace('\','/')
    if (-not $references.Contains($relative)) { throw "Unreferenced mod XML file: '$relative'" }
}
$entry = Join-Path $dataPath 'config/game/asset/objects.xml'
if (-not $graph.ContainsKey($entry)) { throw "Missing game entrypoint: '$entry'" }
$visited = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
$queue = [System.Collections.Generic.Queue[string]]::new()
$queue.Enqueue($entry)
while ($queue.Count -gt 0) {
    $current = $queue.Dequeue()
    if (-not $visited.Add($current)) { continue }
    if ($graph.ContainsKey($current)) {
        foreach ($child in $graph[$current]) { $queue.Enqueue($child) }
    }
}
foreach ($file in $modFiles) {
    if (-not $visited.Contains($file.FullName)) { throw "Mod XML is not reachable from objects.xml: '$($file.FullName)'" }
}
Write-Host "Validated $($files.Count) XML files and $($references.Count) distinct mod include paths; $($modFiles.Count) mod XML files are reachable from objects.xml."

param(
    [Parameter(Mandatory = $true)][string]$BaselineGuiPath
)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$baseline = (Resolve-Path -LiteralPath $BaselineGuiPath).Path
$gui = Join-Path $root 'data/config/gui'
$translations = Get-Content -LiteralPath (Join-Path $root 'localization/translations.json') -Raw -Encoding UTF8 | ConvertFrom-Json

function Read-Texts([string]$Path) {
    $doc = [System.Xml.XmlDocument]::new()
    $doc.PreserveWhitespace = $true
    $doc.Load($Path)
    $map = @{}
    foreach ($entry in $doc.SelectNodes('/TextExport/Texts/Text')) {
        $id = $entry.SelectSingleNode('GUID').InnerText
        if ($map.ContainsKey($id)) { throw "Duplicate text GUID $id in $Path" }
        $map[$id] = $entry.SelectSingleNode('Text')
    }
    return @{ Document = $doc; Map = $map }
}
$english = Read-Texts (Join-Path $gui 'texts_english.xml')
$baseEnglish = Read-Texts (Join-Path $baseline 'texts_english.xml')
$changed = @($english.Map.Keys | Where-Object { -not $baseEnglish.Map.ContainsKey($_) -or $english.Map[$_].InnerText -cne $baseEnglish.Map[$_].InnerText })
foreach ($language in @('french','spanish','polish','russian')) {
    $localized = Read-Texts (Join-Path $baseline "texts_$language.xml")
    $translated = 0; $fallback = 0; $unchanged = 0
    foreach ($id in $changed) {
        $source = $english.Map[$id].InnerText
        $property = $translations.$language.PSObject.Properties[$id]
        if ($property) {
            $value = [string]$property.Value
            $sourceTokens = @([regex]::Matches($source, '\[[^\]]+\]') | ForEach-Object { $_.Value } | Sort-Object)
            $targetTokens = @([regex]::Matches($value, '\[[^\]]+\]') | ForEach-Object { $_.Value } | Sort-Object)
            if (($sourceTokens -join '|') -cne ($targetTokens -join '|')) { throw "Placeholder mismatch for $language GUID $id" }
            $translated++
        } else { $value = $source; $fallback++ }
        # Keep the game's health warning after the localized attribution.
        if ($id -eq '117640' -and $localized.Map.ContainsKey($id)) { $value += '<br /><br />' + $localized.Map[$id].InnerText }
        if (-not $localized.Map.ContainsKey($id)) {
            $entry = $localized.Document.CreateElement('Text')
            $guid = $localized.Document.CreateElement('GUID'); $guid.InnerText = $id
            $text = $localized.Document.CreateElement('Text')
            [void]$entry.AppendChild($guid); [void]$entry.AppendChild($text)
            [void]$localized.Document.SelectSingleNode('/TextExport/Texts').AppendChild($entry)
            $localized.Map[$id] = $text
        }
        $localized.Map[$id].InnerText = $value
    }
    foreach ($id in $english.Map.Keys) { if (-not $localized.Map.ContainsKey($id)) { throw "$language missing GUID $id" } }
    $output = Join-Path $gui "texts_$language.xml"
    $settings = [System.Xml.XmlWriterSettings]::new()
    $settings.Encoding = [System.Text.UTF8Encoding]::new($false)
    $writer = [System.Xml.XmlWriter]::Create($output, $settings)
    try { $localized.Document.Save($writer) } finally { $writer.Dispose() }
    Write-Host "$language : $translated translated, $fallback English fallback; $($localized.Map.Count) total entries."
}

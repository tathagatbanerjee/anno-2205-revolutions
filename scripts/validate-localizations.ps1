$ErrorActionPreference = 'Stop'
$gui = Join-Path (Split-Path -Parent $PSScriptRoot) 'data/config/gui'
$expected = $null
foreach ($language in @('english','german','french','spanish','polish','russian')) {
    $path = Join-Path $gui "texts_$language.xml"
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing $path; generate local languages first." }
    $doc = [System.Xml.XmlDocument]::new(); $doc.Load($path)
    $ids = [System.Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
    foreach ($entry in $doc.SelectNodes('/TextExport/Texts/Text')) {
        $guid = $entry.SelectSingleNode('GUID'); $value = $entry.SelectSingleNode('Text')
        if ($null -eq $guid -or $null -eq $value -or -not $ids.Add($guid.InnerText)) { throw "Missing or duplicate GUID/text in $path" }
    }
    if ($null -eq $expected) { $expected = $ids }
    elseif (-not $ids.SetEquals($expected)) { throw "Text GUIDs in $path differ from English." }
    Write-Host "$language : $($ids.Count) unique text GUIDs."
}

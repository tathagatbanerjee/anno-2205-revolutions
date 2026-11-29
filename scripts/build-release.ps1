param(
    [string]$Version = '1.9'
)
$ErrorActionPreference = 'Stop'
if ($Version -notmatch '^\d+\.\d+(\.\d+)?$') { throw 'Version must contain numeric components only.' }
$root = (Resolve-Path -LiteralPath (Split-Path -Parent $PSScriptRoot)).Path
$data = (Resolve-Path -LiteralPath (Join-Path $root 'data')).Path
foreach ($language in @('english','german','french','spanish','polish','russian')) {
    $path = Join-Path $data "config/gui/texts_$language.xml"
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing $language localization. Generate the local language files before building; see docs/runbooks/releasing.md." }
}
& (Join-Path $PSScriptRoot 'validate-mod.ps1') -Root $root
& (Join-Path $PSScriptRoot 'validate-localizations.ps1')
$dist = Join-Path $root 'dist'
if (-not (Test-Path -LiteralPath $dist)) { [void](New-Item -ItemType Directory -Path $dist) }
$zipPath = Join-Path $dist "anno-2205-revolutions-$Version.zip"
if (Test-Path -LiteralPath $zipPath) { throw "Release package already exists: $zipPath" }
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$files = @(Get-ChildItem -LiteralPath $data -File -Recurse | Sort-Object FullName)
$stream = [System.IO.File]::Open($zipPath,[System.IO.FileMode]::CreateNew,[System.IO.FileAccess]::ReadWrite)
$archive = $null
try {
    $archive = [System.IO.Compression.ZipArchive]::new($stream,[System.IO.Compression.ZipArchiveMode]::Create,$false)
    foreach ($file in $files) {
        $relative = $file.FullName.Substring($data.Length).TrimStart('\','/').Replace('\','/')
        $entry = $archive.CreateEntry('data/' + $relative,[System.IO.Compression.CompressionLevel]::Optimal)
        $inputStream = [System.IO.File]::OpenRead($file.FullName)
        $outputStream = $entry.Open()
        try { $inputStream.CopyTo($outputStream) }
        finally { $outputStream.Dispose(); $inputStream.Dispose() }
    }
}
finally {
    if ($null -ne $archive) { $archive.Dispose() } else { $stream.Dispose() }
}
$verify = [System.IO.Compression.ZipFile]::OpenRead($zipPath)
try {
    if ($verify.Entries.Count -ne $files.Count) { throw 'Release entry count mismatch.' }
    foreach ($entry in $verify.Entries) {
        if (-not $entry.FullName.StartsWith('data/',[StringComparison]::Ordinal) -or $entry.FullName.Contains('../')) { throw "Unexpected release path: $($entry.FullName)" }
    }
}
finally { $verify.Dispose() }
Write-Host "Built $zipPath with $($files.Count) files under data/."

# Re-packages plugins/local-fast-translate/ into a single self-contained .dmplugin archive
$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$src = Join-Path $PSScriptRoot "plugins\local-fast-translate"
$dst = Join-Path $PSScriptRoot "plugins\local-fast-translate.dmplugin"
$manifestPath = Join-Path $src "plugin.json"
if (-not (Test-Path $manifestPath)) { throw "Missing manifest: $manifestPath" }
$manifest = Get-Content -Path $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json
if ($manifest.lexiconPath) {
    $lexFile = Join-Path $src $manifest.lexiconPath
    if (-not (Test-Path $lexFile)) { throw "Missing lexiconPath file: $lexFile" }
}
if (Test-Path $dst) { Remove-Item $dst -Force }
$zip = [System.IO.Compression.ZipFile]::Open($dst, [System.IO.Compression.ZipArchiveMode]::Create)
try {
    $baseLen = $src.TrimEnd('\', '/').Length + 1
    Get-ChildItem -Path $src -File -Recurse | ForEach-Object {
        $entryName = $_.FullName.Substring($baseLen).Replace('\', '/')
        [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $_.FullName, $entryName, [System.IO.Compression.CompressionLevel]::Optimal) | Out-Null
    }
} finally {
    $zip.Dispose()
}
Write-Host "Packed -> $dst ($((Get-Item $dst).Length) bytes)"
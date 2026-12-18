param(
    [string]$SourceDir = (Join-Path $PSScriptRoot '..\..\..'),
    [string]$Version = '4.3.2',
    [string]$OutputDir = (Join-Path $PSScriptRoot 'out')
)

$ErrorActionPreference = 'Stop'

$source = (Resolve-Path -LiteralPath $SourceDir).Path
$requiredFiles = @(
    'Start-KR-IDE.bat',
    'Start-KR-IDE-Console.bat',
    'dist\KR-Compiler-IDE.jar',
    'runtime\jdk\bin\javaw.exe',
    'toolchain\kr-toolchain.stamp'
)
foreach ($relativePath in $requiredFiles) {
    if (-not (Test-Path -LiteralPath (Join-Path $source $relativePath) -PathType Leaf)) {
        throw "Die Windows-Distribution ist unvollständig: $relativePath fehlt in $source"
    }
}

$wix = Get-Command wix -ErrorAction SilentlyContinue
if (-not $wix) {
    throw 'WiX Toolset wurde nicht gefunden. Installieren: dotnet tool install --global wix'
}

New-Item -ItemType Directory -Force -Path $OutputDir | Out-Null
$output = Join-Path (Resolve-Path -LiteralPath $OutputDir).Path "KR-Compiler-IDE-$Version-x64.msi"
$sourceFile = Join-Path $PSScriptRoot 'KR-Compiler-IDE.wxs'

& $wix.Source build -arch x64 -d "ProductVersion=$Version" -bindpath "Source=$source" -out $output $sourceFile
if ($LASTEXITCODE -ne 0) { throw 'Der MSI-Build ist fehlgeschlagen.' }

$hash = (Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash.ToLowerInvariant()
Set-Content -LiteralPath "$output.sha256" -Value "$hash  $(Split-Path -Leaf $output)" -Encoding ascii -NoNewline
Write-Host "Fertig: $output"
Write-Host "SHA-256: $hash"

# Build SheetLocker on Windows (requires Flutter 3.44+ and WebView2 Runtime).
Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
Set-Location $Root

Write-Host "Building SheetLocker (Windows release)..."
flutter build windows --release

$ReleaseDir = Join-Path $Root "build\windows\x64\runner\Release"
$Exe = Join-Path $ReleaseDir "SheetLocker.exe"
if (-not (Test-Path $Exe)) {
    throw "Expected executable not found: $Exe"
}

$ZipPath = Join-Path $Root "build\SheetLocker-Windows.zip"
$Stage = Join-Path $Root "build\SheetLocker-Windows"
if (Test-Path $Stage) { Remove-Item -Recurse -Force $Stage }
if (Test-Path $ZipPath) { Remove-Item -Force $ZipPath }

New-Item -ItemType Directory -Force -Path $Stage | Out-Null
Copy-Item -Recurse -Force "$ReleaseDir\*" $Stage
Compress-Archive -Path $Stage -DestinationPath $ZipPath

Write-Host "Done:"
Write-Host "  $Exe"
Write-Host "  $ZipPath"
Write-Host "Distribute the whole Release folder or the zip (SheetLocker.exe needs the DLLs beside it)."
$ErrorActionPreference = "Stop"

$OutDir = $env:OUT_DIR
if ([string]::IsNullOrWhiteSpace($OutDir)) {
  $OutDir = "C:\out"
}

Set-Location C:\src

Write-Host "[+] Building wireguard.exe"
cmd /c build.bat
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "[+] Building installer"
cmd /c installer\build.bat
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

if (-not (Test-Path $OutDir)) {
  New-Item -ItemType Directory -Path $OutDir | Out-Null
}

Copy-Item -Force -Recurse -Path "x86" -Destination (Join-Path $OutDir "x86")
Copy-Item -Force -Recurse -Path "amd64" -Destination (Join-Path $OutDir "amd64")
Copy-Item -Force -Recurse -Path "arm64" -Destination (Join-Path $OutDir "arm64")

$InstallerOut = Join-Path $OutDir "installer\dist"
New-Item -ItemType Directory -Path $InstallerOut -Force | Out-Null
Copy-Item -Force -Path "installer\dist\*" -Destination $InstallerOut

Write-Host "[+] Build complete. Artifacts in $OutDir"

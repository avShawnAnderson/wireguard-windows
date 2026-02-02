$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot = Resolve-Path (Join-Path $ScriptDir "..")
$OutDir = Join-Path $RepoRoot "out"

$ImageName = "wireguard-windows-build:local"

if (-not (Test-Path $OutDir)) {
  New-Item -ItemType Directory -Path $OutDir | Out-Null
}

Write-Host "Running build container"

docker run --rm `
  -e "OUT_DIR=C:\out" `
  -v "${RepoRoot}:C:\src" `
  -v "${OutDir}:C:\out" `
  -w C:\src `
  $ImageName

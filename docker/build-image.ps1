$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot = Resolve-Path (Join-Path $ScriptDir "..")

$ImageName = "wireguard-windows-build:local"

Write-Host "Building image $ImageName"

docker build -f (Join-Path $ScriptDir "Dockerfile") -t $ImageName $RepoRoot

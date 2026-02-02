Build image (Windows containers):
  PowerShell: .\docker\build-image.ps1

Run build:
  PowerShell: .\docker\run-build.ps1

Artifacts will be placed in out\ using the same layout used by build.bat and installer\build.bat:
  out\x86\wireguard.exe
  out\amd64\wireguard.exe
  out\arm64\wireguard.exe
  out\installer\dist\wireguard-*-*.msi

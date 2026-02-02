FROM mcr.microsoft.com/windows/servercore:ltsc2022

SHELL ["powershell", "-NoProfile", "-Command"]

WORKDIR C:\src

COPY docker\build-container.ps1 C:\build-container.ps1

ENTRYPOINT ["powershell", "-NoProfile", "-ExecutionPolicy", "Bypass", "-File", "C:\\build-container.ps1"]

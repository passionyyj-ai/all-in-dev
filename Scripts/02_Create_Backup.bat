@echo off
setlocal
set ROOT=%~dp0..
set /p VERSION=Enter version number (example V5.2.2): 
if "%VERSION%"=="" exit /b 1
powershell -NoProfile -Command "Compress-Archive -Path '%ROOT%\Deploy\*' -DestinationPath '%ROOT%\Backup\ALLIN_%VERSION%.zip' -Force"
if errorlevel 1 exit /b 1
echo Backup created: Backup\ALLIN_%VERSION%.zip
endlocal

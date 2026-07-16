@echo off
setlocal
set ROOT=%~dp0..
if exist "%ROOT%\Deploy" rmdir /s /q "%ROOT%\Deploy"
mkdir "%ROOT%\Deploy"
xcopy "%ROOT%\Source\*" "%ROOT%\Deploy\" /E /I /H /Y
if errorlevel 1 (
  echo Deploy preparation failed.
  exit /b 1
)
echo Deploy folder updated from Source.
endlocal

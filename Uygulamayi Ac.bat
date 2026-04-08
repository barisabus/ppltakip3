@echo off
setlocal
set "APP_DIR=%~dp0"
for %%I in ("%APP_DIR%..\..\.tools\node-v22.22.0-win-x64") do set "NODE_DIR=%%~fI"

if not exist "%NODE_DIR%\npm.cmd" (
  echo Portable Node bulunamadi:
  echo %NODE_DIR%
  pause
  exit /b 1
)

start "Kimi Preview" cmd /k "cd /d ""%APP_DIR%"" && set PATH=%NODE_DIR%;%%PATH%% && call ""%NODE_DIR%\npm.cmd"" run preview -- --host 127.0.0.1 --port 4173"
timeout /t 3 /nobreak >nul
start "" "http://127.0.0.1:4173"

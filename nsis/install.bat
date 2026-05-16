@echo off
setlocal enabledelayedexpansion
chcp 65001 >nul
title OpenClaw Smart Setup - Automated Installer

echo ===================================================
echo    OPENCLAW AUTOMATED SETUP SYSTEM
echo ===================================================
echo.

echo [1/6] Checking Node.js...
node -v >nul 2>&1
if %errorlevel% neq 0 (
echo [!] Node.js is not installed.
echo Installing Node.js LTS via Winget...
winget install OpenJS.NodeJS.LTS --accept-package-agreements --accept-source-agreements
echo [!] Installation finished. PLEASE RESTART THIS SCRIPT to update PATH.
pause & exit
)
echo [OK] Node.js version: & node -v

echo.
echo [2/6] Checking pnpm...
call pnpm -v >nul 2>&1
if %errorlevel% neq 0 (
echo [!] pnpm not found. Installing globally...
call npm install -g pnpm
)
echo [OK] pnpm version: & call pnpm -v

echo.
echo [3/6] Checking target directory C:\openclaw...
if exist "C:\openclaw" (
echo [?] Directory C:\openclaw already exists.
echo ------------------------------------------
echo [1] DELETE and Clone fresh (Recommended)
echo [2] USE existing directory
echo [3] EXIT
echo ------------------------------------------
set /p choice="Please enter your choice (1/2/3): "
if "!choice!"=="1" (
rmdir /S /Q "C:\openclaw"
goto :do_clone
) else if "!choice!"=="2" (
goto :install_deps
) else (
exit /b
)
)

:do_clone
echo Cloning OpenClaw from GitHub...
git clone https://github.com/openclaw/openclaw.git C:\openclaw
if %errorlevel% neq 0 (echo [ERROR] Clone failed! & pause & exit /b)

:install_deps
cd /d C:\openclaw
echo.
echo [4/6] Installing Dependencies...
call pnpm install

echo.
echo [5/6] Building UI and Project...
call pnpm ui:build
call pnpm build

if not exist ".env" (
if exist ".env.example" (
copy .env.example .env >nul
echo [OK] Created .env file from example.
)
)

echo.
echo [6/6] Initializing Shortcuts...
set "DESKTOP_PATH=%USERPROFILE%\Desktop"
set "INSTALL_DIR=%LOCALAPPDATA%\openclaw"

powershell -ExecutionPolicy Bypass -File "%~dp0setup.ps1" -DesktopPath "%DESKTOP_PATH%" -InstallDir "%INSTALL_DIR%"

echo.
echo [7/7] Creating OpenClaw Tools Folder...
if not exist "%INSTALL_DIR%" mkdir "%INSTALL_DIR%"

echo Creating essential batch files...
echo @echo off > "%INSTALL_DIR%\onboard.bat"
echo title OpenClaw Onboarding Wizard >> "%INSTALL_DIR%\onboard.bat"
echo echo ===================================== >> "%INSTALL_DIR%\onboard.bat"
echo echo   OpenClaw Onboarding Wizard >> "%INSTALL_DIR%\onboard.bat"
echo echo ===================================== >> "%INSTALL_DIR%\onboard.bat"
echo echo. >> "%INSTALL_DIR%\onboard.bat"
echo echo This will guide you through: >> "%INSTALL_DIR%\onboard.bat"
echo echo - AI Model configuration >> "%INSTALL_DIR%\onboard.bat"
echo echo - Channel setup >> "%INSTALL_DIR%\onboard.bat"
echo echo - Skills installation >> "%INSTALL_DIR%\onboard.bat"
echo echo. >> "%INSTALL_DIR%\onboard.bat"
echo echo Press any key to start... >> "%INSTALL_DIR%\onboard.bat"
echo pause ^>nul >> "%INSTALL_DIR%\onboard.bat"
echo echo. >> "%INSTALL_DIR%\onboard.bat"
echo echo Starting onboarding... >> "%INSTALL_DIR%\onboard.bat"
echo cd /d C:\openclaw >> "%INSTALL_DIR%\onboard.bat"
echo pnpm openclaw onboard >> "%INSTALL_DIR%\onboard.bat"
echo pause >> "%INSTALL_DIR%\onboard.bat"

echo @echo off > "%INSTALL_DIR%\gateway.bat"
echo title OpenClaw Gateway >> "%INSTALL_DIR%\gateway.bat"
echo echo ===================================== >> "%INSTALL_DIR%\gateway.bat"
echo echo   OpenClaw Gateway - Starting >> "%INSTALL_DIR%\gateway.bat"
echo echo ===================================== >> "%INSTALL_DIR%\gateway.bat"
echo echo. >> "%INSTALL_DIR%\gateway.bat"
echo echo Gateway will run on port 18789 >> "%INSTALL_DIR%\gateway.bat"
echo echo Dashboard: http://localhost:18789/#token=48dce3b8113c81ac7dd3acc8dbfb568cba18ee0acacf2fe7 >> "%INSTALL_DIR%\gateway.bat"
echo echo. >> "%INSTALL_DIR%\gateway.bat"
echo echo Press Ctrl+C to stop >> "%INSTALL_DIR%\gateway.bat"
echo echo ===================================== >> "%INSTALL_DIR%\gateway.bat"
echo echo. >> "%INSTALL_DIR%\gateway.bat"
echo cd /d C:\openclaw >> "%INSTALL_DIR%\gateway.bat"
echo pnpm openclaw gateway run --port 18789 --verbose --allow-unconfigured >> "%INSTALL_DIR%\gateway.bat"
echo pause >> "%INSTALL_DIR%\gateway.bat"

echo @echo off > "%INSTALL_DIR%\dashboard.bat"
echo title OpenClaw Dashboard >> "%INSTALL_DIR%\dashboard.bat"
echo echo ===================================== >> "%INSTALL_DIR%\dashboard.bat"
echo echo   Opening OpenClaw Dashboard >> "%INSTALL_DIR%\dashboard.bat"
echo echo ===================================== >> "%INSTALL_DIR%\dashboard.bat"
echo echo. >> "%INSTALL_DIR%\dashboard.bat"
echo echo Opening browser... >> "%INSTALL_DIR%\dashboard.bat"
echo start http://localhost:18789/#token=48dce3b8113c81ac7dd3acc8dbfb568cba18ee0acacf2fe7 >> "%INSTALL_DIR%\dashboard.bat"
echo echo Dashboard opened in browser. >> "%INSTALL_DIR%\dashboard.bat"
echo echo. >> "%INSTALL_DIR%\dashboard.bat"
echo echo If gateway is not running, please start gateway first. >> "%INSTALL_DIR%\dashboard.bat"
echo pause >> "%INSTALL_DIR%\dashboard.bat"

echo [OK] Created OpenClaw tools folder: %INSTALL_DIR%
echo [OK] Created: onboard.bat, gateway.bat, dashboard.bat

echo.
echo [8/8] Creating onboarding batch in tools folder...
echo @echo off > "%INSTALL_DIR%\onboard.bat"
echo title OpenClaw Onboarding Wizard >> "%INSTALL_DIR%\onboard.bat"
echo echo ===================================== >> "%INSTALL_DIR%\onboard.bat"
echo echo   OpenClaw Onboarding Wizard >> "%INSTALL_DIR%\onboard.bat"
echo echo ===================================== >> "%INSTALL_DIR%\onboard.bat"
echo echo. >> "%INSTALL_DIR%\onboard.bat"
echo echo This will guide you through: >> "%INSTALL_DIR%\onboard.bat"
echo echo - AI Model configuration >> "%INSTALL_DIR%\onboard.bat"
echo echo - Channel setup >> "%INSTALL_DIR%\onboard.bat"
echo echo - Skills installation >> "%INSTALL_DIR%\onboard.bat"
echo echo. >> "%INSTALL_DIR%\onboard.bat"
echo echo Press any key to start... >> "%INSTALL_DIR%\onboard.bat"
echo pause ^>nul >> "%INSTALL_DIR%\onboard.bat"
echo echo. >> "%INSTALL_DIR%\onboard.bat"
echo echo Starting onboarding... >> "%INSTALL_DIR%\onboard.bat"
echo cd /d C:\openclaw >> "%INSTALL_DIR%\onboard.bat"
echo pnpm openclaw onboard >> "%INSTALL_DIR%\onboard.bat"
echo pause >> "%INSTALL_DIR%\onboard.bat"
echo [OK] Created onboarding batch in tools folder

echo.
echo ===================================================
echo    INSTALLATION COMPLETED SUCCESSFULLY!
echo ===================================================
echo.
echo Opening Desktop folder for shortcuts...
explorer "%DESKTOP_PATH%"
echo.
echo You can find shortcuts here:
echo - Start OpenClaw Gateway.lnk
echo - Open Dashboard.lnk
echo - OpenClaw CLI.lnk
echo.
echo Opening tools folder for batch files...
explorer "%INSTALL_DIR%"
echo.
echo Next steps:
echo 1. Run onboard.bat to configure AI model
echo 2. Run gateway.bat to start server  
echo 3. Run dashboard.bat to open interface
echo.
echo All 4 files created in tools folder:
echo - onboard.bat (AI configuration)
echo - gateway.bat (start server)
echo - dashboard.bat (open interface)
echo - Plus desktop shortcuts
echo.
echo Ready to use OpenClaw!
pause
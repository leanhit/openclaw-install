@echo off
setlocal enabledelayedexpansion

chcp 65001 >nul

echo =====================================
echo       OPENCLAW INSTALLER
echo =====================================

echo.
echo [1/5] Checking Node.js...

node -v >nul 2>&1

if %errorlevel% neq 0 (
    echo Installing Node.js...
    winget install OpenJS.NodeJS.LTS --accept-package-agreements --accept-source-agreements
)

echo.
echo [2/5] Checking Git...

git --version >nul 2>&1

if %errorlevel% neq 0 (
    echo Installing Git...
    winget install Git.Git --accept-package-agreements --accept-source-agreements
)

echo.
echo [3/5] Checking pnpm...

call pnpm -v >nul 2>&1

if %errorlevel% neq 0 (
    call npm install -g pnpm
)

echo.
echo [4/5] Cloning OpenClaw...

if not exist "%~dp0openclaw" (
    git clone --depth 1 https://github.com/openclaw/openclaw.git "%~dp0openclaw"
)

echo.
echo [5/5] Installing dependencies...

cd /d "%~dp0openclaw"

call pnpm install

call pnpm ui:build

call pnpm build

echo.
echo =====================================
echo INSTALL COMPLETE
echo =====================================

pause
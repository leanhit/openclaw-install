@echo off
chcp 65001 >nul

title OpenClaw Dashboard

cd /d "%~dp0openclaw"

echo =====================================
echo   Starting OpenClaw Dashboard
echo =====================================
echo.

pnpm openclaw dashboard

echo.
echo Copy URL above and open in browser.
echo.

pause
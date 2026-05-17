@echo off
chcp 65001 >nul

title OpenClaw Gateway

echo =====================================
echo     OpenClaw Gateway
echo =====================================

cd /d "%~dp0\openclaw"

pnpm openclaw gateway run --port 18789 --verbose --allow-unconfigured

pause
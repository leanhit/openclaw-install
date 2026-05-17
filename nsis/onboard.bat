@echo off
chcp 65001 >nul

title OpenClaw Onboarding

cd /d "%~dp0\openclaw"

pnpm openclaw onboard

pause
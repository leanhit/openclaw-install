param(
[Parameter(Mandatory=$true)] [string]$DesktopPath,
[Parameter(Mandatory=$true)] [string]$InstallDir
)

if (-not (Test-Path $InstallDir)) { New-Item -ItemType Directory -Path $InstallDir -Force | Out-Null }

function Create-Shortcut {
param($Path, $Target, $Args = "", $WorkDir = "", $Desc = "")
$WshShell = New-Object -comObject WScript.Shell
$Shortcut = $WshShell.CreateShortcut($Path)
$Shortcut.TargetPath = $Target
$Shortcut.Arguments = $Args
$Shortcut.WorkingDirectory = $WorkDir
$Shortcut.Description = $Desc
$Shortcut.Save()
}

$gatewayBat = Join-Path $InstallDir "start-gateway.bat"
$gatewayContent = @"
@echo off
chcp 65001 >nul
title OpenClaw Gateway
echo =====================================
echo   OpenClaw Gateway - Starting
echo =====================================
echo.
echo Gateway will run on port 18789
echo Dashboard: http://localhost:18789/#token=48dce3b8113c81ac7dd3acc8dbfb568cba18ee0acacf2fe7
echo.
echo Press Ctrl+C to stop
echo =====================================
echo.

cd /d c:\openclaw
pnpm openclaw gateway run --port 18789 --verbose --allow-unconfigured

pause
"@
$gatewayContent | Set-Content -Path $gatewayBat -Encoding UTF8

$dashBat = Join-Path $InstallDir "open-dashboard.bat"
$dashContent = @"
@echo off
start http://localhost:18789/#token=48dce3b8113c81ac7dd3acc8dbfb568cba18ee0acacf2fe7
exit
"@
$dashContent | Set-Content -Path $dashBat -Encoding UTF8

$cliBat = Join-Path $InstallDir "openclaw-cli.bat"
$cliContent = @"
@echo off
chcp 65001 >nul
cd /d C:\openclaw
if "%~1"=="" (
set /p cmd_args="> openclaw "
npx pnpm openclaw %cmd_args%
) else (
npx pnpm openclaw %*
)
pause
"@
$cliContent | Set-Content -Path $cliBat -Encoding UTF8

Create-Shortcut -Path (Join-Path $DesktopPath "1. Run OpenClaw Gateway.lnk") -Target $gatewayBat -WorkDir "C:\openclaw"
Create-Shortcut -Path (Join-Path $DesktopPath "2. Open Dashboard.lnk") -Target $dashBat
Create-Shortcut -Path (Join-Path $DesktopPath "3. OpenClaw CLI.lnk") -Target $cliBat -WorkDir "C:\openclaw"

Write-Host "[OK] Shortcuts created!" -ForegroundColor Green

Write-Host ""
Write-Host "=====================================" -ForegroundColor Green
Write-Host "   Shortcut creation completed!" -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Green
Write-Host ""
Write-Host "Shortcuts created on Desktop:" -ForegroundColor Yellow
Write-Host "  • Start OpenClaw Gateway.lnk" -ForegroundColor White
Write-Host "  • Open OpenClaw Dashboard.lnk" -ForegroundColor White
Write-Host "  • OpenClaw CLI.lnk" -ForegroundColor White
Write-Host "  • OpenClaw Folder.lnk" -ForegroundColor White
Write-Host ""
Write-Host "Batch files created in: $InstallDir" -ForegroundColor Yellow
Write-Host "  • start-gateway.bat" -ForegroundColor White
Write-Host "  • open-dashboard.bat" -ForegroundColor White
Write-Host "  • openclaw-cli.bat" -ForegroundColor White
Write-Host ""
Write-Host "How to use:" -ForegroundColor Cyan
Write-Host "1. Double-click 'Start OpenClaw Gateway' to run gateway" -ForegroundColor White
Write-Host "2. Double-click 'Open OpenClaw Dashboard' to open dashboard" -ForegroundColor White
Write-Host "3. Double-click 'OpenClaw CLI' to use command line" -ForegroundColor White
Write-Host ""

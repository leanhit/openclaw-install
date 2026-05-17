!include "MUI2.nsh"

Name "OpenClaw"

OutFile "OpenClawSetup.exe"

InstallDir "C:\OpenClaw"

RequestExecutionLevel admin

Icon "openclaw.ico"

!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

!insertmacro MUI_LANGUAGE "English"

Section

SetOutPath "$INSTDIR"

File "install.bat"
File "gateway.bat"
File "dashboard.bat"
File "onboard.bat"
File "setup.ps1"
File "openclaw.ico"

ExecWait '"$INSTDIR\install.bat"'

CreateShortcut "$DESKTOP\OpenClaw Gateway.lnk" "$INSTDIR\gateway.bat"

CreateShortcut "$DESKTOP\OpenClaw Dashboard.lnk" "$INSTDIR\dashboard.bat"

CreateShortcut "$DESKTOP\OpenClaw Onboard.lnk" "$INSTDIR\onboard.bat"

WriteUninstaller "$INSTDIR\Uninstall.exe"

SectionEnd

Section "Uninstall"

Delete "$DESKTOP\OpenClaw Gateway.lnk"
Delete "$DESKTOP\OpenClaw Dashboard.lnk"
Delete "$DESKTOP\OpenClaw Onboard.lnk"

RMDir /r "$INSTDIR"

SectionEnd
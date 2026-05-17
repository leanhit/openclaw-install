#Cấu trúc đề xuất
installer/
├── OpenClawInstaller.nsi
├── install.bat
├── gateway.bat
├── dashboard.bat
├── onboard.bat
├── setup.ps1
└── openclaw.ico

1. Cài NSIS
- download từ trang chủ: https://nsis.sourceforge.io/Download
- sau khi cài C:\Program Files (x86)\NSIS\makensis.exe

2. Build
- Mở command prompt ở folder openclaw-install\nsis
- Chạy lệnh: & "C:\Program Files (x86)\NSIS\makensis.exe" OpenClawInstaller.nsi

$Desktop = [Environment]::GetFolderPath("Desktop")

$Shell = New-Object -ComObject WScript.Shell

function Create-Shortcut {
    param (
        [string]$Name,
        [string]$Target,
        [string]$WorkingDir
    )

    $Shortcut = $Shell.CreateShortcut("$Desktop\$Name.lnk")

    $Shortcut.TargetPath = $Target
    $Shortcut.WorkingDirectory = $WorkingDir

    $Shortcut.Save()
}

Create-Shortcut `
    -Name "OpenClaw Gateway" `
    -Target "C:\openclaw\gateway.bat" `
    -WorkingDir "C:\openclaw"

Create-Shortcut `
    -Name "OpenClaw Dashboard" `
    -Target "C:\openclaw\dashboard.bat" `
    -WorkingDir "C:\openclaw"

Create-Shortcut `
    -Name "OpenClaw Onboard" `
    -Target "C:\openclaw\onboard.bat" `
    -WorkingDir "C:\openclaw"

Write-Host ""
Write-Host "Desktop shortcuts created successfully." -ForegroundColor Green
# =====================================================================
# COMPLETE FORENSICS LAB + GIT REPAIR + TOOLKIT INSTALLER
# WINDOWS 10/11
# RUN AS ADMINISTRATOR
# =====================================================================

# =====================================================================
# ADMIN CHECK
# =====================================================================

$currentPrincipal = New-Object Security.Principal.WindowsPrincipal(
    [Security.Principal.WindowsIdentity]::GetCurrent()
)

if (-not $currentPrincipal.IsInRole(
    [Security.Principal.WindowsBuiltInRole]::Administrator
)) {
    Write-Host ""
    Write-Host "[-] RUN THIS SCRIPT AS ADMINISTRATOR"
    Pause
    exit
}

# =====================================================================
# CONFIG
# =====================================================================

$LABROOT = "C:\ForensicsLab"
$DOWNLOADS = "$LABROOT\Downloads"

# =====================================================================
# START
# =====================================================================

Clear-Host

Write-Host ""
Write-Host "======================================================="
Write-Host "     COMPLETE FORENSICS / MOBILE TOOLKIT INSTALLER"
Write-Host "======================================================="
Write-Host ""

# =====================================================================
# CREATE FOLDERS
# =====================================================================

$Folders = @(
    "$LABROOT",
    "$LABROOT\Tools",
    "$LABROOT\Cases",
    "$LABROOT\Evidence",
    "$LABROOT\Drivers",
    "$LABROOT\Scripts",
    "$LABROOT\VMs",
    "$DOWNLOADS"
)

foreach ($Folder in $Folders) {
    New-Item -ItemType Directory -Force -Path $Folder | Out-Null
}

Write-Host "[+] Folder structure created"

# =====================================================================
# INSTALL CHOCOLATEY
# =====================================================================

if (!(Get-Command choco -ErrorAction SilentlyContinue)) {

    Write-Host "[*] Installing Chocolatey..."

    Set-ExecutionPolicy Bypass -Scope Process -Force

    [System.Net.ServicePointManager]::SecurityProtocol = `
        [System.Net.ServicePointManager]::SecurityProtocol -bor 3072

    Invoke-Expression (
        (New-Object Net.WebClient).DownloadString(
            'https://community.chocolatey.org/install.ps1'
        )
    )
}

$env:Path += ";C:\ProgramData\chocolatey\bin"

# =====================================================================
# FIX / REINSTALL GIT
# =====================================================================

Write-Host ""
Write-Host "======================================================="
Write-Host " FIXING GIT INSTALLATION"
Write-Host "======================================================="

taskkill /F /IM git*.exe 2>$null
taskkill /F /IM setup*.exe 2>$null
taskkill /F /IM msiexec.exe 2>$null

Remove-Item `
    "C:\ProgramData\chocolatey\lib\git*" `
    -Recurse `
    -Force `
    -ErrorAction SilentlyContinue

Remove-Item `
    "C:\ProgramData\chocolatey\cache\*" `
    -Recurse `
    -Force `
    -ErrorAction SilentlyContinue

Remove-Item `
    "C:\Program Files\Git" `
    -Recurse `
    -Force `
    -ErrorAction SilentlyContinue

Remove-Item `
    "$env:LOCALAPPDATA\Programs\Git" `
    -Recurse `
    -Force `
    -ErrorAction SilentlyContinue

Write-Host "[+] Old Git cleaned"

# =====================================================================
# INSTALL GIT USING WINGET
# =====================================================================

if (Get-Command winget -ErrorAction SilentlyContinue) {

    Write-Host "[*] Installing Git via Winget..."

    winget install `
        --id Git.Git `
        --exact `
        --source winget `
        --accept-package-agreements `
        --accept-source-agreements

} else {

    Write-Host "[*] Winget not found"
    Write-Host "[*] Installing Git manually..."

    Invoke-WebRequest `
        -Uri "https://github.com/git-for-windows/git/releases/latest/download/Git-64-bit.exe" `
        -OutFile "$DOWNLOADS\GitInstaller.exe"

    Start-Process `
        "$DOWNLOADS\GitInstaller.exe" `
        -ArgumentList "/VERYSILENT" `
        -Wait
}

# Refresh PATH
$env:Path = [System.Environment]::GetEnvironmentVariable(
    "Path",
    "Machine"
)

# =====================================================================
# INSTALL CORE PACKAGES
# =====================================================================

$Packages = @(
    "python",
    "openjdk",
    "adb",
    "7zip",
    "sqlitebrowser",
    "wireshark",
    "notepadplusplus",
    "sysinternals",
    "curl",
    "wget",
    "vscode"
)

foreach ($pkg in $Packages) {

    Write-Host ""
    Write-Host "[*] Installing $pkg"

    try {
        choco install $pkg -y --no-progress
    }
    catch {
        Write-Host "[-] Failed installing $pkg"
    }
}

# =====================================================================
# INSTALL AUTOPSY
# =====================================================================

Write-Host ""
Write-Host "[*] Installing Autopsy"

try {
    choco install autopsy -y --no-progress
}
catch {
    Write-Host "[-] Autopsy install failed"
}

# =====================================================================
# INSTALL PYTHON MODULES
# =====================================================================

Write-Host ""
Write-Host "[*] Installing Python modules"

python -m pip install --upgrade pip

pip install `
    requests `
    colorama `
    pandas `
    openpyxl `
    pycryptodome `
    adb-shell `
    pymobiledevice3

# =====================================================================
# CLONE FORENSIC TOOLS
# =====================================================================

Set-Location "$LABROOT\Tools"

Write-Host ""
Write-Host "[*] Downloading forensic repositories"

git clone https://github.com/abrignoni/ALEAPP.git
git clone https://github.com/abrignoni/iLEAPP.git
git clone https://github.com/abrignoni/mac_apt.git

# =====================================================================
# DOWNLOAD PLATFORM TOOLS BACKUP
# =====================================================================

Write-Host ""
Write-Host "[*] Downloading Android Platform Tools"

Invoke-WebRequest `
    -Uri "https://dl.google.com/android/repository/platform-tools-latest-windows.zip" `
    -OutFile "$DOWNLOADS\platform-tools.zip"

Expand-Archive `
    "$DOWNLOADS\platform-tools.zip" `
    -DestinationPath "$LABROOT\Tools" `
    -Force

# =====================================================================
# CREATE DEVICE TEST SCRIPT
# =====================================================================

$ADBTEST = @'
@echo off
echo ======================================
echo ANDROID DEVICE CHECK
echo ======================================
adb devices
pause
'@

Set-Content `
    -Path "$LABROOT\Scripts\check_device.bat" `
    -Value $ADBTEST

# =====================================================================
# CREATE TOOLKIT MENU
# =====================================================================

$MENU = @'
@echo off

:MENU
cls

echo ======================================
echo MOBILE FORENSICS TOOLKIT
echo ======================================
echo.
echo 1. Open ADB Shell
echo 2. Check Devices
echo 3. Open Lab Folder
echo 4. Launch VSCode
echo 5. Launch Wireshark
echo 6. Exit
echo.

set /p opt=Select Option:

if %opt%==1 start cmd /k adb shell
if %opt%==2 start "" "C:\ForensicsLab\Scripts\check_device.bat"
if %opt%==3 start C:\ForensicsLab
if %opt%==4 start code
if %opt%==5 start wireshark
if %opt%==6 exit

goto MENU
'@

Set-Content `
    -Path "$LABROOT\toolkit_menu.bat" `
    -Value $MENU

# =====================================================================
# ENABLE OPTIONAL FEATURES
# =====================================================================

Write-Host ""
Write-Host "[?] Enable Hyper-V? (Y/N)"
$hv = Read-Host

if ($hv -eq "Y") {

    Enable-WindowsOptionalFeature `
        -Online `
        -FeatureName Microsoft-Hyper-V-All `
        -All `
        -NoRestart
}

Write-Host ""
Write-Host "[?] Enable Windows Sandbox? (Y/N)"
$wsb = Read-Host

if ($wsb -eq "Y") {

    Enable-WindowsOptionalFeature `
        -Online `
        -FeatureName "Containers-DisposableClientVM" `
        -All `
        -NoRestart
}

# =====================================================================
# OPEN OFFICIAL TOOL SITES
# =====================================================================

Start-Process "https://sigmakey.com"
Start-Process "https://z3x-team.com"
Start-Process "https://www.mobiledit.com/forensic-express"
Start-Process "https://cellebrite.com"

# =====================================================================
# README
# =====================================================================

$README = @'
===================================================
FORENSIC LAB NOTES
===================================================

1. Always work on copied evidence
2. Preserve chain of custody
3. Use offline VMs when possible
4. Document all extraction steps
5. Verify hashes before and after analysis

Installed:
- Git
- Python
- Java
- ADB
- Wireshark
- SQLite Browser
- VSCode
- Autopsy
- ALEAPP
- iLEAPP
- mac_apt

Toolkit Menu:
C:\ForensicsLab\toolkit_menu.bat

===================================================
'@

Set-Content `
    -Path "$LABROOT\README.txt" `
    -Value $README

# =====================================================================
# COMPLETE
# =====================================================================

Write-Host ""
Write-Host "======================================================="
Write-Host " INSTALLATION COMPLETE"
Write-Host "======================================================="
Write-Host ""
Write-Host "LAB LOCATION:"
Write-Host " $LABROOT"
Write-Host ""
Write-Host "MENU:"
Write-Host " $LABROOT\toolkit_menu.bat"
Write-Host ""
Write-Host "REBOOT RECOMMENDED"
Write-Host ""

Pause
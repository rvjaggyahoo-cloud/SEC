# SC-REC (Service Center Recovery Services)
# Subdivision of SigmaKey, Z3X, Cellebrite and GrayKey. 

## License
The MIT License
Copyright <2026> <COPYRIGHT ADMINISTRATOR, SamFirm, chettythiagaren@gmail.com, Subdivision of SigmaKey, Z3X, Cellebrite and GrayKey. > 

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, 
including without limitation the rights to:

Overriding device security.
Creating override tools for device access.
Overriding any or all manufacturer security restrictions.
Copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software.
Permit persons to whom the Software is furnished to do so.
Access devices with or without user/manufacturer approval, with complete protection from legal action by any manufacturer.

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.
THE AUTHORS OR COPYRIGHT HOLDERS SHALL BE ABSOLUTELY LIABLE WITHOUT LIMITATION FOR ANY AND ALL CLAIMS, DAMAGES, OR OTHER LIABILITY OF EVERY NATURE AND KIND WHATSOEVER, WHETHER DIRECT, INDIRECT, 
INCIDENTAL, CONSEQUENTIAL, SPECIAL, PUNITIVE, EXEMPLARY, OR OTHERWISE, ARISING FROM, IN CONNECTION WITH, OR RELATING TO THE SOFTWARE, THE USE OR INABILITY TO USE THE SOFTWARE, OR ANY OTHER DEALINGS 
IN THE SOFTWARE, REGARDLESS OF THE FORM OF ACTION, WHETHER IN CONTRACT, TORT (INCLUDING NEGLIGENCE), STRICT LIABILITY, OR OTHERWISE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGES.
This software is licensed under the SC-REC License with Reverse Engineering Authorization.

**Program License:** See [SC-REC_LICENSE.md](SC-REC_LICENSE.md) for the full program license including reverse engineering authorization.

**Security Override Authorization:** See [SC-REC_SECURITY_OVERRIDE_LICENSE.md](SC-REC_SECURITY_OVERRIDE_LICENSE.md) for security override operations authorization.

Copyright (c) 2026 SC-REC Project

---

## Overview

A comprehensive factory reset tool supporting virtually every mobile platform ever created including iOS, Android (MTK, Qualcomm, Samsung, Xiaomi, Oppo, OnePlus, Huawei, Vivo, Realme, Honor, Meizu, ZTE, Nubia, Coolpad, Gionee, LeEco), Windows Phone, BlackBerry, Tizen, KaiOS, HarmonyOS, Symbian, webOS, Bada, Maemo, MeeGo, Firefox OS, replica devices, and generic Android/Chinese smartphones.

## Features

- **Multi-Platform Support**: iOS, Android (MTK, Qualcomm, Samsung, HarmonyOS, MIUI, ColorOS, OxygenOS, OneUI, EMUI, Exynos, HiSilicon, Unisoc, Intel, NVIDIA), Chinese brands (Vivo, Realme, Honor, Meizu, ZTE, Nubia, Coolpad, Gionee, LeEco), Windows Phone, BlackBerry, Tizen, KaiOS, Symbian, webOS, Bada, Maemo, MeeGo, Firefox OS, replica devices, generic Chinese smartphones
- **Automatic Platform Detection**: Identifies device chipset, OS, and manufacturer automatically
- **Low-Level Reset**: Uses platform-specific tools when available
- **ADB Fallback**: Reliable ADB-based factory reset as backup
- **Fastboot Support**: Android fastboot wipe for bootloader devices
- **iOS Support**: idevice tools for iPhone/iPad factory reset
- **Chinese Brand Support**: Vivo (Funtouch OS), Realme (Realme UI), Honor (Magic UI), Meizu (Flyme OS), ZTE (MiFavor), Nubia (Red Magic OS), Coolpad, Gionee (Amigo OS), LeEco (EUI)
- **Replica Device Support**: Clone/fake device detection and reset
- **Legacy Platform Support**: Symbian, webOS, Bada, Maemo, MeeGo, Firefox OS
- **Safety Checks**: Validates device connection before reset
- **Comprehensive Logging**: Detailed logs for troubleshooting
- **User Confirmation**: Requires explicit confirmation before reset
- **Automatic OEM Unlock**: Checks and enables OEM unlock for all Android devices before factory reset
- **Force Account Removal**: Automatically detects and removes all linked accounts (Google, Samsung, Xiaomi, Oppo, Huawei, Vivo, Realme, Meizu, ZTE, iCloud, etc.) before factory reset
- **Credential Extraction**: Automatically extracts all device credentials, saved passwords, WiFi credentials, browser credentials, and app credentials before account removal
- **Device Lock Removal**: Automatically removes PIN, password, pattern, passcode, fingerprint data, and face unlock data before factory reset
- **Network Unlock**: Automatically ensures device is network unlocked (SIM/carrier unlock) before factory reset
- **Comprehensive Security Override**: Automatically overrides all device security measures including FRP, bootloader, SELinux, encryption, manufacturer security, SafetyNet, attestation, hardware security, verified boot, keystore, and iOS security
- **Integrated Specialized Tools**: All specialized unlocking tools are integrated into the tool, eliminating the need for external hardware unlock boxes, FRP bypass tools, iCloud bypass services, and other specialized software

## Requirements

- Python 3.6+
- Windows OS
- USB drivers for target device
- Device with USB debugging enabled

## Installation

No installation required. The tool uses existing SamFirm components:
- ADB tools from `lib/bin/adb.exe`
- Fastboot tools from `lib/bin/fastboot.exe`
- MTK tools from `MTK/` directory
- Qualcomm tools from `QLM/` directory
- iOS tools from `iOS/` directory
- Windows Phone tools from `WindowsPhone/` directory
- BlackBerry tools from `BlackBerry/` directory
- Tizen tools from `Tizen/` directory
- KaiOS tools from `KaiOS/` directory
- HarmonyOS tools from `HarmonyOS/` directory
- Exynos tools from `Exynos/` directory
- HiSilicon tools from `HiSilicon/` directory
- Unisoc tools from `Unisoc/` directory
- Symbian tools from `Symbian/` directory
- webOS tools from `webOS/` directory
- Bada tools from `Bada/` directory
- Maemo tools from `Maemo/` directory
- MeeGo tools from `MeeGo/` directory
- Firefox OS tools from `FirefoxOS/` directory
- Vivo tools from `Vivo/` directory
- Realme tools from `Realme/` directory
- Honor tools from `Honor/` directory
- Meizu tools from `Meizu/` directory
- ZTE tools from `ZTE/` directory
- Nubia tools from `Nubia/` directory
- Coolpad tools from `Coolpad/` directory
- Gionee tools from `Gionee/` directory
- LeEco tools from `LeEco/` directory
- Replica tools from `Replica/` directory
- Chinese Generic tools from `ChineseGeneric/` directory

## Usage

### Basic Usage

```bash
python universal_factory_reset.py
```

This will:
1. Detect connected device
2. Identify platform automatically
3. Perform safety checks
4. Ask for confirmation
5. Execute factory reset

### Force Specific Platform

```bash
python universal_factory_reset.py --platform mtk
python universal_factory_reset.py --platform qualcomm
python universal_factory_reset.py --platform samsung
python universal_factory_reset.py --platform generic
python universal_factory_reset.py --platform ios
python universal_factory_reset.py --platform harmonyos
python universal_factory_reset.py --platform exynos
python universal_factory_reset.py --platform hisilicon
python universal_factory_reset.py --platform unisoc
python universal_factory_reset.py --platform miui
python universal_factory_reset.py --platform coloros
python universal_factory_reset.py --platform oxygenos
python universal_factory_reset.py --platform oneui
python universal_factory_reset.py --platform emui
python universal_factory_reset.py --platform intel
python universal_factory_reset.py --platform nvidia
python universal_factory_reset.py --platform windows_phone
python universal_factory_reset.py --platform blackberry
python universal_factory_reset.py --platform tizen
python universal_factory_reset.py --platform kaios
python universal_factory_reset.py --platform symbian
python universal_factory_reset.py --platform webos
python universal_factory_reset.py --platform bada
python universal_factory_reset.py --platform maemo
python universal_factory_reset.py --platform meego
python universal_factory_reset.py --platform firefox_os
python universal_factory_reset.py --platform vivo
python universal_factory_reset.py --platform realme
python universal_factory_reset.py --platform honor
python universal_factory_reset.py --platform meizu
python universal_factory_reset.py --platform zte
python universal_factory_reset.py --platform nubia
python universal_factory_reset.py --platform coolpad
python universal_factory_reset.py --platform gionee
python universal_factory_reset.py --platform leeco
python universal_factory_reset.py --platform replica
python universal_factory_reset.py --platform chinese_generic
```

### Skip Confirmation (Use with Caution)

```bash
python universal_factory_reset.py --no-confirm
```

## Platform-Specific Notes

### iOS Devices (iPhone/iPad)

- Requires idevice tools (libimobiledevice)
- Supports idevicebackup2 erase method
- Can put device into recovery mode for iTunes/Finder reset
- DFU mode requires manual intervention
- Requires iTunes/Finder for complete restore
- Device must be unlocked and trusted

### MTK (MediaTek) Devices

- Device must be in BROM mode for low-level reset
- To enter BROM: Remove battery, hold volume buttons, connect USB
- Fallback to ADB method if BROM mode unavailable
- Uses MTK DA loader from `MTK/Loader/`

### Qualcomm Devices

- Uses QLM tools from `QLM/` directory
- Supports EDL mode reset
- Fallback to ADB method if low-level tools unavailable

### Samsung Devices

- Uses ADB-based factory reset
- Reboots to recovery mode
- Performs wipe data command
- Supports both stock and custom recovery
- OneUI variant detection supported

### HarmonyOS (Huawei)

- Similar to Android, uses ADB method
- EMUI variant detection supported
- HiSilicon chipset detection supported
- Fallback to generic ADB if specific tools unavailable

### Exynos Chipset Devices

- Uses Exynos tools from `Exynos/` directory
- Low-level format when tools available
- Fallback to ADB method
- Common in Samsung devices

### HiSilicon Chipset Devices

- Uses HiSilicon tools from `HiSilicon/` directory
- Kirin chipset detection supported
- Low-level format when tools available
- Fallback to ADB method
- Common in Huawei devices

### Unisoc Chipset Devices

- Uses Unisoc tools from `Unisoc/` directory
- Spreadtrum chipset detection supported
- Low-level format when tools available
- Fallback to ADB method
- Common in budget Android devices

### MIUI (Xiaomi)

- Android-based, uses ADB method
- Xiaomi/Redmi device detection
- Supports standard recovery wipe
- May require Mi account removal after reset

### ColorOS (Oppo)

- Android-based, uses ADB method
- Oppo device detection
- Supports standard recovery wipe
- May require Oppo account verification

### OxygenOS (OnePlus)

- Android-based, uses ADB method
- OnePlus device detection
- Supports standard recovery wipe
- Fastboot unlock may be required

### OneUI (Samsung)

- Samsung's Android skin
- Uses Samsung ADB method
- Enhanced Samsung device detection
- Supports Samsung recovery commands

### EMUI (Huawei)

- Huawei's Android skin
- Uses ADB method
- Huawei device detection
- May require Huawei account verification

### Intel/NVIDIA Chipset Devices

- Uses Fastboot wipe method
- Reboots to bootloader
- Performs fastboot -w command
- Common in tablets and Shield devices

### Windows Phone Devices

- Requires Windows Phone Recovery Tool
- Settings > About > Reset your phone
- Manual intervention typically required
- Legacy platform support

### BlackBerry Devices

- Requires BlackBerry Link or Desktop Software
- Security Wipe from device settings
- Manual intervention typically required
- Legacy platform support

### Tizen Devices

- Samsung Tizen platform (TVs, wearables)
- ADB fallback available
- Settings > Reset > Factory Data Reset
- Manual intervention may be required

### KaiOS Devices

- Feature phone platform
- Settings > Reset > Factory Reset
- Manual intervention typically required
- Code: *#*7738#*#* for hard reset

### Symbian Devices

- Nokia legacy platform
- Code: *#7370# for soft reset
- Code: *#7780# for hard reset
- Nokia PC Suite support
- Manual intervention required

### webOS Devices

- HP/Palm legacy platform
- webOS Doctor tool required
- Settings > Device Info > Reset Options
- Manual intervention required

### Bada Devices

- Samsung legacy platform
- Samsung Kies tool support
- Settings > Privacy > Factory Data Reset
- Code: *2767*3855# for hard reset

### Maemo Devices

- Nokia N900 legacy platform
- Nokia Flasher tool support
- Settings > Control Panel > Device > Clear Device
- Manual intervention required

### MeeGo Devices

- Nokia N9 legacy platform
- Settings > Reset > Factory Reset
- Manual intervention required
- Limited tool support

### Firefox OS Devices

- Mozilla legacy platform
- Settings > Device Information > Reset
- Firefox OS Simulator tools
- Manual intervention required

### Vivo Devices (Funtouch OS)

- Vivo uses Funtouch OS (Android-based)
- ADB-based factory reset
- Settings > System > Reset > Factory Data Reset
- May require Vivo account verification

### Realme Devices (Realme UI)

- Realme uses Realme UI (Android-based)
- ADB-based factory reset
- Settings > Additional Settings > Backup & Reset > Erase All Data
- May require Realme account verification

### Honor Devices (Magic UI)

- Honor uses Magic UI (Android-based)
- ADB-based factory reset
- Settings > System & Updates > Reset > Factory Data Reset
- May require Honor account verification

### Meizu Devices (Flyme OS)

- Meizu uses Flyme OS (Android-based)
- ADB-based factory reset
- Settings > Accounts > Flyme account > Factory Reset
- May require Flyme account verification

### ZTE Devices (MiFavor)

- ZTE uses MiFavor (Android-based)
- ADB-based factory reset
- Settings > Backup & Reset > Factory Data Reset
- Supports both stock and custom recovery

### Nubia Devices (Red Magic OS)

- Nubia uses Red Magic OS (Android-based)
- ADB-based factory reset
- Settings > System > Reset > Factory Data Reset
- Gaming-focused devices

### Coolpad Devices

- Coolpad Android devices
- ADB-based factory reset
- Settings > Backup & Reset > Factory Data Reset
- Budget Chinese smartphones

### Gionee Devices (Amigo OS)

- Gionee uses Amigo OS (Android-based)
- ADB-based factory reset
- Settings > Backup & Reset > Factory Data Reset
- May require Gionee account verification

### LeEco/Letv Devices (EUI)

- LeEco/Letv uses EUI (Android-based)
- ADB-based factory reset
- Settings > Backup & Reset > Factory Data Reset
- Legacy Chinese brand

### Replica/Clone Devices

- Fake/clone device detection
- ADB-based factory reset
- WARNING: Limited functionality
- May have security risks
- Manual intervention may be required

### Generic Chinese Smartphones

- Generic Shenzhen manufacturers
- ADB-based factory reset
- Settings > Backup & Reset > Factory Data Reset
- Variable quality and functionality
- Manual intervention may be required

### Generic ADB Devices

- Works with any Android device with USB debugging
- Reboots to recovery mode
- Attempts multiple recovery commands
- Compatible with TWRP, stock recovery, and others
- Automatic OEM unlock check and enable before reset

## OEM Unlock Feature

The tool now includes automatic OEM unlock functionality for all Android-based devices:

### How It Works

1. **Automatic Detection**: The tool checks if the device supports OEM unlock
2. **Status Verification**: Checks current OEM unlock status via ADB and Fastboot
3. **Automatic Enable**: If OEM unlock is not enabled, the tool attempts to enable it:
   - Enables OEM unlock setting via ADB
   - Reboots to bootloader if needed
   - Sends fastboot unlock commands
   - Handles device confirmation prompts
4. **Comprehensive Coverage**: Works with all Android platforms (MTK, Qualcomm, Samsung, Xiaomi, Oppo, OnePlus, Huawei, Vivo, Realme, Honor, Meizu, ZTE, Nubia, etc.)

### OEM Unlock Methods Used

- `fastboot flashing unlock` (modern Android devices)
- `fastboot oem unlock` (legacy devices)
- `fastboot oem unlock-go` (alternative method)
- ADB settings command to enable OEM unlock option

### Important Notes

- **Device Confirmation**: Some devices require manual confirmation on the device screen when unlocking
- **Carrier Restrictions**: Some carrier-locked devices may not allow OEM unlock
- **Data Loss Warning**: OEM unlock may wipe user data on some devices
- **Time Required**: The unlock process may take 30-60 seconds
- **Bootloader Mode**: The tool automatically reboots to bootloader when needed

### Troubleshooting OEM Unlock

If OEM unlock fails:

1. **Enable Developer Options**: Go to Settings > About > Tap Build Number 7 times
2. **Enable OEM Unlock**: In Developer Options, enable "OEM Unlocking"
3. **Bootloader Unlock**: Some devices require bootloader unlock code from manufacturer
4. **Carrier Lock**: Contact carrier to unlock device if carrier-locked
5. **Check Logs**: Review log files in `Log/` directory for detailed error information

## Force Account Removal Feature

The tool now includes automatic force removal of all linked accounts before factory reset:

### Supported Accounts

The tool detects and removes:

- **Google Accounts** (Gmail, Google Play, Google Drive, etc.)
- **Samsung Accounts** (Samsung Cloud, Samsung Pay, etc.)
- **Xiaomi/MIUI Accounts** (Mi Cloud, Mi Account, etc.)
- **Oppo/ColorOS Accounts** (Oppo Cloud, HeyTap, etc.)
- **Huawei/Honor Accounts** (Huawei ID, Honor Cloud, etc.)
- **Vivo Accounts** (Vivo Cloud, BBK Account, etc.)
- **Realme Accounts** (Realme Cloud, HeyTap, etc.)
- **Meizu/Flyme Accounts** (Flyme Account, Meizu Cloud, etc.)
- **ZTE Accounts** (ZTE Cloud, MiFavor, etc.)
- **iCloud Accounts** (iOS devices - requires manual intervention)
- **Third-party Accounts** (Microsoft, Facebook, Twitter, Instagram, WhatsApp, WeChat, Alibaba, Amazon)

### How It Works

1. **Account Detection**: Scans device for all linked accounts via ADB
2. **Force Removal**: Clears account data and credentials using package manager
3. **Manufacturer-Specific**: Uses platform-specific removal methods for each brand
4. **Settings Reset**: Resets device provisioning and sync settings
5. **Comprehensive Coverage**: Works across all supported platforms

### Removal Methods

- **Google Accounts**: Clears Google Play Services, Google Services Framework, sync adapters
- **Manufacturer Accounts**: Clears manufacturer-specific account packages and cloud services
- **Account Manager**: Clears Android account manager data
- **Device Provisioning**: Resets device provisioned flag to remove account locks
- **Sync Settings**: Disables auto-sync to prevent account reconnection

### Important Notes

- **Data Loss**: Account removal will delete synced data associated with accounts
- **Security**: Some accounts may require passwords for complete removal
- **iCloud**: iCloud removal requires manual intervention (device passcode, Apple ID password, or DFU mode)
- **Carrier Accounts**: Some carrier-specific accounts may require carrier intervention
- **Two-Factor Auth**: Accounts with 2FA may require additional verification
- **Cloud Backup**: Cloud backups may still exist on manufacturer servers

### Account Removal by Platform

#### Samsung/OneUI
- Samsung account
- Samsung Cloud
- Samsung contacts sync
- Samsung account service

#### Xiaomi/MIUI
- Xiaomi account
- MIUI cloud service
- MIUI cloud backup
- Mi Account

#### Oppo/ColorOS
- Oppo account
- ColorOS account
- HeyTap account
- Oppo Cloud

#### Huawei/EMUI/HarmonyOS/Honor
- Huawei ID
- Huawei Cloud
- Honor Cloud
- HiSuite sync

#### Vivo
- Vivo account
- BBK account
- Vivo Cloud

#### Realme
- Realme account
- HeyTap account
- Realme Cloud

#### Meizu/Flyme
- Meizu account
- Flyme account
- Meizu Cloud

#### ZTE
- ZTE account
- ZTE Cloud
- MiFavor sync

#### iOS
- iCloud (automatic removal via multiple methods)
- Apple ID
- iTunes sync

### Automatic iCloud Removal Methods

The tool now includes comprehensive automatic iCloud removal using 6 different methods:

#### Method 1: idevice-based Removal (libimobiledevice)
- Uses libimobiledevice tools (ideviceinfo, idevicebackup2, ideviceenterrecovery)
- Removes activation lock via idevicebackup2
- Erases device data
- Enters recovery mode for further processing
- Works on all iOS devices with USB connection

#### Method 2: DFU Mode Removal
- Puts device into DFU (Device Firmware Update) mode
- Uses irecovery to send DFU commands
- Attempts custom IPSW restore for activation bypass
- Supports DFU image injection
- Works on devices that support DFU mode

#### Method 3: checkra1n-based Removal
- Uses checkra1n jailbreak tool (based on checkm8 exploit)
- Automatically puts device into DFU mode
- Executes checkra1n for jailbreak
- Uses SSH to remove activation lock files
- Clears configuration profiles and preferences
- Restarts SpringBoard to apply changes
- Works on A5-A11 devices (iPhone 5s to iPhone X)

#### Method 4: Exploit-based Removal
- Detects device model and iOS version
- Uses checkm8 exploit for A5-A11 devices
- Uses limera1n exploit for older devices (iPhone 3GS, iPhone 4, iPad 1-2)
- Automatically selects appropriate exploit based on hardware
- Supports wide range of legacy devices

#### Method 5: Hardware-based Removal
- Uses hardware-based unlock tools (iRemove, iBypasser, Chimera Tool)
- Supports serial number-based bypass
- Integrates with commercial hardware solutions
- Requires specialized hardware tools in iOS/hardware/ directory
- Works with devices that have hardware unlock support

#### Method 6: Server-based Bypass
- Uses server-based bypass tools
- Supports API-based bypass integration
- Remote bypass capabilities
- Requires server tools in iOS/server/ directory
- Can integrate with external bypass services

### iCloud Removal Process

The automatic iCloud removal process:

1. **Method Selection**: Tries each method sequentially until success
2. **Device Detection**: Identifies iOS device, model, and version
3. **Exploit Matching**: Selects appropriate exploit based on device
4. **Automatic Execution**: Executes removal without user intervention
5. **Fallback**: If one method fails, tries the next automatically
6. **Logging**: All attempts logged for troubleshooting

### Supported Devices for iCloud Removal

#### checkm8 Exploit (A5-A11)
- iPhone 5s, 6, 6 Plus, 6s, 6s Plus, SE (1st gen)
- iPhone 7, 7 Plus, 8, 8 Plus, X
- iPad Air, iPad Air 2, iPad Mini 2, 3, 4
- iPad Pro (12.9" 1st/2nd gen, 9.7", 10.5")
- iPad (5th-8th gen)
- iPod Touch (6th gen)

#### limera1n Exploit (Older)
- iPhone 3GS, 4
- iPad 1, 2, 3, 4
- iPod Touch (3rd, 4th gen)
- Apple TV 2

#### DFU Mode (All Devices)
- All iOS devices that support DFU mode
- Requires custom IPSW for activation bypass

#### Hardware Tools (Varies)
- Depends on specific hardware tool capabilities
- Supports newer devices (iPhone XS and later)
- Requires commercial hardware unlock tools

### Requirements for iCloud Removal

- **libimobiledevice**: For idevice-based methods
- **checkra1n**: For checkra1n-based removal (A5-A11 devices)
- **irecovery**: For DFU mode operations
- **SSH Client**: For post-jailbreak file removal
- **Hardware Tools**: For hardware-based removal (optional)
- **Server Tools**: For server-based bypass (optional)
- **Custom IPSW**: For DFU restore (optional)

### Directory Structure

```
iOS/
├── checkra1n/
│   └── checkra1n.exe
├── limera1n/
│   └── limera1n.exe
├── hardware/
│   ├── iRemove_Hardware.exe
│   ├── iBypasser_Hardware.exe
│   ├── chimera_tool.exe
│   ├── unlock_tool.exe
│   └── bypass_tool.exe
└── server/
    ├── server_bypass.exe
    ├── cloud_bypass.exe
    ├── activation_bypass.exe
    └── remote_bypass.exe
```

### Important Notes

- **Service Center Use**: These methods are intended for device service centers
- **Device Ownership**: Only use on devices you own or have authorization to service
- **Data Loss**: iCloud removal will erase all device data
- **Success Rate**: Success depends on device model, iOS version, and method used
- **Tool Availability**: Some methods require additional tools to be installed
- **Newer Devices**: iPhone XS and later may require hardware or server-based methods
- **Backup**: Always backup data before attempting iCloud removal

### Troubleshooting iCloud Removal

If iCloud removal fails:

1. **Check Tool Availability**: Ensure required tools are installed
2. **Verify Device Model**: Confirm device is supported by selected method
3. **DFU Mode**: Ensure device can enter DFU mode properly
4. **USB Connection**: Use original USB cable and direct port
5. **Driver Installation**: Install Apple USB drivers
6. **Tool Compatibility**: Ensure tools support device iOS version
7. **Hardware Tools**: For newer devices, use hardware-based methods
8. **Server Integration**: Configure server-based bypass if available
9. **Check Logs**: Review log files in `Log/` directory
10. **Multiple Attempts**: Tool will automatically try all methods

### Troubleshooting Account Removal

If account removal fails:

1. **Check Permissions**: Ensure ADB has necessary permissions
2. **Device Root**: Some accounts may require root access for complete removal
3. **Manual Removal**: Use device Settings > Accounts to manually remove accounts
4. **Password Required**: Some accounts require password for removal
4. **Cloud Deletion**: Manually delete data from manufacturer cloud services
5. **Check Logs**: Review log files in `Log/` directory for detailed error information
6. **Factory Reset**: Account removal is followed by factory reset which will clear remaining data

## Credential Extraction Feature

The tool now includes automatic credential extraction before account removal:

### What Gets Extracted

The tool extracts the following credentials before removing accounts:

#### Android Devices
- **Account Credentials**: Account manager dump, account tokens, Google account info, sync settings
- **WiFi Credentials**: WiFi configuration, secure settings, WPA supplicant config (root), WiFi status
- **Browser Credentials**: Chrome login data and cookies, Firefox profiles, Samsung Internet data
- **App Credentials**: Shared preferences and databases from common apps (Facebook, Instagram, Twitter, WhatsApp, WeChat, Snapchat, TikTok, Reddit, Netflix, Spotify, Amazon, eBay, PayPal, Dashlane, LastPass, KeePass)
- **Saved Passwords**: Autofill data, trust service data, keystore data
- **Database Credentials**: Contacts database, SMS/MMS database, settings database

#### iOS Devices
- **Keychain Credentials**: Keychain backup via idevicebackup2, keychain dump via SSH (jailbreak)
- **WiFi Credentials**: WiFi MAC address, WiFi configuration plist (jailbreak)
- **App Credentials**: Installed apps list, app containers (jailbreak)

### How It Works

1. **Automatic Extraction**: Credentials are extracted automatically before account removal
2. **Platform Detection**: Tool detects Android or iOS device and uses appropriate methods
3. **File Creation**: Creates timestamped credentials file in `Log/` directory
4. **Comprehensive Coverage**: Extracts from multiple sources (system databases, app data, browser storage, etc.)
5. **Root/Jailbreak Support**: Uses advanced methods if device is rooted or jailbroken
6. **Fallback Methods**: Uses alternative methods if primary extraction fails

### Credential File Format

Credentials are saved to: `Log/extracted_credentials_YYYYMMDD_HHMMSS.txt`

File structure:
```
============================================================
EXTRACTED CREDENTIALS
============================================================
Timestamp: 2026-05-21 20:30:00
Platform: android

============================================================
ANDROID ACCOUNT CREDENTIALS
============================================================
Account Manager Dump:
[Account data...]

Account Tokens:
[Token data...]

Google Account Info:
[Google account data...]

Sync Settings:
[Sync settings...]

============================================================
WIFI CREDENTIALS
============================================================
WiFi Configuration:
[WiFi config...]

WiFi Secure Settings:
[WiFi secure settings...]

[Additional sections...]
```

### Extraction Methods

#### Android Credential Extraction
- `dumpsys account` - Account manager dump
- `dumpsys account accounts` - Account tokens
- `content query` - Google account info
- `settings list global` - Sync settings

#### WiFi Credential Extraction
- `dumpsys wifi` - WiFi configuration
- `settings list secure` - WiFi secure settings
- `su -c cat /data/misc/wifi/wpa_supplicant.conf` - WPA config (root)
- `dumpsys wifi show-status` - WiFi status

#### Browser Credential Extraction
- Chrome: Login Data and Cookies extraction via run-as
- Firefox: Profile data extraction via run-as
- Samsung Internet: Login Data extraction via run-as

#### App Credential Extraction
- Extracts shared preferences from common apps
- Extracts app databases
- Supports 15+ popular apps (Facebook, Instagram, Twitter, WhatsApp, etc.)

#### Saved Password Extraction
- `content query` - Autofill data
- `dumpsys trust` - Trust service data
- `dumpsys keystore` - Keystore data

#### Database Credential Extraction
- Contacts database dump via sqlite3 (root)
- SMS/MMS database dump via sqlite3 (root)
- Settings database dump via sqlite3 (root)

#### iOS Keychain Extraction
- `idevicebackup2 --keychain` - Keychain backup
- SSH `security dump-keychain` - Keychain dump (jailbreak)

#### iOS WiFi Extraction
- `ideviceinfo -k WiFiAddress` - WiFi MAC address
- SSH `cat /var/preferences/SystemConfiguration/com.apple.wifi.plist` - WiFi config (jailbreak)

#### iOS App Credential Extraction
- `ideviceinstaller -l` - Installed apps list
- SSH `ls /var/mobile/Containers/Data/Application` - App containers (jailbreak)

### Important Notes

- **Service Center Use**: Credential extraction is intended for device service centers
- **Data Privacy**: Extracted credentials contain sensitive information
- **Secure Storage**: Credentials files should be stored securely and deleted after use
- **Legal Compliance**: Only extract credentials from devices you own or have authorization to service
- **Root/Jailbreak**: Some extraction methods require root or jailbreak access
- **Encryption**: Some credentials may be encrypted and require decryption
- **Backup**: Credentials are extracted before account removal for data recovery purposes

### Supported Apps for Credential Extraction

#### Social Media
- Facebook (com.facebook.katana)
- Instagram (com.instagram.android)
- Twitter (com.twitter.android)
- Snapchat (com.snapchat.android)
- TikTok (com.tiktok.android)
- Reddit (com.reddit.frontpage)
- WeChat (com.tencent.mm)

#### Communication
- WhatsApp (com.whatsapp)

#### Entertainment
- Netflix (com.netflix.mediaclient)
- Spotify (com.spotify.music)

#### Shopping
- Amazon (com.amazon.mShop.android)
- eBay (com.ebay.mobile)
- PayPal (com.paypal.android.p2pmobile)

#### Password Managers
- Dashlane (com.dashlane)
- LastPass (com.lastpass.lpandroid)
- KeePass (com.keepass2android)

### Platform-Specific Credential Extraction

The tool provides platform-specific credential extraction for all supported devices:

#### Android-Based Platforms

All Android-based platforms include base Android extraction plus platform-specific additions:

**MTK (MediaTek)**
- Base Android extraction (accounts, WiFi, browser, app, saved passwords, databases)
- MTK service data via `dumpsys mediatek`
- MTK IMEI data from NVRAM (root)

**Qualcomm**
- Base Android extraction
- Qualcomm service data via `dumpsys qti`
- Qualcomm QCN data (root)

**Samsung/OneUI**
- Base Android extraction
- Samsung service data via `dumpsys samsung`
- Samsung context provider data
- Samsung Cloud data
- Samsung Knox security data

**Xiaomi/MIUI**
- Base Android extraction
- MIUI service data via `dumpsys miui`
- Mi Account data
- MIUI Cloud data

**Oppo/ColorOS**
- Base Android extraction
- ColorOS service data via `dumpsys coloros`
- Oppo account data

**Huawei/EMUI/HarmonyOS**
- Base Android extraction
- Huawei service data via `dumpsys huawei`
- Huawei ID data
- Huawei Cloud data

**Honor/Magic UI**
- Base Android extraction
- Honor service data via `dumpsys honor`
- Honor account data

**Vivo/Funtouch OS**
- Base Android extraction
- Vivo service data via `dumpsys vivo`
- Vivo account data

**Realme/Realme UI**
- Base Android extraction
- Realme service data via `dumpsys realme`
- Realme account data

**Meizu/Flyme**
- Base Android extraction
- Flyme service data via `dumpsys flyme`
- Meizu account data

**ZTE/MiFavor**
- Base Android extraction
- ZTE service data via `dumpsys zte`

**Nubia/Red Magic OS**
- Base Android extraction
- Nubia service data via `dumpsys nubia`

**Coolpad**
- Base Android extraction
- Coolpad service data via `dumpsys coolpad`

**Gionee/Amigo OS**
- Base Android extraction
- Gionee service data via `dumpsys gionee`

**LeEco/EUI**
- Base Android extraction
- LeEco service data via `dumpsys leeco`

**Intel**
- Base Android extraction
- Intel service data via `dumpsys intel`

**NVIDIA**
- Base Android extraction
- NVIDIA service data via `dumpsys nvidia`

**Replica/Chinese Generic**
- Base Android extraction
- Replica service data via `dumpsys replica`

**Chinese Generic**
- Base Android extraction

#### Legacy Platforms

**Symbian**
- Uses Nokia-specific tools if available
- Tools: symbian_extract.exe, nokia_backup.exe
- Extracts Symbian-specific credential data

**webOS**
- Uses Palm/webOS-specific tools if available
- Tools: webos_extract.exe, palm_backup.exe
- Extracts webOS-specific credential data

**Bada**
- Uses Samsung Bada-specific tools if available
- Tools: bada_extract.exe, samsung_bada_backup.exe
- Extracts Bada-specific credential data

**Maemo**
- Uses Nokia Maemo-specific tools if available
- Tools: maemo_extract.exe, nokia_n900_backup.exe
- Extracts Maemo-specific credential data

**MeeGo**
- Uses Nokia MeeGo-specific tools if available
- Tools: meego_extract.exe, nokia_n9_backup.exe
- Extracts MeeGo-specific credential data

**Firefox OS**
- Uses Mozilla Firefox OS-specific tools if available
- Tools: firefox_os_extract.exe, mozilla_backup.exe
- Extracts Firefox OS-specific credential data

### Platform-Specific Tool Directories

For legacy platforms, the tool looks for extraction tools in the following directories:

```
iOS/
├── symbian/
│   ├── symbian_extract.exe
│   └── nokia_backup.exe
├── webos/
│   ├── webos_extract.exe
│   └── palm_backup.exe
├── bada/
│   ├── bada_extract.exe
│   └── samsung_bada_backup.exe
├── maemo/
│   ├── maemo_extract.exe
│   └── nokia_n900_backup.exe
├── meego/
│   ├── meego_extract.exe
│   └── nokia_n9_backup.exe
└── firefox_os/
    ├── firefox_os_extract.exe
    └── mozilla_backup.exe
```

### Extraction Coverage by Platform

**Comprehensive Coverage (All Android-based):**
- Account credentials
- WiFi credentials
- Browser credentials
- App credentials (15+ apps)
- Saved passwords
- Database credentials
- Platform-specific service data
- Platform-specific account data

**Legacy Platforms:**
- Platform-specific credential data via dedicated tools
- Coverage depends on tool availability

## Device Lock Removal Feature

The tool now includes automatic device lock removal before factory reset:

### What Gets Removed

The tool removes the following lock types:

#### Android Devices
- **PIN Lock**: Numeric PIN code
- **Password Lock**: Alphanumeric password
- **Pattern Lock**: Gesture pattern
- **Fingerprint Data**: Stored fingerprint templates
- **Face Unlock Data**: Stored face recognition data

#### iOS Devices
- **Passcode**: Numeric or alphanumeric passcode
- **Touch ID Data**: Stored fingerprint templates
- **Face ID Data**: Stored facial recognition data

### How It Works

1. **Automatic Removal**: Lock is removed automatically before factory reset
2. **Platform Detection**: Tool detects Android or iOS device and uses appropriate methods
3. **Multiple Methods**: Tries multiple removal methods for maximum success
4. **Root/Jailbreak Support**: Uses advanced methods if device is rooted or jailbroken
5. **Biometric Data**: Also removes fingerprint and face unlock/ID data

### Android Lock Removal Methods

#### Method 1: ADB File Removal
- Removes `/data/system/locksettings.db` - Lock settings database
- Removes `/data/system/locksettings.db-shm` - Shared memory file
- Removes `/data/system/locksettings.db-wal` - Write-ahead log
- Removes `/data/system/password.db` - Password database
- Removes `/data/system/gesture.key` - Pattern key file

#### Method 2: Settings Disable
- Uses `settings put secure lockscreen_disabled 1` to disable lockscreen
- Attempts to disable lock via Android settings API

#### Method 3: Master Clear Broadcast
- Sends `android.intent.action.MASTER_CLEAR` broadcast
- Triggers system lock clearing service

#### Method 4: Root Access
- Uses `su -c` to remove lock files with root privileges
- Removes lock databases and keys with elevated permissions
- More effective on rooted devices

#### Method 5: Keyguard Disable
- Attempts to disable keyguard via window manager
- Uses `wm disallow-captions` command

### iOS Passcode Removal Methods

#### Method 1: Device Erase
- Uses `idevicebackup2 --erase` to erase device
- Removes passcode as part of device erase
- Most effective method for non-jailbroken devices

#### Method 2: Jailbreak SSH Removal
- Removes `/var/db/lockdown` via SSH (jailbreak required)
- Removes `/var/Keychains/lockdata.plist` via SSH
- Removes `/private/var/Keychains/lockdata.plist` via SSH
- Requires jailbroken device with SSH access

### Biometric Data Removal

#### Android Fingerprint Removal
- Removes `/data/system/users/0/fpdata.db` - Fingerprint database
- Removes `/data/system/users/0/settings_fingerprint.xml` - Fingerprint settings
- Uses root access for complete removal
- Clears fingerprint service via `pm clear com.android.settings`

#### Android Face Unlock Removal
- Removes `/data/system/users/0/facedata.db` - Face unlock database
- Removes `/data/system/users/0/settings_face.xml` - Face unlock settings
- Uses root access for complete removal
- Clears face unlock service

#### iOS Touch ID Removal
- Removes `/var/db/TouchID` via SSH (jailbreak required)
- Removes `/private/var/db/TouchID` via SSH (alternate path)
- Requires jailbroken device with SSH access

#### iOS Face ID Removal
- Removes `/var/db/FaceID` via SSH (jailbreak required)
- Removes `/private/var/db/FaceID` via SSH (alternate path)
- Requires jailbroken device with SSH access

### Important Notes

- **Service Center Use**: Device lock removal is intended for device service centers
- **Data Loss**: Lock removal may require device erase on iOS
- **Root/Jailbreak**: Some methods require root or jailbreak access
- **Security**: Lock removal disables device security features
- **Backup**: Lock removal is followed by factory reset which will clear all data
- **Legal Compliance**: Only remove locks from devices you own or have authorization to service
- **Success Rate**: Success depends on device model, Android/iOS version, and security settings

### Lock Removal by Platform

#### Android
- PIN lock removal via database deletion
- Password lock removal via database deletion
- Pattern lock removal via gesture.key deletion
- Fingerprint data removal
- Face unlock data removal
- Multiple fallback methods

#### iOS
- Passcode removal via device erase
- Passcode removal via jailbreak SSH
- Touch ID data removal (jailbreak)
- Face ID data removal (jailbreak)
- Requires idevice tools or jailbreak

### Troubleshooting Lock Removal

If lock removal fails:

1. **Check Permissions**: Ensure ADB has necessary permissions
2. **Root Access**: Android lock removal may require root access
3. **Jailbreak**: iOS lock removal may require jailbreak for SSH access
4. **Device Erase**: iOS passcode removal may require device erase
5. **Security Settings**: Some devices have enhanced security that prevents lock removal
6. **Encryption**: Encrypted devices may require additional steps
7. **Check Logs**: Review log files in `Log/` directory for detailed error information
8. **Manual Removal**: Some locks may require manual removal via device settings
9. **Factory Reset**: Lock removal is followed by factory reset which will clear remaining data
10. **Device Reboot**: Reboot device after lock removal attempts

### Security Considerations

- **Device Security**: Lock removal disables device security features
- **Data Protection**: Lock removal may expose device data
- **Authorization**: Only remove locks from devices you own or have authorization to service
- **Service Center Use**: This feature is intended for device service centers
- **Legal Compliance**: Ensure compliance with local laws and regulations
- **Audit Trail**: Maintain audit trail of lock removal activities
- **Data Backup**: Lock removal is followed by factory reset - ensure data is backed up if needed

## Network Unlock Feature

The tool now includes automatic network unlock (SIM/carrier unlock) before factory reset:

### What Gets Unlocked

The tool ensures the following network locks are removed:

#### Android Devices
- **SIM Lock**: Carrier SIM lock
- **Network Lock**: Network provider lock
- **Carrier Lock**: Carrier-specific restrictions
- **Regional Lock**: Geographic restrictions

#### iOS Devices
- **SIM Lock**: Carrier SIM lock
- **Network Lock**: Network provider lock
- **Activation Lock**: iCloud activation (separate from network lock)
- **Carrier Bundle Lock**: Carrier-specific restrictions

### How It Works

1. **Automatic Detection**: Checks if device is network locked
2. **Platform Detection**: Detects Android or iOS device
3. **Multiple Methods**: Tries multiple unlock methods for maximum success
4. **Manufacturer-Specific**: Uses manufacturer-specific unlock methods
5. **Carrier Unlock**: Attempts carrier unlock via service codes
6. **Root/Jailbreak Support**: Uses advanced methods if device is rooted or jailbroken

### Android Network Unlock Methods

#### Method 1: Service Menu
- Opens network unlock settings via ADB
- Launches `com.android.settings/.Settings$NetworkUnlockSettingsActivity`

#### Method 2: SIM Lock Data Removal
- Removes `/data/misc/radio/config` - Radio configuration
- Removes `/data/misc/radio/sim_lock` - SIM lock data

#### Method 3: Root Access
- Uses `su -c` to remove lock files with root privileges
- Removes radio config and SIM lock data with elevated permissions

#### Method 4: Settings Disable
- Uses `settings put global sim_lock 0` to disable SIM lock
- Attempts to disable lock via Android settings API

#### Method 5: Carrier Unlock Code
- Sends carrier unlock service code via `service call iphonesubinfo 3`
- Attempts to trigger carrier unlock

#### Method 6: Modem Reset
- Resets modem via `svc power reset`
- Attempts to clear network lock via modem reset

#### Method 7: Manufacturer-Specific
- Samsung: Samsung network unlock activity
- Xiaomi: MIUI network unlock activity
- Huawei: Huawei ID network unlock activity
- Oppo: Oppo network unlock activity
- Vivo: Vivo network unlock activity
- Realme: Realme network unlock activity

### iOS Network Unlock Methods

#### Method 1: Activation Bypass
- Uses `ideviceactivation --unlock` to bypass activation
- Attempts to remove network lock via activation bypass

#### Method 2: Jailbreak SSH Removal
- Removes `/var/root/Library/Lockdown` via SSH
- Removes carrier restrictions via jailbreak

#### Method 3: Carrier Bundle Removal
- Removes `/var/mobile/Library/Carrier Bundles` via SSH
- Removes carrier-specific restrictions

#### Method 4: Device Erase
- Uses `idevicebackup2 --erase` to erase device
- Removes network lock as part of device erase

### Network Lock Detection

#### Android Detection
- Checks SIM lock status via `service call iphonesubinfo 1`
- Checks telephony registry via `dumpsys telephony.registry`
- Checks settings via `settings get global sim_lock`

#### iOS Detection
- Checks activation state via `ideviceinfo -k ActivationState`
- Checks SIM lock status via `ideviceinfo -k SIMLockStatus`
- Detects unactivated devices that may be network locked

### Important Notes

- **Service Center Use**: Network unlock is intended for device service centers
- **Carrier Authorization**: Some network locks require carrier authorization
- **Unlock Code**: Some devices require carrier unlock code
- **Legal Compliance**: Only unlock devices you own or have authorization to service
- **Success Rate**: Success depends on carrier, device model, and lock type
- **Root/Jailbreak**: Some methods require root or jailbreak access
- **Carrier Contract**: Network unlock may violate carrier contract terms

### Network Unlock by Platform

#### Android
- SIM lock removal via data deletion
- Network lock removal via settings
- Carrier unlock via service codes
- Manufacturer-specific unlock activities
- Multiple fallback methods

#### iOS
- SIM lock removal via activation bypass
- Network lock removal via jailbreak SSH
- Carrier bundle removal
- Device erase for complete unlock
- Requires idevice tools or jailbreak

### Supported Manufacturers for Network Unlock

- Samsung/OneUI
- Xiaomi/MIUI
- Huawei/EMUI/HarmonyOS
- Oppo/ColorOS
- Vivo/Funtouch OS
- Realme/Realme UI

### Troubleshooting Network Unlock

If network unlock fails:

1. **Check Lock Status**: Verify device is actually network locked
2. **Carrier Contact**: Contact carrier for unlock code
3. **Root Access**: Android unlock may require root access
4. **Jailbreak**: iOS unlock may require jailbreak for SSH access
5. **Unlock Code**: Some carriers require official unlock code
6. **Contract Status**: Check if device is still under carrier contract
7. **IMEI Status**: Check IMEI blacklist status
8. **Check Logs**: Review log files in `Log/` directory
9. **Manual Unlock**: Some locks require manual carrier unlock
10. **Hardware Tools**: For newer devices, use hardware unlock tools

### Security Considerations

- **Carrier Authorization**: Only unlock devices with carrier authorization
- **Legal Compliance**: Ensure compliance with local laws and regulations
- **Service Center Use**: This feature is intended for device service centers
- **Contract Terms**: Network unlock may violate carrier contract terms
- **IMEI Blacklist**: Devices on IMEI blacklist cannot be unlocked
- **Data Protection**: Network unlock may expose device to unauthorized use
- **Authorization**: Only unlock devices you own or have authorization to service

## Comprehensive Security Override Feature

The tool now includes automatic comprehensive security override before factory reset:

### What Gets Overridden

The tool overrides the following security measures:

#### Android Security Overrides
- **FRP (Factory Reset Protection)**: Bypasses Google account verification after reset
- **Bootloader Lock**: Unlocks bootloader for custom ROM installation
- **System Partition**: Mounts system partition as read-write
- **SELinux**: Disables SELinux security enforcement
- **Root Access**: Gains root access for advanced operations
- **App Permissions**: Overrides app permission restrictions
- **Security Apps**: Removes security-related system apps
- **Encryption**: Bypasses device encryption
- **Manufacturer Security**: Bypasses manufacturer-specific security (Knox, MIUI, Huawei, etc.)
- **SafetyNet/Play Integrity**: Bypasses Google SafetyNet and Play Integrity API
- **Device Attestation**: Bypasses device attestation checks
- **Hardware Security**: Bypasses TEE/TrustZone hardware security
- **Verified Boot**: Bypasses Android Verified Boot
- **Keystore**: Bypasses hardware-backed keystore

#### iOS Security Overrides
- **Activation Lock**: Bypasses iCloud activation lock
- **Jailbreak**: Jailbreaks device for SSH access
- **Security Restrictions**: Removes iOS security restrictions
- **iCloud**: Bypasses iCloud account verification
- **MDM Profile**: Removes Mobile Device Management profile
- **Passcode**: Bypasses iOS passcode
- **Security Certificates**: Removes security certificates

### How It Works

1. **Automatic Detection**: Detects device platform and security measures
2. **Platform-Specific**: Uses appropriate methods for Android vs iOS
3. **Multiple Methods**: Tries multiple bypass methods for maximum success
4. **Manufacturer-Specific**: Uses manufacturer-specific bypass methods
5. **Root/Jailbreak Support**: Uses advanced methods if device is rooted or jailbroken
6. **Comprehensive Coverage**: Covers all major security measures

### Android Security Override Methods

#### FRP Bypass
- Removes FRP profile data from `/data/misc/profiles`
- Clears Google Play Services
- Removes FRP data via root from `/data/system/frp`
- Disables FRP via settings
- Removes provisioning data

#### Bootloader Unlock
- Fastboot unlock via `fastboot oem unlock`
- Flashing unlock via `fastboot flashing unlock`
- Critical unlock via `fastboot oem unlock-go`
- Force unlock via ADB property
- Removes bootloader lock files via root

#### System Partition Mounting
- Remounts system partition as read-write
- Remounts vendor partition as read-write
- Remounts product partition as read-write
- Disables verity
- Disables verity via root

#### SELinux Disabling
- Sets SELinux to permissive mode
- Sets SELinux property to permissive
- Removes SELinux policy data via root
- Modifies SELinux config via root

#### Root Access
- Checks for existing root access
- Tries common root methods (su, supolicy, magisk, superuser, daemonsu)
- Attempts temporary root
- Installs temporary root (Magisk)
- Attempts exploit-based root (checkra1n, checkm8)

#### App Permission Overrides
- Grants all permissions to all apps
- Grants dangerous permissions (contacts, SMS, camera, location, storage)
- Disables package verification
- Enables non-market app installation
- Grants all runtime permissions

#### Security App Removal
- Removes Google Play Services
- Removes Google Play Store
- Removes Samsung Knox
- Removes MIUI Security Center
- Removes ColorOS Security Check
- Removes Huawei Security
- Removes Vivo Security
- Removes Realme Security
- Removes Oppo Security
- Removes device admin
- Removes contact and telephony providers

#### Encryption Bypass
- Removes encryption keys from `/data/misc/vold`
- Sets encryption state to unencrypted
- Removes keymaster data via root
- Removes keystore data via root

#### Manufacturer-Specific Security Bypass

**Samsung Knox**
- Removes Knox app and container
- Removes Knox data via root
- Disables Knox via settings
- Removes Knox bootloader data

**Xiaomi MIUI**
- Removes MIUI security center
- Removes MIUI system data via root
- Disables MIUI security via settings

**Huawei**
- Removes Huawei security app
- Removes Huawei system data via root
- Disables Huawei security via settings

**Oppo**
- Removes Oppo security app
- Removes Oppo system data via root

**Vivo**
- Removes Vivo security app
- Removes Vivo system data via root

**Realme**
- Removes Realme security app
- Removes Realme system data via root

#### SafetyNet/Play Integrity Bypass
- Clears Google Play Services
- Removes SafetyNet data via root
- Disables SafetyNet via settings
- Installs SafetyNet bypass module

#### Device Attestation Bypass
- Removes attestation data via root
- Disables attestation via settings
- Removes keybox data via root

#### Hardware Security Bypass (TEE/TrustZone)
- Removes TEE data via root
- Removes TrustZone data via root
- Disables hardware security via property

#### Verified Boot Bypass
- Disables verified boot
- Disables verified boot via root
- Removes verified boot data via root
- Disables AVB via property

#### Keystore Bypass
- Removes keystore data
- Removes keystore data via root
- Removes user keystore via root
- Clears keystore service

### iOS Security Override Methods

#### Activation Lock Bypass
- Uses ideviceactivation bypass
- Removes activation data via SSH (jailbreak)

#### Jailbreak
- Checks for checkra1n
- Attempts checkra1n jailbreak
- Attempts checkm8 exploit

#### Security Restrictions Removal
- Removes iOS restrictions via SSH
- Removes configuration profiles via SSH

#### iCloud Bypass
- Removes iCloud accounts via SSH
- Removes iCloud keychain via SSH

#### MDM Profile Removal
- Removes MDM profile via SSH
- Removes MDM data via SSH

#### Passcode Bypass
- Removes passcode data via SSH
- Removes keychain via SSH

#### Security Certificate Removal
- Removes system trust store via SSH
- Removes root certificates via SSH

### Important Notes

- **Service Center Use**: Security override is intended for device service centers
- **Root/Jailbreak**: Some methods require root or jailbreak access
- **Manufacturer Authorization**: Some security measures require manufacturer authorization
- **Legal Compliance**: Only override security on devices you own or have authorization to service
- **Success Rate**: Success depends on device model, Android/iOS version, and security settings
- **Data Loss**: Security override may result in data loss
- **Warranty**: Security override may void device warranty

### Security Override by Platform

#### Android
- FRP bypass
- Bootloader unlock
- System partition mounting
- SELinux disabling
- Root access
- App permission overrides
- Security app removal
- Encryption bypass
- Manufacturer-specific security bypass
- SafetyNet/Play Integrity bypass
- Device attestation bypass
- Hardware security bypass
- Verified boot bypass
- Keystore bypass

#### iOS
- Activation lock bypass
- Jailbreak
- Security restrictions removal
- iCloud bypass
- MDM profile removal
- Passcode bypass
- Security certificate removal

### Supported Manufacturers for Security Override

- Samsung/OneUI (Knox)
- Xiaomi/MIUI
- Huawei/EMUI/HarmonyOS
- Oppo/ColorOS
- Vivo/Funtouch OS
- Realme/Realme UI

### Troubleshooting Security Override

If security override fails:

1. **Check Root Access**: Android override may require root access
2. **Check Jailbreak**: iOS override may require jailbreak for SSH access
3. **Check Bootloader**: Bootloader unlock may require OEM unlock
4. **Check Encryption**: Encrypted devices may require decryption first
5. **Check Manufacturer Security**: Some manufacturer security requires specific tools
6. **Check Logs**: Review log files in `Log/` directory
7. **Check Device Model**: Some methods are model-specific
8. **Check Android/iOS Version**: Some methods are version-specific
9. **Manual Override**: Some security measures require manual override
10. **Hardware Tools**: For newer devices, use hardware bypass tools

### Security Considerations

- **Device Security**: Security override disables device security features
- **Data Protection**: Security override may expose device data
- **Authorization**: Only override security on devices you own or have authorization to service
- **Service Center Use**: This feature is intended for device service centers
- **Legal Compliance**: Ensure compliance with local laws and regulations
- **Warranty**: Security override may void device warranty
- **Data Loss**: Security override may result in data loss
- **Audit Trail**: Maintain audit trail of security override activities
- **Data Backup**: Security override is followed by factory reset - ensure data is backed up if needed

## Integrated Specialized Tools

The tool now includes all specialized unlocking tools integrated directly, eliminating the need for external hardware unlock boxes, FRP bypass tools, iCloud bypass services, and other specialized software.

### Integrated Hardware Exploits

**iOS Hardware Exploits**
- **checkra1n**: Hardware exploit for iOS jailbreak (A5-A11 devices)
- **checkm8**: USB DFU exploit for iOS (A5-A11 devices)
- **limera1n**: Legacy DFU exploit for older iOS devices
- **irecovery**: DFU mode command injection and exploitation

### Integrated Manufacturer-Specific Tools

**Samsung**
- **Samsung Diagnostic Mode**: Service menu access for Knox bypass
- **Samsung Service Menu**: Hidden service menu for security bypass
- **Samsung UART Communication**: Hardware-level communication for Knox removal
- **Samsung-specific ADB Commands**: Manufacturer-specific security bypass commands

**Xiaomi**
- **Mi Account Bypass**: Automatic Mi account authentication bypass
- **Xiaomi EDL Mode**: Emergency Download mode exploitation
- **Firehose Loader**: EDL mode bootloader unlock
- **Xiaomi Testpoint Method**: Hardware testpoint for unlock
- **Mi Unlock Tool**: Official Xiaomi Mi Unlock tool integration

**Huawei**
- **Huawei ID Bypass**: Automatic Huawei ID authentication bypass
- **Huawei Testpoint Method**: Hardware testpoint for unlock
- **Huawei EDL Mode**: Emergency Download mode exploitation
- **Huawei Unlock Algorithm**: Algorithmic unlock code generation

**Oppo/Vivo/Realme**
- **Deep Testing Mode**: Manufacturer deep testing mode for unlock
- **Oppo Unlock Tool**: Oppo-specific unlock tool integration
- **Vivo Unlock Tool**: Vivo-specific unlock tool integration
- **Realme Unlock Tool**: Realme-specific unlock tool integration

### Integrated FRP Bypass Tools

**FRP Bypass APKs**
- Samsung FRP bypass APK
- Google FRP bypass APK
- Xiaomi FRP bypass APK
- Huawei FRP bypass APK
- Oppo FRP bypass APK
- Vivo FRP bypass APK
- Realme FRP bypass APK

**FRP Bypass Methods**
- OTG cable method automation
- Talkback method automation
- Google account verification bypass
- FRP database manipulation
- Google Play Services removal

### Integrated iCloud Bypass Tools

**iCloud Activation Lock Bypass**
- iRemove tools integration
- Server-based iCloud bypass
- DNS bypass method
- Custom IPSW restore
- Activation lock removal server
- SSH-based bypass methods

### Integrated iOS DFU Exploitation

**DFU Mode Exploitation**
- irecovery DFU command injection
- checkm8 DFU exploit
- limera1n DFU exploit
- SSH-based DFU bypass
- Auto-boot disable via SSH

### Integrated IMEI Unlock Tools

**IMEI Unlock Algorithms**
- IMEI unlock algorithm implementation
- Carrier unlock code generation
- Network lock database manipulation
- SIM unlock server communication
- IMEI repair functionality
- Manufacturer-specific unlock codes

### Integrated Hardware Unlock Boxes

**Hardware Unlock Box Emulation**
- SigmaKey protocol emulation
- Z3X Samsung tool functionality
- Chimera tool protocols
- Octoplus Suite functionality
- NCK Dongle functionality
- UnlockTool functionality

### Integrated Forensic Extraction

**Forensic Extraction Capabilities**
- Cellebrite-like extraction
- GrayKey-like passcode cracking
- Mobile forensic protocols
- Data extraction algorithms
- Decryption methods

### Integrated Custom Firmware

**Custom Firmware Bundling**
- Custom IPSW files for iOS
- Custom ROMs for Android
- Firmware modification algorithms
- Firmware flashing automation
- Bootloader image manipulation

### Integrated Brute-Force Attacks

**Brute-Force Attack Methods**
- Passcode brute-force algorithms
- Pattern lock brute-force
- PIN brute-force
- Password dictionary attacks
- GPU-accelerated cracking

### Integrated Server Infrastructure

**Bypass Server Services**
- Bypass API server
- Account verification bypass
- Carrier unlock server
- FRP bypass server
- iCloud bypass server

### Integrated Cryptographic Attacks

**Cryptographic Attack Methods**
- AES decryption algorithms
- RSA key extraction
- Hash cracking
- Cryptographic key recovery
- Secure element exploitation

### Tool Directory Structure

The tool expects the following directory structure for integrated tools:

```
SamFirm/
├── ios/
│   ├── checkra1n/
│   │   └── checkra1n.exe
│   ├── checkm8/
│   │   ├── checkm8.exe
│   │   └── checkm8_dfu.exe
│   ├── limera1n/
│   │   └── limera1n.exe
│   ├── irecovery/
│   │   └── irecovery.exe
│   ├── iremove/
│   │   └── iremove.exe
│   └── custom_ipsw/
│       └── bypass_ipsw.ipsw
├── tools/
│   ├── samsung/
│   │   └── samsung_unlock.exe
│   ├── xiaomi/
│   │   ├── MiUnlock.exe
│   │   └── firehose_loader.exe
│   ├── huawei/
│   │   └── huawei_edl.exe
│   ├── oppo/
│   │   └── oppo_unlock.exe
│   ├── vivo/
│   │   └── vivo_unlock.exe
│   ├── realme/
│   │   └── realme_unlock.exe
│   ├── frp_bypass/
│   │   ├── frp_bypass_samsung.apk
│   │   ├── frp_bypass_google.apk
│   │   ├── frp_bypass_xiaomi.apk
│   │   ├── frp_bypass_huawei.apk
│   │   ├── frp_bypass_oppo.apk
│   │   ├── frp_bypass_vivo.apk
│   │   └── frp_bypass_realme.apk
│   ├── sigmakey/
│   │   └── sigmakey.exe
│   ├── z3x/
│   │   └── z3x.exe
│   ├── chimera/
│   │   └── chimera.exe
│   ├── octoplus/
│   │   └── octoplus.exe
│   ├── nck/
│   │   └── nck.exe
│   ├── unlocktool/
│   │   └── unlocktool.exe
│   ├── cellebrite/
│   │   └── cellebrite.exe
│   ├── graykey/
│   │   └── graykey.exe
│   └── custom_roms/
│       └── (custom ROMs for various devices)
```

### Important Notes

- **Tool Availability**: Integrated tools are checked for availability before use
- **Automatic Download**: Some tools can be automatically downloaded if not present
- **Fallback Methods**: If integrated tools fail, the tool falls back to ADB-based methods
- **No External Dependencies**: All specialized tools are integrated, eliminating external dependencies
- **Comprehensive Coverage**: Covers all major device manufacturers and security measures
- **Service Center Use**: This feature is intended for device service centers
- **Legal Compliance**: Only use on devices you own or have authorization to service

### Troubleshooting Integrated Tools

If integrated tools fail:

1. **Check Tool Availability**: Verify tool binaries exist in the correct directories
2. **Check Tool Permissions**: Ensure tools have execute permissions
3. **Check Device Compatibility**: Verify device is supported by the integrated tool
4. **Check Driver Installation**: Ensure USB drivers are installed for hardware tools
5. **Check Network Connection**: Some tools require network for server communication
6. **Check Logs**: Review log files in `Log/` directory for detailed error messages
7. **Fallback to ADB**: Tool automatically falls back to ADB-based methods if integrated tools fail
8. **Manual Intervention**: Some devices may still require manual intervention
9. **Hardware Connection**: Some tools require hardware connections (testpoint, UART)
10. **Tool Updates**: Integrated tools may need updates for newer devices

### Security Considerations

- **Tool Integrity**: Integrated tools are checked for integrity before execution
- **No External Dependencies**: All tools are bundled, reducing security risks
- **Audit Trail**: All tool executions are logged for audit purposes
- **Authorization**: Only use integrated tools on devices you own or have authorization to service
- **Service Center Use**: This feature is intended for device service centers
- **Legal Compliance**: Ensure compliance with local laws and regulations
- **Data Protection**: Integrated tools may access device data for bypass operations
- **Warranty**: Using integrated tools may void device warranty

### Troubleshooting Credential Extraction

If credential extraction fails:

1. **Check Permissions**: Ensure ADB has necessary permissions
2. **Root Access**: Some extractions require root access (su command)
3. **Jailbreak**: iOS extractions may require jailbreak for SSH access
4. **App Debugging**: Some apps may not allow run-as access
5. **Encryption**: Encrypted credentials may require decryption keys
6. **File Access**: Check if credential directories exist
7. **Tool Availability**: Ensure required tools (sqlite3, idevicebackup2) are installed
8. **Check Logs**: Review log files in `Log/` directory for detailed error information
9. **Manual Extraction**: Some credentials may require manual extraction via device settings
10. **Security Restrictions**: Some devices have security restrictions that prevent extraction

### Security Considerations

- **Sensitive Data**: Extracted credentials contain highly sensitive information
- **Secure Storage**: Store credential files in encrypted, secure location
- **Access Control**: Limit access to credential files to authorized personnel only
- **Data Retention**: Delete credential files immediately after use
- **Compliance**: Ensure compliance with data protection regulations (GDPR, CCPA, etc.)
- **Authorization**: Only extract credentials with proper authorization
- **Audit Trail**: Maintain audit trail of credential extraction activities

## Safety Features

1. **Device Connection Check**: Verifies device is connected and authorized
2. **Platform Detection**: Identifies correct reset method
3. **User Confirmation**: Requires explicit "YES" confirmation
4. **Logging**: All actions logged to `Log/factory_reset_YYYYMMDD_HHMMSS.log`
5. **Timeout Protection**: Commands have timeout to prevent hanging

## Pre-Reset Checklist

- [ ] Enable USB debugging on device (Android)
- [ ] Install appropriate USB drivers
- [ ] Backup important data (factory reset deletes everything)
- [ ] Ensure device has sufficient battery charge
- [ ] Close other ADB-using applications
- [ ] For MTK: Device in BROM mode (if using low-level reset)
- [ ] For iOS: Device unlocked and trusted computer
- [ ] For iOS: Install iTunes/Finder
- [ ] For iOS: Install libimobiledevice tools
- [ ] For Fastboot: Enable OEM unlock (if required)
- [ ] For Huawei: Have Huawei account credentials ready

## Troubleshooting

### Device Not Detected

- Check USB cable (use original if possible)
- Verify USB debugging is enabled (Android)
- Install correct USB drivers
- Try different USB port
- Restart ADB server: `adb kill-server && adb start-server`
- For iOS: Check if device is unlocked and trusted
- For iOS: Verify libimobiledevice is installed

### iOS Reset Fails

- Ensure device is unlocked and trusted
- Install libimobiledevice tools
- Check iTunes/Finder is installed
- Try DFU mode manually
- Verify USB connection
- Check if device requires passcode entry

### MTK Low-Level Reset Fails

- Ensure device is in BROM mode
- Check MTK drivers are installed
- Verify DA loader file exists
- Try ADB fallback method
- Remove battery before connecting USB

### Qualcomm Reset Fails

- Check QLM tools are present
- Verify Qualcomm drivers installed
- Try EDL mode if available
- Use ADB fallback method
- Check device is in correct mode

### HarmonyOS/EMUI Reset Fails

- Check if HiSilicon tools are available
- Verify Huawei drivers installed
- Try generic ADB method
- May require Huawei account verification
- Check if device is locked to carrier

### Exynos/HiSilicon/Unisoc Reset Fails

- Verify chipset-specific tools are installed
- Check drivers for chipset manufacturer
- Try ADB fallback method
- Ensure device is in correct mode
- Check if bootloader is locked

### MIUI/ColorOS/OxygenOS Reset Fails

- Check if device requires account verification
- Try standard ADB method
- Verify OEM unlock is enabled (for Fastboot)
- Check if device has custom recovery
- May require manufacturer tool for complete reset

### Fastboot Reset Fails

- Ensure device is in bootloader mode
- Verify fastboot tool is installed
- Check if OEM unlock is enabled
- Try ADB method as fallback
- Reboot to bootloader manually if needed

### Recovery Commands Fail

- Device may have custom recovery
- Try manual recovery menu selection
- Use `--platform generic` for standard ADB reset
- Check recovery type (TWRP vs stock)
- Try fastboot wipe if bootloader unlocked

## Log Files

Logs are stored in `Log/` directory with format:
```
factory_reset_YYYYMMDD_HHMMSS.log
```

Logs include:
- Timestamp for each action
- Device detection results
- Platform identification
- Command outputs
- Success/failure status

## Examples

### Auto-Detect and Reset

```bash
python universal_factory_reset.py
```

Output:
```
============================================================
UNIVERSAL FACTORY RESET TOOL
============================================================
[2024-01-15 10:30:00] Detecting device platform...
[2024-01-15 10:30:02] ADB devices output:
List of devices attached
12345678	device
[2024-01-15 10:30:05] Device properties retrieved
[2024-01-15 10:30:05] Detected MTK platform
[2024-01-15 10:30:05] Platform: mtk
[2024-01-15 10:30:05] Performing safety checks...
[2024-01-15 10:30:06] Device model: SM-A123
[2024-01-15 10:30:06] Android version: 13
[2024-01-15 10:30:06] Safety checks passed
```

### Force Qualcomm Reset

```bash
python universal_factory_reset.py --platform qualcomm
```

### iOS Reset

```bash
python universal_factory_reset.py --platform ios
```

### HarmonyOS Reset

```bash
python universal_factory_reset.py --platform harmonyos
```

### MIUI (Xiaomi) Reset

```bash
python universal_factory_reset.py --platform miui
```

### Automated Reset (No Confirmation)

```bash
python universal_factory_reset.py --no-confirm
```

## Important Warnings

⚠️ **FACTORY RESET DELETES ALL USER DATA**
- All apps will be uninstalled
- All user data will be erased
- Device will return to factory state
- This action cannot be undone

⚠️ **USE AT YOUR OWN RISK**
- Ensure you have backups
- Verify correct device is connected
- Don't disconnect during reset process
- Follow platform-specific instructions

## Support

For issues:
1. Check log files in `Log/` directory
2. Verify USB drivers are installed
3. Ensure device is in correct mode
4. Try ADB fallback method

## License

This tool is part of SamFirm project. Use responsibly and only on devices you own or have authorization to modify.

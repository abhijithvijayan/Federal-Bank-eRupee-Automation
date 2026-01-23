# Federal Bank eRupee Automation

Windows batch scripts to automate eRupee transactions using ADB (Android Debug Bridge) over WiFi.

## Purpose

This tool was built for Federal Bank employees to perform bulk transactions for server load testing and stress testing purposes. It enables automated execution of multiple eRupee transactions to evaluate server performance under high-volume conditions.

## Prerequisites

- Windows OS
- `adb.exe` placed in the same directory as the scripts
  - Download from [Android SDK Platform Tools](https://developer.android.com/tools/releases/platform-tools)
  - Extract and copy `adb.exe` to this folder
- Android device with:
  - USB Debugging enabled
  - Wireless Debugging enabled
  - Federal Bank eRupee app installed

## Files

| File | Description |
|------|-------------|
| `setup.bat` | Configure ADB connection (IP, port, pairing) |
| `automate.bat` | Run the automation loop |
| `config.ini` | Stores saved IP and port (auto-generated) |

## Usage

### 1. Initial Setup

Run `setup.bat` first to configure the connection:

```
setup.bat
```

This will:
- Prompt for your Android device's IP address
- Optionally pair with the device (required for first-time wireless debugging)
- Establish the ADB connection
- Save configuration to `config.ini`

### 2. Run Automation

After setup, run `automate.bat`:

```
automate.bat
```

Enter the number of loops when prompted. Each loop performs:
1. Navigate to Home
2. Select Avatar
3. Open Send screen
4. Swipe to select options
5. Confirm Send
6. Enter PIN
7. Submit transaction

## Notes

- The script uses hardcoded screen coordinates - these may need adjustment for different screen resolutions
- Ensure the eRupee app is open before running automation
- PIN entry coordinates are configured for a specific PIN pattern

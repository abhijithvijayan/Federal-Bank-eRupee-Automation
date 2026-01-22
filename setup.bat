@echo off
setlocal EnableDelayedExpansion

echo ===================================================
echo          eRupee SETUP & CONNECTION
echo ===================================================
echo.

:: --- 0. CHECK FOR ADB ---
if not exist "%~dp0adb.exe" (
    echo [ERROR] adb.exe not found!
    echo Please move this file into the 'platform-tools' folder.
    pause
    exit /b
)

:: --- 1. LOAD CONFIG ---
set "CONFIG_FILE=%~dp0config.ini"
set "SAVED_IP="
set "SAVED_PORT="

if exist "!CONFIG_FILE!" (
    for /f "tokens=1,2 delims==" %%A in (!CONFIG_FILE!) do (
        if "%%A"=="IP" set "SAVED_IP=%%B"
        if "%%A"=="PORT" set "SAVED_PORT=%%B"
    )
)

:: --- 2. SETUP IP ---
if defined SAVED_IP goto FOUND_IP
goto ASK_IP

:FOUND_IP
echo Found saved IP: !SAVED_IP!
echo Press ENTER to use it, or type a new one.
set "IP_INPUT="
set /p "IP_INPUT=> "
if "!IP_INPUT!"=="" (
    set "IP_ADDR=!SAVED_IP!"
) else (
    set "IP_ADDR=!IP_INPUT!"
)
goto STEP_PAIR

:ASK_IP
echo Enter IP Address (e.g., 192.168.1.4):
set /p "IP_ADDR=> "

:: --- 3. PAIRING ---
:STEP_PAIR
echo.
echo ---------------------------------------------------
echo Do you need to PAIR first? (y/n)
echo ---------------------------------------------------
set "DO_PAIR=n"
set /p "DO_PAIR=> "

if /i "!DO_PAIR!"=="y" goto PERFORM_PAIR
goto STEP_CONNECT

:PERFORM_PAIR
echo.
echo Enter PAIRING Port:
set /p "PAIR_PORT=> "
echo Enter PAIRING Code:
set /p "PAIR_CODE=> "
echo Pairing...
"%~dp0adb.exe" pair !IP_ADDR!:!PAIR_PORT! !PAIR_CODE!
echo Pairing done. Check phone for NEW Port.

:: --- 4. CONNECTING ---
:STEP_CONNECT
echo.
echo ---------------------------------------------------
echo Do you need to CONNECT? (y/n)
echo (Say 'y' if you just paired OR restarted phone)
echo ---------------------------------------------------
set "DO_CONNECT=n"
set /p "DO_CONNECT=> "

if /i "!DO_CONNECT!"=="y" goto PERFORM_CONNECT
goto CHECK_SAVED_PORT

:PERFORM_CONNECT
echo.
echo Enter NEW Connection Port:
set /p "CONN_PORT=> "
echo Clearing old connections...
"%~dp0adb.exe" disconnect
echo Connecting...
"%~dp0adb.exe" connect !IP_ADDR!:!CONN_PORT!
goto SAVE_CONFIG

:CHECK_SAVED_PORT
if defined SAVED_PORT goto USE_SAVED
goto ASK_PORT

:USE_SAVED
set "CONN_PORT=!SAVED_PORT!"
echo Using saved port: !CONN_PORT!
goto SAVE_CONFIG

:ASK_PORT
echo [WARNING] No saved port found.
echo Enter current Connection Port:
set /p "CONN_PORT=> "

:SAVE_CONFIG
:: Save settings
(
echo IP=!IP_ADDR!
echo PORT=!CONN_PORT!
) > "!CONFIG_FILE!"

echo.
echo ===================================================
echo    CONFIGURATION SAVED. YOU CAN RUN THE BOT NOW.
echo ===================================================
pause
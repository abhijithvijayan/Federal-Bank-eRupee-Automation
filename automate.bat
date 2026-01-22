@echo off
setlocal EnableDelayedExpansion

echo ===================================================
echo            eRupee AUTOMATION LOOP
echo ===================================================

:: --- 1. READ CONFIG FILE ---
set "CONFIG_FILE=%~dp0config.ini"
set "TARGET_IP="

if not exist "!CONFIG_FILE!" (
    echo [ERROR] config.ini not found!
    echo Please run the CONNECTION SCRIPT first to set up IP/Port.
    pause
    exit /b
)

:: Read IP and PORT from file
for /f "tokens=1,2 delims==" %%A in (!CONFIG_FILE!) do (
    if "%%A"=="IP" set "LOADED_IP=%%B"
    if "%%A"=="PORT" set "LOADED_PORT=%%B"
)

:: Combine into Target
set "TARGET_IP=!LOADED_IP!:!LOADED_PORT!"

echo Target Device: !TARGET_IP!
echo.

:: --- 2. CONNECT (REFRESH) ---
:: We reconnect just to be safe, using the data from file
"%~dp0adb.exe" connect !TARGET_IP! >nul 2>&1

:: --- INPUT: ASK FOR NUMBER OF LOOPS ---
:ASK_INPUT
echo.
echo ------------------------------------------
echo   How many loops do you want to run?
echo ------------------------------------------
set "MAX_LOOPS="
set /p "MAX_LOOPS=> "

:: Check if input is empty
if "%MAX_LOOPS%"=="" goto ASK_INPUT

:: Initialize Counter
set "CURRENT_LOOP=1"

:LOOP_START
:: --- CHECK: Are we done? ---
if !CURRENT_LOOP! gtr !MAX_LOOPS! goto FINISHED

echo.
echo =================================================
echo    RUNNING LOOP !CURRENT_LOOP! OF !MAX_LOOPS!
echo =================================================

:: 1. Click Home
echo [1] Clicking Home...
"%~dp0adb.exe" -s !TARGET_IP! shell input tap 482 2592
timeout /t 2 /nobreak >nul
 
:: 2. Click Avatar
echo [2] Clicking Avatar...
"%~dp0adb.exe" -s !TARGET_IP! shell input tap 155 2291
timeout /t 5 /nobreak >nul
 
:: 3. Click Send
echo [3] Clicking Send...
"%~dp0adb.exe" -s !TARGET_IP! shell input tap 628 1667
timeout /t 2 /nobreak >nul
 
:: 4. Horizontal Swipe
echo [4] Swiping Horizontal...
"%~dp0adb.exe" -s !TARGET_IP! shell input swipe 1170 864 65 864 300
timeout /t 1 /nobreak >nul
 
:: 5. Vertical Swipe
echo [5] Swiping Vertical...
"%~dp0adb.exe" -s !TARGET_IP! shell input swipe 651 1528 651 872 300
timeout /t 1 /nobreak >nul
 
:: 6. Click Send Rupees
echo [6] Clicking Send Rupees...
"%~dp0adb.exe" -s !TARGET_IP! shell input tap 631 2466
timeout /t 1 /nobreak >nul
 
:: 7. PIN Entry (1-1-1-3-3-3 logic)
echo [7] Entering PIN...
"%~dp0adb.exe" -s !TARGET_IP! shell input tap 272 2082
powershell -command "Start-Sleep -Milliseconds 100"
"%~dp0adb.exe" -s !TARGET_IP! shell input tap 272 2082
powershell -command "Start-Sleep -Milliseconds 100"
"%~dp0adb.exe" -s !TARGET_IP! shell input tap 272 2082
powershell -command "Start-Sleep -Milliseconds 100"
"%~dp0adb.exe" -s !TARGET_IP! shell input tap 1018 2082
powershell -command "Start-Sleep -Milliseconds 100"
"%~dp0adb.exe" -s !TARGET_IP! shell input tap 1018 2082
powershell -command "Start-Sleep -Milliseconds 100"
"%~dp0adb.exe" -s !TARGET_IP! shell input tap 1018 2082
powershell -command "Start-Sleep -Milliseconds 100"
 
:: 8. Submit
echo [8] Submitting...
"%~dp0adb.exe" -s !TARGET_IP! shell input tap 1024 2612
 
:: 9. Wait
echo [9] Cycle Complete. Waiting 3s...
timeout /t 4 /nobreak >nul

:: --- INCREMENT COUNTER AND REPEAT ---
set /a CURRENT_LOOP+=1
goto LOOP_START

:FINISHED
echo.
echo =================================================
echo         ALL !MAX_LOOPS! LOOPS COMPLETED.
echo =================================================
pause
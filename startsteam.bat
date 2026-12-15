@echo off
setlocal

echo [1/3] Starting Steam.exe
start "" "C:\Program Files (x86)\Steam\Steam.exe"

echo [2/3] Checking every 5 seconds if steamsysinfo.exe is running

:LOOP
tasklist /FI "IMAGENAME eq steam.exe" | find /I "steam.exe" >nul
if errorlevel 1 goto END

taskkill /F /IM "steamsysinfo.exe" >nul 2>&1
if not errorlevel 1 (
    echo [%TIME%] steamsysinfo.exe was terminated.
)

timeout /T 5 /NOBREAK >nul
goto LOOP

:END
echo [3/3] Steam.exe is not running, exiting
timeout /t 2 /nobreak >nul
exit /b

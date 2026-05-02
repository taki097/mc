@echo off
title EliteX GOD MODE BOOST
color 0a

echo ============================================
echo         ELITEX GOD MODE GAMING BOOST
echo ============================================
echo.

:: ===== STOP ALL NON-ESSENTIAL PROCESSES =====
echo [1/6] Killing background apps...
for %%i in (OneDrive.exe YourPhone.exe Teams.exe Discord.exe Chrome.exe Spotify.exe XboxApp.exe) do (
    taskkill /f /im %%i >nul 2>&1
)

:: ===== DEEP CLEAN TEMP + CACHE =====
echo [2/6] Deep cleaning system...
del /s /f /q %temp%\* >nul 2>&1
del /s /f /q C:\Windows\Temp\* >nul 2>&1
del /s /f /q C:\Windows\Prefetch\* >nul 2>&1

:: ===== NETWORK FULL RESET =====
echo [3/6] Resetting network stack...
ipconfig /flushdns >nul
ipconfig /release >nul
ipconfig /renew >nul
netsh int ip reset >nul
netsh winsock reset >nul

:: ===== POWER MAX PERFORMANCE =====
echo [4/6] Setting extreme performance mode...
powercfg -setactive SCHEME_MIN >nul

:: ===== DISABLE WINDOWS GAME LAG FEATURES =====
echo [5/6] Disabling lag features...
reg add "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 0 /f >nul
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v AppCaptureEnabled /t REG_DWORD /d 0 /f >nul

:: ===== MINECRAFT PRIORITY BOOST =====
echo [6/6] Boosting Minecraft...
wmic process where name="javaw.exe" CALL setpriority "high priority" >nul 2>&1

echo.
echo ============================================
echo           GOD MODE BOOST COMPLETE ✔
echo      System fully optimized for gaming
echo ============================================
pause
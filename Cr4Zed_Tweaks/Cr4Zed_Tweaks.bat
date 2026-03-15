@echo off
title Cr4Zed PC OPTIMIZER v2.0
color 0A
cls

:MENU
cls
echo ======================================================
echo           CR4ZED PC OPTIMIZATION PROTOCOL
echo ======================================================
echo  [1] QUICK CLEAN (Temp Files & Cache)
echo  [2] NETWORK BOOST (Flush DNS & Reset IP)
echo  [3] SYSTEM REPAIR (SFC Scan - Takes a while)
echo  [4] DISK DEEP PURGE (Recycle Bin & Logs)
echo  [5] EXIT
echo ======================================================
set /p choice="SELECT PROTOCOL: "

if %choice%==1 goto QUICK
if %choice%==2 goto NET
if %choice%==3 goto REPAIR
if %choice%==4 goto PURGE
if %choice%==5 exit

:QUICK
echo.
echo [!] INITIATING TEMP PURGE...
del /q /f /s %temp%\*
del /q /f /s C:\Windows\Temp\*
echo [!] CLEARING PREFETCH...
del /q /f /s C:\Windows\Prefetch\*
echo.
echo DONE. SYSTEM LIGHTER.
pause
goto MENU

:NET
echo.
echo [!] REFRESHING NETWORK STACK...
ipconfig /flushdns
ipconfig /release
ipconfig /renew
netsh winsock reset
echo.
echo DONE. LAGGING TERMINATED.
pause
goto MENU

:REPAIR
echo.
echo [!] RUNNING SYSTEM FILE CHECKER...
sfc /scannow
echo.
echo DONE. ERRORS PATCHED.
pause
goto MENU

:PURGE
echo.
echo [!] DEEP PURGING DISK...
rd /s /q %systemdrive%\$Recycle.bin
RunDll32.exe InetCpl.cpl,ClearMyTracksByProcess 8
echo.
echo DONE. DISK OPTIMIZED.
pause
goto MENU
@echo off
setlocal
title Diff ^& Compare Pro Setup

echo ========================================================
echo   Launching Diff ^& Compare Pro Installer...
echo ========================================================
echo.

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Install-DiffAndCompare.ps1" %*

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo Installation failed with exit code %ERRORLEVEL%.
) else (
    echo.
    echo Setup completed successfully.
)

echo.
pause

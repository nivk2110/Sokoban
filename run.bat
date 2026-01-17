@echo off
setlocal
cd /d "%~dp0"

:: Import Configuration
if not exist "config.bat" (
    echo ERROR: config.bat missing!
    pause
    exit /b 1
)
call config.bat

:: --- Visual Setup ---
title Run %APP_NAME%
cls
echo ============================================================
echo   %APP_NAME% Launcher
echo ============================================================
echo.

:: 1. Validation
echo [*] Checking for executable...
if not exist "%BUILD_DIR%\%EXE_NAME%" (
    echo.
    echo ERROR: "%BUILD_DIR%\%EXE_NAME%" not found.
    echo Please run build.bat first to compile your code.
    echo.
    pause
    exit /b 1
)

:: 2. Launch Sequence
echo [*] Launching %APP_NAME% in DOSBox...
echo.
echo     Close the DOSBox window to return to this menu.
echo.

:: We mount the build directory directly as C: for a cleaner DOS environment
:: This makes the game feel like it's running from its own "root"
dosbox -noconsole ^
-c "mount f ." ^
-c "f:" ^
-c "%BUILD_DIR%\%EXE_NAME%" ^
-c "exit"

:: 3. Clean Exit
echo.
echo ============================================================
echo   %APP_NAME% has closed.
echo ============================================================
timeout /t 3

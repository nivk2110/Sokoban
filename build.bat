@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"

:: Import Configuration
if not exist "config.bat" (
    echo ERROR: config.bat missing!
    pause
    exit /b 1
)
call config.bat

:: --- Visual Setup ---
title %APP_NAME% Build System
cls
echo ============================================================
echo   %APP_NAME% Assembly Build Tool
echo ============================================================
echo.

:: 1. Environment Validation
echo [1/3] Validating environment...
where dosbox >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo.
    echo ERROR: DOSBox was not found in your system PATH.
    pause
    exit /b 1
)

if not exist "%SRC_DIR%\%SRC_NAME%.asm" (
    echo ERROR: Source file "%SRC_DIR%\%SRC_NAME%.asm" is missing.
    pause
    exit /b 1
)

:: Prepare Build Directory
if not exist "%BUILD_DIR%" mkdir "%BUILD_DIR%"
echo.  - Cleaning old artifacts...
if exist "%BUILD_DIR%\%SRC_NAME%.exe" del "%BUILD_DIR%\%SRC_NAME%.exe"
echo.  - Done.

:: 2. Execution
echo [2/3] Compiling and Linking via DOSBox...
echo.     (Please follow instructions in the DOSBox window)

dosbox -noconsole ^
-c "mount f ." -c "f:" -c "cd %SRC_DIR%" ^
-c "..\%TASM_DIR%\tasm %SRC_NAME%.asm" ^
-c "..\%TASM_DIR%\tlink %SRC_NAME%.obj" ^
-c "copy %SRC_NAME%.obj ..\%BUILD_DIR%" ^
-c "copy %SRC_NAME%.exe ..\%BUILD_DIR%" ^
-c "del %SRC_NAME%.obj" ^
-c "del %SRC_NAME%.exe" ^
-c "pause" ^
-c "exit"

:: 3. Post-Build Analysis
echo [3/3] Finalizing...
if exist "%BUILD_DIR%\%SRC_NAME%.exe" (
    echo.
    echo ============================================================
    echo   BUILD SUCCESSFUL
    echo ============================================================
    echo   Output: %~dp0%BUILD_DIR%\%SRC_NAME%.exe
    echo ============================================================
) else (
    echo.
    echo ************************************************************
    echo   BUILD FAILED
    echo ************************************************************
    echo   Check the DOSBox window for syntax errors.
    echo ************************************************************
)

echo.
pause

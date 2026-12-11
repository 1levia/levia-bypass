@echo off
setlocal
title Levia Bypass by 7levia
set "TOOL_DIR=%~dp0"
set "NODE_BIN="
where node >nul 2>nul
if not errorlevel 1 set "NODE_BIN=node"
if not defined NODE_BIN if exist "C:\Program Files\nodejs\node.exe" set "NODE_BIN=C:\Program Files\nodejs\node.exe"
if not defined NODE_BIN if exist "%LOCALAPPDATA%\Programs\nodejs\node.exe" set "NODE_BIN=%LOCALAPPDATA%\Programs\nodejs\node.exe"
if not defined NODE_BIN goto :no_node
if "%~1"=="" goto :usage

echo ============================================================
echo   Levia Bypass by 7levia - Processing...
echo ============================================================
"%NODE_BIN%" "%TOOL_DIR%core\cli.mjs" %*
set "EXIT_CODE=%ERRORLEVEL%"
echo.
if not "%EXIT_CODE%"=="0" goto :failed
echo Done! Your video is ready to upload. (Credit: 7levia)
echo ============================================================
pause
exit /b 0

:failed
echo One or more videos failed to process. Check the log above.
echo ============================================================
pause
exit /b %EXIT_CODE%

:no_node
echo ============================================================
echo   Levia Bypass - Built by 7levia
echo ============================================================
echo.
echo   [ERROR] Node.js is not installed on this PC.
echo   Download Node.js LTS from: https://nodejs.org
echo   After installation finishes, drag ^& drop your videos again.
echo ============================================================
pause
exit /b 1

:usage
echo ============================================================
echo   Levia Bypass - Quality + FPS MP4 Bypass
echo   Credit: 7levia (@7levia on tiktok)
echo ============================================================
echo.
echo   How to use:
echo   Drag ^& drop one or more .mp4 files directly onto
echo   drop-here.bat in Windows File Explorer.
echo.
echo   Output: ^<filename^>_bypass.mp4 in the same folder.
echo   Your original video stays untouched.
echo   100%% local processing on your PC - no upload, no FFmpeg.
echo ============================================================
pause
exit /b 0

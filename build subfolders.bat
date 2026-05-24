@echo off
title Build IFMS Voucher Tool v3.7
echo =======================================================
echo   STARTING BUILD PROCESS FOR IFMS VOUCHER TOOL 3.7
echo =======================================================

:: 1. Ensure PyInstaller is installed
echo.
echo Checking for PyInstaller...
python -m pip install pyinstaller

:: 2. Clean up previous builds to prevent ghost errors
echo.
echo [1/3] Cleaning up old build folders...
if exist build rmdir /s /q build
if exist dist rmdir /s /q dist
if exist "3.7.spec" del /q "3.7.spec"

:: 3. Run PyInstaller
echo.
echo [2/3] Compiling Python script to executable...
pyinstaller --noconfirm --onedir --windowed --collect-all customtkinter --collect-all playwright "3.7.py"

:: 4. Portability: Copy Playwright Browsers into the new build
echo.
echo [3/3] Copying Playwright Chromium browsers for offline portability...
mkdir "dist\3.7\pw-browsers"
xcopy "%LOCALAPPDATA%\ms-playwright" "dist\3.7\pw-browsers\" /s /e /i /y

echo.
echo =======================================================
echo ✅ BUILD COMPLETE!
echo =======================================================
echo Your portable application is ready inside the "dist\3.7" folder.
echo You can zip the entire "3.7" folder and move it to any PC!
echo.
pause
@echo off
title IFMS Tool Builder v3.7

echo ============================================
echo Building IFMS Tool v3.7 EXE with Playwright
echo ============================================

cd /d "%~dp0"

echo.
echo [1/5] Cleaning old builds...
rmdir /s /q build 2>nul
rmdir /s /q dist 2>nul

echo.
echo [2/5] Installing dependencies...
pip install pyinstaller playwright customtkinter openpyxl pdfplumber pywin32 pillow pytesseract

echo.
echo [3/5] Downloading Playwright Chromium locally...
set PLAYWRIGHT_BROWSERS_PATH=pw-browsers
playwright install chromium

echo.
echo [4/5] Building EXE...
pyinstaller ^
--noconfirm ^
--onefile ^
--windowed ^
--icon=NONE ^
--add-data "pw-browsers;pw-browsers" ^
3.7.py

echo.
echo [5/5] Copying Playwright browsers near EXE...

if not exist "dist\pw-browsers" (
    xcopy /E /I /Y "pw-browsers" "dist\pw-browsers"
)

echo.
echo ============================================
echo BUILD COMPLETED SUCCESSFULLY
echo EXE Location:
echo %cd%\dist
echo ============================================

pause

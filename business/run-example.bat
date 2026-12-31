
@echo off

cd /d "%~dp0"

if not exist SMARTPOS.exe (
    call build.bat
)

if not exist SMARTPOS.exe exit /b 1

echo ==========================
echo SMARTPOS COBOL EXAMPLES
echo ==========================

echo.
echo SALE:
SMARTPOS.exe SALE 2 1200 0 0 500

echo.
echo INVENTORY:
SMARTPOS.exe INVENTORY 5 3

echo.
echo PROFITABILITY:
SMARTPOS.exe PROFITABILITY 2400 1000

echo.
echo CALCULATIONS:
SMARTPOS.exe CALCULATIONS 1000 10 0

pause

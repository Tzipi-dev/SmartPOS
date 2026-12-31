
@echo off
setlocal

cd /d "%~dp0\.."

if not exist SMARTPOS.exe call build.bat

if errorlevel 1 exit /b 1

set FAIL=0

echo Running SmartPOS COBOL tests...

SMARTPOS.exe SALE 2 1200 0 0 500 > "%TEMP%\smartpos-test.txt"

findstr /C:"TOTAL=2400.00" "%TEMP%\smartpos-test.txt" >nul

if errorlevel 1 (
    echo FAIL: SALE
    set FAIL=1
) else (
    echo PASS: SALE
)

SMARTPOS.exe INVENTORY 5 3 > "%TEMP%\smartpos-test.txt"

findstr /C:"NEW_STOCK=8.00" "%TEMP%\smartpos-test.txt" >nul

if errorlevel 1 (
    echo FAIL: INVENTORY
    set FAIL=1
) else (
    echo PASS: INVENTORY
)

SMARTPOS.exe PROFITABILITY 1200 500 > "%TEMP%\smartpos-test.txt"

findstr /C:"PROFIT=700.00" "%TEMP%\smartpos-test.txt" >nul

if errorlevel 1 (
    echo FAIL: PROFITABILITY
    set FAIL=1
) else (
    echo PASS: PROFITABILITY
)

SMARTPOS.exe INVENTORY 2 -5 > "%TEMP%\smartpos-test.txt"

findstr /C:"INSUFFICIENT_STOCK" "%TEMP%\smartpos-test.txt" >nul

if errorlevel 1 (
    echo FAIL: STOCK VALIDATION
    set FAIL=1
) else (
    echo PASS: STOCK VALIDATION
)

del "%TEMP%\smartpos-test.txt" >nul 2>nul

if "%FAIL%"=="1" (
    echo SOME TESTS FAILED
    exit /b 1
)

echo ALL TESTS PASSED


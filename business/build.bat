
@echo off

setlocal

cd /d "%~dp0"

where cobc >nul 2>nul

if errorlevel 1 (
    echo ERROR: GnuCOBOL was not found.
    echo Check your PATH configuration.
    exit /b 1
)

cobc -x -free -I copybooks -o SMARTPOS.exe src\SMARTPOS.cbl

if errorlevel 1 (
    echo Build failed.
    exit /b 1
)

echo.
echo Build completed successfully.
echo SMARTPOS.exe created.


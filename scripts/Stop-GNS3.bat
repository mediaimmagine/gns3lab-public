@echo off
REM Stop-GNS3.bat - Simple wrapper to run Stop-GNS3.ps1
REM Double-click this file to stop GNS3 safely

cd /d "%~dp0"
powershell.exe -ExecutionPolicy Bypass -File "%~dp0Stop-GNS3.ps1"
pause







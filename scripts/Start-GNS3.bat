@echo off
REM Start-GNS3.bat - Simple wrapper to run Start-GNS3.ps1
REM Double-click this file to start GNS3 safely

cd /d "%~dp0"
powershell.exe -ExecutionPolicy Bypass -File "%~dp0Start-GNS3.ps1"
pause







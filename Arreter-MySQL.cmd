@echo off
setlocal
cd /d "%~dp0"
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File "%~dp0scripts\BaseLocale.ps1" -Arreter
if errorlevel 1 pause

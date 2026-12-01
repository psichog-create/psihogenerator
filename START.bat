@echo off
setlocal
cd /d "%~dp0"
echo Starting local website...
if not exist "%~dp0server.ps1" (echo Missing server.ps1 & pause & exit /b 1)
if not exist "%~dp0index.html" (echo Missing index.html & pause & exit /b 1)
set "PS=%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe"
if not exist "%PS%" (echo Windows PowerShell not found & pause & exit /b 1)
"%PS%" -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0server.ps1"
echo Server stopped. Exit code: %errorlevel%
pause

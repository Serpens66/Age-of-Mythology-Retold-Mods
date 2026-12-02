@echo off
setlocal
where pwsh.exe >nul 2>nul
if errorlevel 1 (
    set "serpuiPowerShell=powershell.exe"
) else (
    set "serpuiPowerShell=pwsh.exe"
)
%serpuiPowerShell% -NoProfile -File "%~dp0Update-SerpUIFiles.ps1" %*
set "serpuiExitCode=%ERRORLEVEL%"
if "%~1"=="" pause
exit /b %serpuiExitCode%

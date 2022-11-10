@echo off
REM Wrapper to run the PowerShell commit-message rewrite script with the commit message file path
powershell -NoProfile -NonInteractive -File "%~dp0rewrite_commit_msg.ps1" "%~1"
exit /b %errorlevel%

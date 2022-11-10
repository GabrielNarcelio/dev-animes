@echo off
REM Wrapper to run the PowerShell sequence editor script with the sequence file path
powershell -NoProfile -NonInteractive -File "%~dp0sequence_editor.ps1" "%~1"
exit /b %errorlevel%

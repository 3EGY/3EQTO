@echo off
powershell.exe -NoProfile -File "%~dp0Apply-3EQTO.ps1" %*
if errorlevel 1 echo Application did not complete. Read the error above.
pause

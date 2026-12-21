@echo off
setlocal
cd /d "%~dp0"
echo Preparing Combata...
copy /y /b "GameData.00"+"GameData.01" "Combata.pck" >nul
if errorlevel 1 goto fail
for %%F in (Combata.pck) do if not "%%~zF"=="128817152" goto fail
start "" "Combata.exe" %*
exit /b
:fail
echo Extract the full folder to a writable drive and run Play.cmd again.
pause
exit /b 1

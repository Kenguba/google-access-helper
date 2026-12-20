@echo off
chcp 65001 >nul
taskkill /im mihomo.exe /f >nul 2>&1
del "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\GoogleAccessHelper.lnk" >nul 2>&1
echo Core stopped and auto-start removed.
echo Remove the extension in chrome://extensions, then delete this folder:
echo %LOCALAPPDATA%\GoogleAccessHelper
pause

@echo off
chcp 65001 >nul
setlocal
set "SRC=%~dp0"
set "DST=%LOCALAPPDATA%\GoogleAccessHelper"
set "VER=v1.19.34"
echo Installing Google Access Helper to %DST% ...
if not exist "%DST%\core" mkdir "%DST%\core"
if not exist "%DST%\extension" mkdir "%DST%\extension"
xcopy /e /i /y "%SRC%extension" "%DST%\extension" >nul
if exist "%SRC%core\config.yaml" (
  copy /y "%SRC%core\config.yaml" "%DST%\core\" >nul
) else if not exist "%DST%\core\config.yaml" (
  copy /y "%SRC%core\config.example.yaml" "%DST%\core\config.yaml" >nul
  echo NOTE: no node config found, installed the template.
  echo Edit %DST%\core\config.yaml and fill in your own nodes, then re-run this installer.
)
if exist "%SRC%core\mihomo.exe" (
  copy /y "%SRC%core\mihomo.exe" "%DST%\core\" >nul
) else if not exist "%DST%\core\mihomo.exe" (
  if /i "%PROCESSOR_ARCHITECTURE%"=="ARM64" (
    set "ASSET=mihomo-windows-arm64-%VER%.zip"
  ) else (
    set "ASSET=mihomo-windows-amd64-v1-%VER%.zip"
  )
  echo Downloading core %ASSET% ...
  powershell -NoProfile -Command "Invoke-WebRequest 'https://github.com/MetaCubeX/mihomo/releases/download/%VER%/%ASSET%' -OutFile '%DST%\core\mihomo.zip'; Expand-Archive -Force '%DST%\core\mihomo.zip' '%DST%\core\unzip'; Get-ChildItem '%DST%\core\unzip\*.exe' | Select-Object -First 1 | Copy-Item -Destination '%DST%\core\mihomo.exe'; Remove-Item -Recurse -Force '%DST%\core\unzip','%DST%\core\mihomo.zip'"
)
copy /y "%SRC%run-core-hidden.vbs" "%DST%\" >nul
copy /y "%SRC%uninstall.bat" "%DST%\" >nul
powershell -NoProfile -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Startup')+'\GoogleAccessHelper.lnk'); $s.TargetPath='wscript.exe'; $s.Arguments='\"%DST%\run-core-hidden.vbs\"'; $s.WorkingDirectory='%DST%'; $s.Save()"
echo Auto-start on boot: done
taskkill /im mihomo.exe /f >nul 2>&1
start "" wscript.exe "%DST%\run-core-hidden.vbs"
timeout /t 3 /nobreak >nul
powershell -NoProfile -Command "try { (Invoke-RestMethod http://127.0.0.1:9090/version).version } catch { 'not running yet (check your node config)' }"
echo.
echo Core auto-starts on every boot. One last manual step in Chrome:
echo 1. Turn on Developer mode (top right)
echo 2. Click "Load unpacked" and select: %DST%\extension
echo After that, just open Google.
start "" "chrome://extensions"
explorer "%DST%"
pause

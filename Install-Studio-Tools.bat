@echo off
title ABAI FIOS - Studio Tools Installer
REM ===== Installs the extra studio tools: Node.js, GitHub CLI, Cloudflare, Google Cloud CLI =====
REM Python / Git / ComfyUI are installed by Install-FIOS.bat - run that one FIRST.

net session >nul 2>&1
if %errorlevel% neq 0 (
  echo Requesting administrator rights...
  powershell -NoProfile -Command "Start-Process '%~f0' -Verb RunAs"
  exit /b
)

echo ============================================================
echo    ABAI FIOS - Studio Tools
echo    Installing: Node.js, GitHub CLI, Cloudflare, Google Cloud
echo    Leave this running - each one downloads automatically.
echo ============================================================
echo.

echo [1/4] Node.js (LTS) ...
winget install -e --id OpenJS.NodeJS.LTS --accept-package-agreements --accept-source-agreements

echo.
echo [2/4] GitHub CLI ...
winget install -e --id GitHub.cli --accept-package-agreements --accept-source-agreements

echo.
echo [3/4] Cloudflare Tunnel (cloudflared) ...
winget install -e --id Cloudflare.cloudflared --accept-package-agreements --accept-source-agreements

echo.
echo [4/4] Google Cloud CLI ...
winget install -e --id Google.CloudSDK --accept-package-agreements --accept-source-agreements

echo.
echo ============================================================
echo    DONE - all studio tools installed.
echo    The account logins for these (GitHub, Cloudflare, Google
echo    Cloud) get set up later by Tommy - nothing more to do here.
echo ============================================================
echo.
pause

@echo off
title ABAI FIOS Installer
REM ===== ABAI FIOS one-click installer (RTX 20/30/40/50-series ready) =====
REM Self-elevates, installs ComfyUI + FIOS (comic model pack), then forces
REM the CUDA 12.8 PyTorch build so it works on Blackwell (RTX 50-series) too.

net session >nul 2>&1
if %errorlevel% neq 0 (
  echo Requesting administrator rights...
  powershell -NoProfile -Command "Start-Process '%~f0' -Verb RunAs"
  exit /b
)

echo ============================================================
echo    ABAI FIOS - Studio Installer
echo    1) ComfyUI + FIOS + comic model pack
echo    2) Blackwell/RTX-50 PyTorch fix (CUDA 12.8)
echo    Takes ~30-40 min (mostly downloads). Leave it running.
echo ============================================================
echo.
pause

echo.
echo [1/3] Installing ComfyUI + FIOS ...
powershell -NoProfile -ExecutionPolicy Bypass -Command "& ([scriptblock]::Create((irm https://scripts2clips.com/install/win.ps1))) -ModelPack comic -AssumeYes"

echo.
echo [2/3] Applying RTX PyTorch (CUDA 12.8) - works on RTX 2060 through 5090 ...
"C:\ComfyUI\.venv\Scripts\python.exe" -m pip install --upgrade --force-reinstall torch==2.7.0+cu128 torchvision==0.22.0+cu128 torchaudio==2.7.0+cu128 --index-url https://download.pytorch.org/whl/cu128

echo.
echo [3/3] Verifying GPU (expect: CUDA OK True 12.8) ...
"C:\ComfyUI\.venv\Scripts\python.exe" -c "import torch; print('CUDA OK:', torch.cuda.is_available(), torch.version.cuda)"

echo.
echo ============================================================
echo    DONE.
echo    Next:
echo      1. Double-click "Start ComfyUI" on your desktop.
echo      2. Go to https://scripts2clips.com/login and sign in.
echo      3. Dashboard - ComfyUI running? Yes - http://127.0.0.1:8188
echo         - Check Node - Save.
echo    Problems? Send C:\FIOS\install.log to support@evprod.com
echo ============================================================
echo.
pause

# ABAI FIOS — One-Click Installer

Sets up the **FIOS** AI studio on your Windows PC: installs ComfyUI + all FIOS custom nodes +
the comic model pack, and configures **PyTorch CUDA 12.8** so it runs on any NVIDIA card from
the **RTX 2060 through the RTX 50-series (5060/5070/5080/5090 / Blackwell)**.

This release also includes the librarian helper scripts used by the studio launcher:
`librarian-session.ps1` and `Install-Librarian-Shortcuts.ps1`.

## Install (easiest)
1. **Download** [`Install-FIOS.bat`](../../releases/latest/download/Install-FIOS.bat) (from the latest release).
2. **Double-click it.** Approve the admin prompt. Leave it running (~30–40 min, mostly downloads).
3. When it finishes: double-click **"Start ComfyUI"** on your desktop.
4. Go to **https://scripts2clips.com/login**, sign in, open the **Dashboard**, and when it asks
   *"Do you have ComfyUI running?"* → **Yes, running** → `http://127.0.0.1:8188` → **Check Node** → **Save**.

## Before you start
- **Windows 10/11**, **30 GB+ free** on `C:`.
- **Latest NVIDIA driver** (R570+ for 50-series) from [nvidia.com](https://www.nvidia.com/Download/index.aspx) — reboot after installing.
- A **scripts2clips.com account** (your studio login).

## What it does
1. Runs the official installer `scripts2clips.com/install/win.ps1` with the `comic` model pack.
2. Force-installs `torch 2.7.0+cu128 / torchvision 0.22.0+cu128 / torchaudio 2.7.0+cu128`
   (CUDA 12.8) — the build that supports Blackwell GPUs.
3. Verifies the GPU is visible to PyTorch.

## Trouble?
Send `C:\FIOS\install.log` to **support@evprod.com**.
Re-run cleanly: `& ([scriptblock]::Create((irm https://scripts2clips.com/install/win.ps1))) -Reinstall`

---
*ABAI / EV Productions · scripts2clips.com*

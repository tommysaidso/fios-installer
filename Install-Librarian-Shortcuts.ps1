# Creates Desktop shortcuts that launch FL Studio / Ableton / Unreal Editor
# through the librarian-session wrapper, so the librarian knows when you're
# in a live session and gates fan-noise / GPU-heavy renders accordingly.
#
# Run once per workstation. Re-run safely to refresh.

$ErrorActionPreference = "Stop"
$wrapper = Join-Path $PSScriptRoot "librarian-session.ps1"
if (-not (Test-Path $wrapper)) { Write-Host "wrapper missing: $wrapper" -ForegroundColor Red; exit 1 }

# Candidate apps — edit paths to match this PC.
$apps = @(
  @{ Name="FL Studio (librarian)";   Kind="daw";    Label="FL Studio";          Exe="C:\Program Files\Image-Line\FL Studio 21\FL64.exe"; Icon="" },
  @{ Name="Ableton (librarian)";     Kind="daw";    Label="Ableton Live 11";    Exe="C:\ProgramData\Ableton\.Live 11 Suite_updated\Program\Ableton Live 11 Suite.exe"; Icon="" },
  @{ Name="Studio One (librarian)";  Kind="daw";    Label="Studio One";         Exe="C:\Program Files\PreSonus\Studio One 6\Studio One.exe"; Icon="" },
  @{ Name="Unreal 5.8 (librarian)";  Kind="unreal"; Label="UE 5.8";             Exe="C:\Program Files\Epic Games\UE_5.8\Engine\Binaries\Win64\UnrealEditor.exe"; Icon="" }
)

$desktop = [Environment]::GetFolderPath("Desktop")
$sh = New-Object -ComObject WScript.Shell

foreach ($a in $apps) {
  if (-not (Test-Path $a.Exe)) {
    Write-Host "skip $($a.Name) — exe not present: $($a.Exe)" -ForegroundColor DarkYellow
    continue
  }
  $linkPath = Join-Path $desktop ($a.Name + ".lnk")
  $lnk = $sh.CreateShortcut($linkPath)
  $lnk.TargetPath = "powershell.exe"
  $args = "-NoProfile -ExecutionPolicy Bypass -File `"$wrapper`" " +
          "-Kind $($a.Kind) -Label `"$($a.Label)`" -Exe `"$($a.Exe)`""
  $lnk.Arguments = $args
  $lnk.WorkingDirectory = $PSScriptRoot
  $lnk.WindowStyle = 7   # minimized
  $lnk.IconLocation = "$($a.Exe), 0"
  $lnk.Description = "$($a.Label) (librarian-aware launch)"
  $lnk.Save()
  Write-Host "✓ $linkPath" -ForegroundColor Green
}

Write-Host ""
Write-Host "Tip: set env LIBRARIAN_HOST=http://192.168.1.129:8188 (or whatever the"
Write-Host "     ComfyUI/librarian host is) so the wrapper reaches the right box."

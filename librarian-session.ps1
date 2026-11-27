# Wrap a Windows process launch with a librarian presence session.
# - Tells the librarian "I'm in a studio session" before the .exe starts
# - Waits for the .exe to exit (process tree)
# - Ends the session on the way out — even if the .exe crashes
#
# Example shortcuts (drop on Desktop, see installer/Install-FIOS.bat):
#   powershell -ExecutionPolicy Bypass -File librarian-session.ps1 ^
#     -Kind daw -Label "FL Studio" -Exe "C:\Program Files\Image-Line\FL Studio 21\FL64.exe"
#
#   powershell -ExecutionPolicy Bypass -File librarian-session.ps1 ^
#     -Kind unreal -Label "UE 5.8 — Main project" ^
#     -Exe "C:\Program Files\Epic Games\UE_5.8\Engine\Binaries\Win64\UnrealEditor.exe" ^
#     -ExeArgs "L:\Unreal\MyProject\MyProject.uproject"

param(
  [Parameter(Mandatory)] [ValidateSet("daw","unreal","other")] [string]$Kind,
  [Parameter(Mandatory)] [string]$Label,
  [Parameter(Mandatory)] [string]$Exe,
  [string]$ExeArgs = "",
  [string]$Librarian = $env:LIBRARIAN_HOST,
  [string]$Caller = $env:COMPUTERNAME
)

if (-not $Librarian) { $Librarian = "http://192.168.1.129:8188" }

function L-Post($path, $body) {
  try {
    return Invoke-RestMethod -Method Post -Uri "$Librarian$path" -TimeoutSec 5 `
           -Body ($body | ConvertTo-Json -Compress) -ContentType "application/json"
  } catch {
    Write-Host "librarian unreachable ($Librarian) — proceeding without session: $_" -ForegroundColor Yellow
    return $null
  }
}

if (-not (Test-Path $Exe)) {
  Write-Host "exe not found: $Exe" -ForegroundColor Red; exit 2
}

Write-Host "→ librarian: begin session [$Kind] '$Label'"
$begin = L-Post "/librarian/session/begin" @{ kind=$Kind; label=$Label; caller=$Caller }
$sid = $null
if ($begin -and $begin.session_id) {
  $sid = $begin.session_id
  Write-Host "  session_id = $sid (studio_kinds: $($begin.studio_kinds -join ','))" -ForegroundColor Cyan
}

# Launch the app
$proc = if ($ExeArgs) {
  Start-Process -FilePath $Exe -ArgumentList $ExeArgs -PassThru
} else {
  Start-Process -FilePath $Exe -PassThru
}

try {
  $proc.WaitForExit()
} finally {
  if ($sid) {
    Write-Host "→ librarian: end session $sid"
    L-Post "/librarian/session/end" @{ session_id=$sid } | Out-Null
  }
}

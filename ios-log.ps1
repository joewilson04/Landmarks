# Streams live logs from the connected iPhone for the Landmarks app.
# Usage:
#   .\ios-log.ps1              # only the Landmarks process
#   .\ios-log.ps1 -All         # everything on the device
#   .\ios-log.ps1 -Save        # also write to ios-log.txt
# Stop with Ctrl+C. The phone must be plugged in, unlocked and trusted.
param(
    [string]$Process = "Landmarks",
    [switch]$All,
    [switch]$Save
)

$tool = Join-Path $env:USERPROFILE ".ios-tools\venv\Scripts\pymobiledevice3.exe"
if (-not (Test-Path $tool)) {
    Write-Error "pymobiledevice3 not found at $tool"
    exit 1
}

$toolArgs = @("syslog", "live")
if (-not $All) { $toolArgs += @("--process-name", $Process) }
if ($Save) { $toolArgs += @("--out", (Join-Path $PSScriptRoot "ios-log.txt")) }

& $tool @toolArgs

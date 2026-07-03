param(
  [string]$TaskName = "Launch Calibre when Kobo connected",
  [string]$TargetDir = "C:\Scripts\KoboCalibreAutoLaunch",
  [switch]$Purge
)

$ErrorActionPreference = "Stop"

$task = Get-ScheduledTask -TaskName $TaskName -ErrorAction SilentlyContinue
if ($task) {
  if ($task.State -eq "Running") {
    Stop-ScheduledTask -TaskName $TaskName
  }

  Unregister-ScheduledTask -TaskName $TaskName -Confirm:$false
  Write-Host "Removed task: $TaskName"
}

if ($Purge) {
  Remove-Item -LiteralPath $TargetDir -Recurse -Force -ErrorAction SilentlyContinue
  Remove-Item -LiteralPath "$env:LOCALAPPDATA\KoboCalibreAutoLaunch" -Recurse -Force -ErrorAction SilentlyContinue
  Write-Host "Purged scripts and logs."
}

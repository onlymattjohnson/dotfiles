param(
  [string]$TaskName = "Launch Calibre when Kobo connected",
  [string]$TargetDir = "C:\Scripts\KoboCalibreAutoLaunch",
  [string]$KoboVolumeLabel = "KOBOeReader",
  [string]$CalibrePath = ""
)

$ErrorActionPreference = "Stop"

$repoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$watcherSource = Join-Path $repoDir "Watch-KoboAndLaunchCalibre.ps1"
$watcherTarget = Join-Path $TargetDir "Watch-KoboAndLaunchCalibre.ps1"
$logPath = Join-Path $env:LOCALAPPDATA "KoboCalibreAutoLaunch\watcher.log"

if (-not (Test-Path -LiteralPath $watcherSource)) {
  throw "Missing watcher script: $watcherSource"
}

if (-not $CalibrePath) {
  $calibreCommand = Get-Command "calibre.exe" -ErrorAction SilentlyContinue
  if ($calibreCommand) {
    $CalibrePath = $calibreCommand.Source
  }
  elseif (Test-Path -LiteralPath "C:\Program Files\Calibre2\calibre.exe") {
    $CalibrePath = "C:\Program Files\Calibre2\calibre.exe"
  }
}

if (-not $CalibrePath -or -not (Test-Path -LiteralPath $CalibrePath)) {
  throw "Calibre executable not found. Pass -CalibrePath if it is installed in a custom location."
}

New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
Copy-Item -LiteralPath $watcherSource -Destination $watcherTarget -Force

$powershellPath = Join-Path $env:SystemRoot "System32\WindowsPowerShell\v1.0\powershell.exe"
$actionArgs = @(
  "-NoProfile",
  "-ExecutionPolicy Bypass",
  "-WindowStyle Hidden",
  "-File `"$watcherTarget`"",
  "-CalibrePath `"$CalibrePath`"",
  "-KoboVolumeLabel `"$KoboVolumeLabel`"",
  "-LogPath `"$logPath`""
) -join " "

$action = New-ScheduledTaskAction -Execute $powershellPath -Argument $actionArgs -WorkingDirectory $TargetDir
$trigger = New-ScheduledTaskTrigger -AtLogOn -User "$env:USERDOMAIN\$env:USERNAME"
$settings = New-ScheduledTaskSettingsSet `
  -AllowStartIfOnBatteries `
  -DontStopIfGoingOnBatteries `
  -MultipleInstances IgnoreNew `
  -RestartCount 3 `
  -RestartInterval (New-TimeSpan -Minutes 1) `
  -ExecutionTimeLimit ([TimeSpan]::Zero)
$principal = New-ScheduledTaskPrincipal `
  -UserId "$env:USERDOMAIN\$env:USERNAME" `
  -LogonType Interactive `
  -RunLevel Limited

Register-ScheduledTask `
  -TaskName $TaskName `
  -Description "Launch Calibre when a Kobo e-reader volume is connected and Calibre is not already running." `
  -Action $action `
  -Trigger $trigger `
  -Settings $settings `
  -Principal $principal `
  -Force |
  Out-Null

Start-ScheduledTask -TaskName $TaskName

Write-Host "Installed task: $TaskName"
Write-Host "Watcher     : $watcherTarget"
Write-Host "Calibre     : $CalibrePath"
Write-Host "Kobo label  : $KoboVolumeLabel"
Write-Host "Log         : $logPath"

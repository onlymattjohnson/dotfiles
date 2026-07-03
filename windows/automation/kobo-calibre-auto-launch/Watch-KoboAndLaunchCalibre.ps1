param(
  [string]$CalibrePath = "C:\Program Files\Calibre2\calibre.exe",
  [string]$KoboVolumeLabel = "KOBOeReader",
  [string]$LogPath = "$env:LOCALAPPDATA\KoboCalibreAutoLaunch\watcher.log",
  [int]$LaunchCooldownSeconds = 60
)

$ErrorActionPreference = "Stop"
$script:LastLaunchAttempt = [datetime]::MinValue

function Write-Log {
  param([string]$Message)

  $logDir = Split-Path -Parent $LogPath
  if (-not (Test-Path -LiteralPath $logDir)) {
    New-Item -ItemType Directory -Path $logDir -Force | Out-Null
  }

  $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
  Add-Content -LiteralPath $LogPath -Value "[$timestamp] $Message"
}

function Get-KoboVolume {
  Get-CimInstance Win32_Volume |
    Where-Object {
      $_.Label -eq $KoboVolumeLabel -or
      ($_.DriveLetter -and (Test-Path -LiteralPath (Join-Path $_.DriveLetter ".kobo")))
    }
}

function Test-CalibreRunning {
  [bool](Get-Process -Name "calibre" -ErrorAction SilentlyContinue)
}

function Start-CalibreForKobo {
  param([string]$Reason)

  $kobo = Get-KoboVolume | Select-Object -First 1
  if (-not $kobo) {
    Write-Log "No Kobo volume found after $Reason."
    return
  }

  if (Test-CalibreRunning) {
    Write-Log "Kobo found at $($kobo.DriveLetter) after $Reason; Calibre already running."
    return
  }

  $now = Get-Date
  if (($now - $script:LastLaunchAttempt).TotalSeconds -lt $LaunchCooldownSeconds) {
    Write-Log "Kobo found after $Reason; launch skipped due to cooldown."
    return
  }

  if (-not (Test-Path -LiteralPath $CalibrePath)) {
    Write-Log "Calibre executable not found: $CalibrePath"
    return
  }

  $script:LastLaunchAttempt = $now
  Start-Process -FilePath $CalibrePath
  Write-Log "Launched Calibre for Kobo at $($kobo.DriveLetter) after $Reason."
}

Write-Log "Kobo Calibre watcher starting."
Start-Sleep -Seconds 2
Start-CalibreForKobo -Reason "watcher startup"

$sourceIdentifier = "KoboCalibreAutoLaunch.VolumeArrival"
Get-EventSubscriber -SourceIdentifier $sourceIdentifier -ErrorAction SilentlyContinue |
  Unregister-Event -ErrorAction SilentlyContinue

Register-CimIndicationEvent `
  -Query "SELECT * FROM Win32_VolumeChangeEvent WHERE EventType = 2" `
  -SourceIdentifier $sourceIdentifier |
  Out-Null

try {
  while ($true) {
    $event = Wait-Event -SourceIdentifier $sourceIdentifier
    if ($event) {
      Remove-Event -EventIdentifier $event.EventIdentifier -ErrorAction SilentlyContinue
      Start-Sleep -Seconds 3
      Start-CalibreForKobo -Reason "volume arrival"
    }
  }
}
finally {
  Get-EventSubscriber -SourceIdentifier $sourceIdentifier -ErrorAction SilentlyContinue |
    Unregister-Event -ErrorAction SilentlyContinue
  Write-Log "Kobo Calibre watcher stopped."
}

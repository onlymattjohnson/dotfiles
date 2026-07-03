# Kobo Calibre Auto Launch

Registers a per-user scheduled task that keeps a hidden PowerShell watcher running after logon. When Windows reports a new volume and the Kobo volume is present, the watcher starts Calibre if no `calibre` process is already running.

The watcher matches the Kobo by the default volume label `KOBOeReader`. It also treats a mounted drive containing a `.kobo` directory as a Kobo volume.

## Usage

```powershell
cd windows\automation\kobo-calibre-auto-launch
.\install.ps1
```

The installer copies `Watch-KoboAndLaunchCalibre.ps1` to `C:\Scripts\KoboCalibreAutoLaunch`, registers the scheduled task `Launch Calibre when Kobo connected`, and starts it for the current session.

The default Calibre path is discovered from `calibre.exe` on `PATH`, then from `C:\Program Files\Calibre2\calibre.exe`. Pass `-CalibrePath` if Calibre is installed elsewhere.

```powershell
.\install.ps1 -CalibrePath "D:\Apps\Calibre2\calibre.exe"
```

Logs are written to `%LOCALAPPDATA%\KoboCalibreAutoLaunch\watcher.log`.

## Uninstall

```powershell
cd windows\automation\kobo-calibre-auto-launch
.\uninstall.ps1 -Purge
```

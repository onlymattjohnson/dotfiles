# Install Kobo Calibre Auto-Launch

This guide installs or updates the Windows scheduled task that launches Calibre when a Kobo e-reader is connected and Calibre is not already running.

Prerequisites:

- Calibre is installed. The default path is `C:\Program Files\Calibre2\calibre.exe`.
- The Kobo appears to Windows as a mounted volume with label `KOBOeReader`, or as a mounted drive containing a `.kobo` directory.

Run from the repository root in PowerShell:

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
cd $HOME\Documents\dotfiles
.\windows\automation\kobo-calibre-auto-launch\install.ps1
```

Expected result:

- The watcher script is copied to `C:\Scripts\KoboCalibreAutoLaunch`.
- A scheduled task named `Launch Calibre when Kobo connected` exists.
- The task runs as the current interactive user with limited privileges.
- The watcher starts immediately for the current session.
- Logs are written to `%LOCALAPPDATA%\KoboCalibreAutoLaunch\watcher.log`.

If Calibre is installed somewhere else, pass the executable path:

```powershell
.\windows\automation\kobo-calibre-auto-launch\install.ps1 -CalibrePath "D:\Apps\Calibre2\calibre.exe"
```

Verify:

```powershell
Get-ScheduledTask -TaskName "Launch Calibre when Kobo connected"
Get-ChildItem C:\Scripts\KoboCalibreAutoLaunch
Get-Content "$env:LOCALAPPDATA\KoboCalibreAutoLaunch\watcher.log" -Tail 20
```

Uninstall:

```powershell
.\windows\automation\kobo-calibre-auto-launch\uninstall.ps1 -Purge
```

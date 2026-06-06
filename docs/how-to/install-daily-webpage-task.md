# Install Daily Webpage Task

This guide installs or updates the Windows scheduled task that opens the daily webpage on the first workstation unlock of the day.

Run from the repository root in Administrator PowerShell:

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
cd $HOME\Documents\dotfiles
.\windows\automation\daily-webpage\install.ps1 -TaskName "OpenDailyPageOnUnlock"
```

Expected result:

- The daily webpage scripts are copied to `C:\Scripts`.
- A scheduled task named `OpenDailyPageOnUnlock` exists.
- The task runs as the current interactive user with least privilege.
- After the task runs, logs are written to `%LOCALAPPDATA%\DailyWebpage\run.log`.

Verify:

```powershell
Get-ScheduledTask -TaskName "OpenDailyPageOnUnlock"
Get-ChildItem C:\Scripts\open_daily_page.*
```

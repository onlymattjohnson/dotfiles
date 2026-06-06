# Uninstall Daily Webpage Task

This guide removes the Windows scheduled task that opens the daily webpage on workstation unlock.

To remove only the scheduled task, run from the repository root in Administrator PowerShell:

```powershell
cd $HOME\Documents\dotfiles
.\windows\automation\daily-webpage\uninstall.ps1 -TaskName "OpenDailyPageOnUnlock"
```

To remove the scheduled task, copied scripts, and logs:

```powershell
cd $HOME\Documents\dotfiles
.\windows\automation\daily-webpage\uninstall.ps1 -TaskName "OpenDailyPageOnUnlock" -Purge
```

Verify:

```powershell
Get-ScheduledTask -TaskName "OpenDailyPageOnUnlock" -ErrorAction SilentlyContinue
```

Expected result: no task is returned.

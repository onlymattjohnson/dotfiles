# New Windows Machine

Use this walkthrough to bootstrap a fresh Windows 10 or Windows 11 machine.

## Prerequisites

- Administrator access.
- Internet access.
- Git for Windows installed.
- Windows Developer Mode enabled if symlinks are needed later.

## 1. Clone the repository

Open PowerShell and run:

```powershell
cd $HOME\Documents
git clone git@github.com:onlymattjohnson/dotfiles.git
cd dotfiles
```

Expected result: the repository exists at `$HOME\Documents\dotfiles`.

## 2. Run the Windows installer

Open PowerShell as Administrator and run:

```powershell
cd $HOME\Documents\dotfiles
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
.\windows\install.ps1
```

Expected result:

- Chocolatey is installed or detected.
- Packages from `windows/applications/chocolatey/packages.config` are installed or upgraded.
- Windows Terminal is installed when `winget` is available.
- The PowerShell profile from `windows/user-profile/Microsoft.PowerShell_profile.ps1` is copied into the active profile path if that source file exists.
- Git global `user.name` and `user.email` are configured if missing.
- The Chocolatey auto-upgrade scheduled task is created.
- The daily webpage scheduled task is installed or updated.

## 3. Restart PowerShell

Close all PowerShell and Windows Terminal windows, then reopen PowerShell 7.

Expected result: if profile setup found and copied
`windows/user-profile/Microsoft.PowerShell_profile.ps1`, the copied profile
loads in the new session. Otherwise, the installer logs that profile setup was
skipped and PowerShell restarts without repo profile changes.

## 4. Validate scheduled automation

The dedicated Chocolatey auto-upgrade validation guide will live at
`docs/how-to/validate-chocolatey-auto-upgrade.md` once the how-to docs are added.

To immediately inspect the daily webpage task, check:

```powershell
Get-ScheduledTask -TaskName "OpenDailyPageOnUnlock"
```

The daily webpage log appears at `$env:LOCALAPPDATA\DailyWebpage\run.log` after
the task runs on unlock. After that happens, inspect it with:

```powershell
Get-Content "$env:LOCALAPPDATA\DailyWebpage\run.log" -Tail 20
```

## Recovery notes

- If `choco.exe` is not found after installation, close and reopen an Administrator PowerShell session, then rerun `.\windows\install.ps1`.
- If Windows Terminal does not install automatically, install it manually from the Microsoft Store.
- The installer currently looks for the PowerShell profile at `windows/user-profile/Microsoft.PowerShell_profile.ps1` and skips profile setup when that source file is missing. Future implementation can decide whether to move the profile there or update the script.
- If scheduled tasks are missing, rerun `.\windows\install.ps1` from an Administrator PowerShell session.

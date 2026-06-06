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
- The PowerShell profile from `windows/Microsoft.PowerShell_profile.ps1` is copied into the active profile path.
- Git global `user.name` and `user.email` are configured if missing.
- The Chocolatey auto-upgrade scheduled task is created.
- The daily webpage scheduled task is installed or updated.

## 3. Restart PowerShell

Close all PowerShell and Windows Terminal windows, then reopen PowerShell 7.

Expected result: the copied profile loads in the new session.

## 4. Validate scheduled automation

To validate Chocolatey auto-upgrade, follow
[Validate Chocolatey auto-upgrade](../how-to/validate-chocolatey-auto-upgrade.md).

To inspect the daily webpage task, check:

```powershell
Get-ScheduledTask -TaskName "OpenDailyPageOnUnlock"
Get-Content "$env:LOCALAPPDATA\DailyWebpage\run.log" -Tail 20
```

## Recovery notes

- If `choco.exe` is not found after installation, close and reopen an Administrator PowerShell session, then rerun `.\windows\install.ps1`.
- If Windows Terminal does not install automatically, install it manually from the Microsoft Store.
- If scheduled tasks are missing, rerun `.\windows\install.ps1` from an Administrator PowerShell session.

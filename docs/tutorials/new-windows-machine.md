# New Windows Machine

Use this walkthrough to bootstrap a fresh Windows 10 or Windows 11 machine.

## Prerequisites

- Administrator access.
- Internet access.
- Git for Windows installed.

## 1. Clone the repository

Open PowerShell and run:

```powershell
cd $HOME\Documents
git clone https://github.com/onlymattjohnson/dotfiles.git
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
- Missing packages from `windows/applications/chocolatey/packages.config` are installed; packages already present may be skipped.
- Windows Terminal is installed when `winget` is available.
- The PowerShell profile from `windows/user-profile/Microsoft.PowerShell_profile.ps1` is copied into the active profile path if that source file exists.
- If Git global `user.name` or `user.email` is missing, the installer prompts for it and sets it when provided; blank responses are skipped.
- The Chocolatey auto-upgrade scheduled task is created.
- The daily webpage scheduled task is installed or updated.
- Any outdated Chocolatey packages are reported with a manual `choco upgrade all` suggestion.

## 3. Restart PowerShell

Close all PowerShell and Windows Terminal windows, then reopen PowerShell 7. If
PowerShell 7 did not install successfully, reopen the available PowerShell
session and inspect the package installation output.

Expected result: if profile setup found and copied
`windows/user-profile/Microsoft.PowerShell_profile.ps1`, the copied profile
loads in the new session. Otherwise, the installer logs that profile setup was
skipped and PowerShell restarts without repo profile changes.

## 4. Validate scheduled automation

To validate Chocolatey auto-upgrade from the repository root, run:

```powershell
.\windows\validation\Validate-ChocoTask.ps1
```

The validation script is interactive. It asks follow-up questions before
starting the scheduled task or running a Chocolatey dry run.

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
- Windows Developer Mode is only needed for future symlink-based workflows, not this installer path.
- If scheduled tasks are missing, rerun `.\windows\install.ps1` from an Administrator PowerShell session.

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
- The installer runs the Chocolatey package-config command for
  `windows/applications/chocolatey/packages.config`; verify actual package
  install/skip results in the Chocolatey output.
- Windows Terminal is installed when `winget` is available.
- If Git global `user.name` or `user.email` is missing, the installer prompts for it and sets it when provided; blank responses are skipped.
- Git global `pull.ff=only` is configured to prevent accidental pull merge commits.
- The Chocolatey auto-upgrade scheduled task is created.
- The daily webpage scheduled task is installed or updated.
- Any outdated Chocolatey packages are reported with a manual `choco upgrade all` suggestion.

Known limitation: the installer currently does not apply the tracked
`windows/Microsoft.PowerShell_profile.ps1` profile because its source lookup
does not match the tracked file layout.

## 3. Restart PowerShell

Close all PowerShell and Windows Terminal windows, then reopen PowerShell 7 if
it installed successfully. Otherwise, reopen the available PowerShell session
and inspect the package installation output.

Expected result: PowerShell starts normally. Because profile setup is a known
limitation in this installer path, do not expect repo profile changes in the new
session.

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
- The tracked PowerShell profile is not applied by the current installer path. Future implementation can decide whether to update the script or move the file layout.
- Windows Developer Mode is only needed for future symlink-based workflows, not this installer path.
- If scheduled tasks are missing, rerun `.\windows\install.ps1` from an Administrator PowerShell session.

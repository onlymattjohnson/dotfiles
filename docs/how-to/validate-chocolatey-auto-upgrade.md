# Validate Chocolatey Auto-Upgrade

This guide inspects the scheduled task that upgrades Chocolatey packages.

Run from Administrator PowerShell:

```powershell
cd $HOME\Documents\dotfiles
.\windows\validation\Validate-ChocoTask.ps1
```

The validation script is interactive. It asks before starting the scheduled task, and it also asks before running `choco upgrade all --dry-run`.

Expected checks:

- Scheduled task name: `Chocolatey Auto Upgrade`.
- Principal and run level.
- Weekly trigger.
- Last run result.
- Chocolatey auto-upgrade log.
- Optional scheduled task execution.
- Optional Chocolatey dry-run.

The default log path is `C:\ProgramData\chocolatey\logs\Chocolatey-AutoUpgrade.log`. If Chocolatey is installed in a custom location, the script derives the log path from `$env:ChocolateyInstall`.

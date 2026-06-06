# Generated Files And Secrets

This reference lists files, settings, installed software, and tasks that scripts can create or change outside the tracked repository, plus files that should stay out of Git.

## Generated Files And Settings

| Generated location | Created or changed by | Notes |
|---|---|---|
| `$HOME/.git_hooks` | `linux/install.sh` | Directory for installed Git hooks. The installer clears existing files in this directory, symlinks hooks from `$HOME/.dotfiles/linux/git-hooks`, and makes the symlinks executable. |
| Git global `core.hooksPath` | `linux/install.sh` | Set to `$HOME/.git_hooks` with `git config --global core.hooksPath "$HOME/.git_hooks"`. |
| Active PowerShell profile path in `$PROFILE` | `windows/install.ps1` | Intended target for the PowerShell profile copy. Current installer looks for `windows/user-profile/Microsoft.PowerShell_profile.ps1`, so it does not copy the tracked `windows/Microsoft.PowerShell_profile.ps1` file unless that source path is changed or created. |
| `C:\Scripts` | `windows/automation/daily-webpage/install.ps1` | Directory created before the daily webpage launcher scripts are copied into place. |
| `C:\Scripts\open_daily_page.ps1` | `windows/automation/daily-webpage/install.ps1` | Copied from `windows/automation/daily-webpage/open_daily_page.ps1` when missing or when the hash differs. |
| `C:\Scripts\open_daily_page.vbs` | `windows/automation/daily-webpage/install.ps1` | Copied from `windows/automation/daily-webpage/open_daily_page.vbs` when missing or when the hash differs. |
| `%LOCALAPPDATA%\DailyWebpage\run.log` | `C:\Scripts\open_daily_page.ps1` | Daily webpage run log. |
| `%LOCALAPPDATA%\DailyWebpage\YYYY-MM-DD.flag` | `C:\Scripts\open_daily_page.ps1` | Per-day marker file used to skip repeat launches on the same local date. |
| `C:\ProgramData\chocolatey\logs\Chocolatey-AutoUpgrade.log` | `windows/automation/Schedule-ChocoUpgrade.ps1` task action | Default Chocolatey auto-upgrade log path when `$env:ChocolateyInstall` is not set. If `$env:ChocolateyInstall` is set, the script writes under that installation's `logs` directory instead. |

## External Settings And Software

| Setting or software | Created or changed by | Notes |
|---|---|---|
| Chocolatey `allowGlobalConfirmation` feature | `windows/install.ps1` | Enabled with `choco feature enable -n allowGlobalConfirmation -y` so later Chocolatey automation can run without confirmation prompts. |
| Git global `user.name` / `user.email` | `windows/install.ps1` | If either value is missing, the installer prompts for it and writes the entered value with `git config --global`. Existing values are left unchanged. |
| Chocolatey packages from `windows/applications/chocolatey/packages.config` | `windows/install.ps1` | Processed with `choco install ... --yes --no-progress --skip-if-not-installed`. Verify actual install/skip results in Chocolatey output; this step does not directly run `choco upgrade all`. |
| Windows Terminal | `windows/install.ps1` | Installed with `winget install --id Microsoft.WindowsTerminal` when `wt` is missing and `winget` exists. |

## Scheduled Tasks

| Task name | Principal | Privilege level | Purpose |
|---|---|---|---|
| `Chocolatey Auto Upgrade` | `SYSTEM` | Highest privileges | Weekly Chocolatey upgrades on Saturday at 3:00 AM through `choco upgrade all`. |
| `OpenDailyPageOnUnlock` | Current interactive user | Least privilege | Opens the configured webpage on session unlock, once per day, through the copied scripts in `C:\Scripts`. |

## Files That Should Not Be Committed

| File or pattern | Why it should stay out of Git |
|---|---|
| Root-level `client_secret*.json` | OAuth client secret files can grant access to cloud-provider OAuth applications or local authorization flows. |
| OAuth client secrets from cloud providers | These are credentials, even when downloaded for desktop or local development use. |
| `:Zone.Identifier` files | Windows alternate data stream metadata can appear when files are copied from Windows or downloaded from the internet. It is local machine metadata, not repository content. |
| Espanso secret or personal patterns already in `.gitignore` | `.gitignore` excludes Espanso secret, private, sensitive, password, and personal match files under `espanso/match/`. |

Move secret files outside the dotfiles workspace when possible. For local-only ignores that should not be shared, add patterns to `.git/info/exclude`.

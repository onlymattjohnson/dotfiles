# Repository Layout

This reference lists the main files and directories in this dotfiles repository.

| Path | Purpose |
|---|---|
| `README.md` | Front door for the repository, with links into the docs tree for setup, operations, reference, and safety notes. |
| `install.sh` | Top-level OS detector for Unix-like shells. It sources `linux/install.sh` on Linux and macOS, and tells Windows users to run the Windows installer manually. |
| `windows/` | Windows installer, tracked PowerShell profile, Chocolatey package list, scheduled task automation, and validation scripts. |
| `windows/install.ps1` | Main Windows setup script. It installs Chocolatey if needed, configures Chocolatey automation, installs packages, configures some Git settings, and sets up scheduled tasks. |
| `windows/applications/chocolatey/packages.config` | Chocolatey package list consumed by `windows/install.ps1` through `choco install`. |
| `windows/Microsoft.PowerShell_profile.ps1` | Tracked PowerShell profile file. Current `windows/install.ps1` does not copy this file because it looks for `windows/user-profile/Microsoft.PowerShell_profile.ps1` instead. |
| `windows/automation/Schedule-ChocoUpgrade.ps1` | Chocolatey auto-upgrade task scheduler. It creates or updates the `Chocolatey Auto Upgrade` scheduled task. |
| `windows/automation/daily-webpage/` | Daily webpage scheduled task scripts and XML. The installer copies the launcher scripts to `C:\Scripts` and registers `OpenDailyPageOnUnlock`. |
| `windows/automation/kobo-calibre-auto-launch/` | Kobo e-reader scheduled task scripts. The installer copies the watcher to `C:\Scripts\KoboCalibreAutoLaunch` and registers `Launch Calibre when Kobo connected`. |
| `windows/validation/Validate-ChocoTask.ps1` | Interactive validator for the Chocolatey auto-upgrade scheduled task. It can optionally start the task and run a Chocolatey dry run. |
| `linux/` | Linux Git hook installer and hook scripts. |
| `linux/install.sh` | Installs Linux Git hooks into `$HOME/.git_hooks`; the source path assumes this repository is checked out at `$HOME/.dotfiles`. |
| `linux/git-hooks/prepare-commit-msg` | Git hook that uses the `gemini` CLI to generate commit message assistance from the staged diff. |
| `common/` | Shared assets used by platform-specific scripts. |
| `common/git-prompts/commit-prompt.txt` | Prompt used by the Git commit hook. |
| `docs/` | Documentation tree. Current user-facing Diataxis docs live under `docs/tutorials/`, `docs/how-to/`, `docs/reference/`, and `docs/explanation/`. Planning and design artifacts live under `docs/superpowers/`. |

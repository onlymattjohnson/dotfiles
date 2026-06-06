# Lean Diataxis Dotfiles Docs Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Replace stale mixed README documentation with a lean Diataxis documentation tree for Windows and Linux dotfiles setup.

**Architecture:** Keep `README.md` as the short front door and move durable operational content into `docs/tutorials/`, `docs/how-to/`, `docs/reference/`, and `docs/explanation/`. Each page has one Diataxis role: tutorials walk through first setup, how-to guides solve repeat tasks, reference pages provide lookup tables, and explanation pages capture rationale.

**Tech Stack:** Markdown, PowerShell scripts, Bash scripts, Windows Task Scheduler, Chocolatey, Git hooks.

---

## File Structure

- Modify `README.md`: concise orientation, supported OSes, quick-start links, safety note about secrets.
- Create `docs/tutorials/new-windows-machine.md`: fresh Windows machine walkthrough using `windows/install.ps1`.
- Create `docs/tutorials/new-linux-machine.md`: fresh Linux machine walkthrough using `install.sh` and `linux/install.sh`.
- Create `docs/how-to/install-daily-webpage-task.md`: install/update the daily webpage scheduled task.
- Create `docs/how-to/uninstall-daily-webpage-task.md`: remove the daily webpage scheduled task and optional generated files.
- Create `docs/how-to/validate-chocolatey-auto-upgrade.md`: validate the Chocolatey auto-upgrade scheduled task.
- Create `docs/how-to/install-git-hooks.md`: install and verify global Git hooks on Linux.
- Create `docs/reference/repository-layout.md`: table of top-level directories and important files.
- Create `docs/reference/scripts.md`: script inventory with purpose, platform, command, and side effects.
- Create `docs/reference/generated-files-and-secrets.md`: generated paths, logs, scheduled task names, and sensitive-file guidance.
- Create `docs/explanation/cross-platform-organization.md`: rationale for `windows/`, `linux/`, and `common/`.
- Create `docs/explanation/automation-and-privilege-model.md`: rationale for admin, SYSTEM, scheduled tasks, copied scripts, and secret hygiene.

## Task 1: README Front Door

**Files:**
- Modify: `README.md`

- [ ] **Step 1: Replace stale README content**

Replace the root README with this structure:

````markdown
# Dotfiles

Personal dotfiles and setup automation for Windows and Linux machines.

This repository is optimized for future-me setup and recovery: exact commands,
known generated files, and enough rationale to avoid rereading scripts before
using them.

## Start Here

| Task | Documentation |
|---|---|
| Set up a new Windows machine | [New Windows machine](docs/tutorials/new-windows-machine.md) |
| Set up a new Linux machine | [New Linux machine](docs/tutorials/new-linux-machine.md) |
| Install or update the daily webpage task | [Install daily webpage task](docs/how-to/install-daily-webpage-task.md) |
| Install Linux Git hooks | [Install Git hooks](docs/how-to/install-git-hooks.md) |
| Look up scripts and generated files | [Scripts reference](docs/reference/scripts.md) |

## Supported Platforms

- Windows 10/11: first-class setup through `windows/install.ps1`.
- Linux: first-class Git hook setup through `install.sh` and `linux/install.sh`.
- macOS: detected by `install.sh`, but no macOS-specific setup exists yet.

## Repository Map

- `windows/`: Windows setup, Chocolatey packages, scheduled tasks, PowerShell profile.
- `linux/`: Linux Git hook installer and hook scripts.
- `common/`: shared prompt/config assets used by platform-specific scripts.
- `docs/`: Diataxis documentation for setup, operations, reference, and rationale.

See [Repository layout](docs/reference/repository-layout.md) for the complete map.

## Safety

Do not commit local secrets or OAuth client files. In particular, root-level
`client_secret*.json` files should stay out of Git and should be moved outside
the dotfiles workspace or ignored locally.

See [Generated files and secrets](docs/reference/generated-files-and-secrets.md).

## License

MIT. See [LICENSE](LICENSE).
````

- [ ] **Step 2: Check README links are intentionally relative**

Run:

```bash
rg -n "docs/|LICENSE|setup\\.ps1|applications/chocolatey|user-profile" README.md
```

Expected:

- `docs/` links are present.
- `LICENSE` is present.
- No `setup.ps1`, root-level `applications/chocolatey`, or `user-profile` matches.

- [ ] **Step 3: Commit README front door**

Run:

```bash
git add README.md
git commit -m "docs: rewrite README as docs front door"
```

Expected: commit succeeds; pre-existing untracked `client_secret*.json` files remain untracked.

## Task 2: Setup Tutorials

**Files:**
- Create: `docs/tutorials/new-windows-machine.md`
- Create: `docs/tutorials/new-linux-machine.md`

- [ ] **Step 1: Create tutorials directory**

Run:

```bash
mkdir -p docs/tutorials
```

Expected: `docs/tutorials/` exists.

- [ ] **Step 2: Write Windows tutorial**

Create `docs/tutorials/new-windows-machine.md` with these sections and content:

````markdown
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
````

- [ ] **Step 3: Write Linux tutorial**

Create `docs/tutorials/new-linux-machine.md` with these sections and content:

````markdown
# New Linux Machine

Use this walkthrough to install the Linux Git hook setup from this repository.

## Prerequisites

- Git installed.
- Bash available at `/usr/bin/env bash`.
- Repository cloned to `$HOME/.dotfiles`.

## 1. Clone the repository

Run:

```bash
cd "$HOME"
git clone git@github.com:onlymattjohnson/dotfiles.git .dotfiles
cd .dotfiles
```

Expected result: the repository exists at `$HOME/.dotfiles`.

## 2. Run the top-level installer

Run:

```bash
./install.sh
```

Expected result:

- `install.sh` detects Linux.
- `linux/install.sh` runs.
- Git hooks from `linux/git-hooks/` are linked into `$HOME/.git_hooks`.
- Git global `core.hooksPath` is set to `$HOME/.git_hooks`.

## 3. Verify Git hooks

Run:

```bash
git config --global core.hooksPath
ls -la "$HOME/.git_hooks"
```

Expected result:

- `git config --global core.hooksPath` prints `/home/<user>/.git_hooks` or the equivalent home path.
- `prepare-commit-msg` is present and executable.

## Recovery notes

- If the installer cannot find hooks, confirm the repository is cloned at `$HOME/.dotfiles`.
- If hooks do not run, confirm `git config --global core.hooksPath` points to `$HOME/.git_hooks`.
- If commit message generation fails, inspect `linux/git-hooks/prepare-commit-msg`.
````

- [ ] **Step 4: Verify tutorial paths**

Run:

```bash
test -f windows/install.ps1
test -f windows/applications/chocolatey/packages.config
test -f windows/Microsoft.PowerShell_profile.ps1
test -f install.sh
test -f linux/install.sh
test -f linux/git-hooks/prepare-commit-msg
```

Expected: all commands exit successfully.

- [ ] **Step 5: Commit tutorials**

Run:

```bash
git add docs/tutorials/new-windows-machine.md docs/tutorials/new-linux-machine.md
git commit -m "docs: add Windows and Linux setup tutorials"
```

Expected: commit succeeds.

## Task 3: How-To Guides

**Files:**
- Create: `docs/how-to/install-daily-webpage-task.md`
- Create: `docs/how-to/uninstall-daily-webpage-task.md`
- Create: `docs/how-to/validate-chocolatey-auto-upgrade.md`
- Create: `docs/how-to/install-git-hooks.md`

- [ ] **Step 1: Create how-to directory**

Run:

```bash
mkdir -p docs/how-to
```

Expected: `docs/how-to/` exists.

- [ ] **Step 2: Write daily webpage install guide**

Create `docs/how-to/install-daily-webpage-task.md` with this content:

````markdown
# Install Daily Webpage Task

Use this guide to install or update the Windows task that opens the daily
webpage on the first workstation unlock of the day.

## Command

Open PowerShell as Administrator from the repository root:

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
cd $HOME\Documents\dotfiles
.\windows\automation\daily-webpage\install.ps1 -TaskName "OpenDailyPageOnUnlock"
```

## Expected result

- Scripts are copied to `C:\Scripts`.
- Task Scheduler contains `OpenDailyPageOnUnlock`.
- The task runs as the current interactive user with least privilege.
- Logs are written to `%LOCALAPPDATA%\DailyWebpage\run.log`.

## Verify

```powershell
Get-ScheduledTask -TaskName "OpenDailyPageOnUnlock"
Get-ChildItem C:\Scripts\open_daily_page.*
```
````

- [ ] **Step 3: Write daily webpage uninstall guide**

Create `docs/how-to/uninstall-daily-webpage-task.md` with this content:

````markdown
# Uninstall Daily Webpage Task

Use this guide to remove the daily webpage scheduled task.

## Remove the task only

Open PowerShell as Administrator from the repository root:

```powershell
cd $HOME\Documents\dotfiles
.\windows\automation\daily-webpage\uninstall.ps1 -TaskName "OpenDailyPageOnUnlock"
```

## Remove the task, copied scripts, and logs

```powershell
cd $HOME\Documents\dotfiles
.\windows\automation\daily-webpage\uninstall.ps1 -TaskName "OpenDailyPageOnUnlock" -Purge
```

## Verify

```powershell
Get-ScheduledTask -TaskName "OpenDailyPageOnUnlock" -ErrorAction SilentlyContinue
```

Expected result: no task is returned.
````

- [ ] **Step 4: Write Chocolatey validation guide**

Create `docs/how-to/validate-chocolatey-auto-upgrade.md` with this content:

````markdown
# Validate Chocolatey Auto-Upgrade

Use this guide to inspect the scheduled task that upgrades Chocolatey packages.

## Command

Open PowerShell as Administrator from the repository root:

```powershell
cd $HOME\Documents\dotfiles
.\windows\validation\Validate-ChocoTask.ps1
```

## Expected checks

The validator checks:

- Task name: `Chocolatey Auto Upgrade`.
- Principal and run level.
- Weekly trigger.
- Last run result.
- Chocolatey auto-upgrade log.
- Optional task execution.
- Optional `choco upgrade all --dry-run`.

## Log path

The log is written to:

```text
C:\ProgramData\chocolatey\logs\Chocolatey-AutoUpgrade.log
```

When Chocolatey uses a custom install location, the script derives the log path
from `$env:ChocolateyInstall`.
````

- [ ] **Step 5: Write Git hooks guide**

Create `docs/how-to/install-git-hooks.md` with this content:

````markdown
# Install Git Hooks

Use this guide to install the Linux Git hooks managed by this repository.

## Command

Run from the repository root on Linux:

```bash
./install.sh
```

The top-level installer detects Linux and sources `linux/install.sh`.

## Expected result

- Hooks from `linux/git-hooks/` are linked into `$HOME/.git_hooks`.
- Linked hooks are executable.
- Git global `core.hooksPath` is set to `$HOME/.git_hooks`.

## Verify

```bash
git config --global core.hooksPath
ls -la "$HOME/.git_hooks"
```

Expected result: `prepare-commit-msg` exists in `$HOME/.git_hooks`.
````

- [ ] **Step 6: Verify how-to paths**

Run:

```bash
test -f windows/automation/daily-webpage/install.ps1
test -f windows/automation/daily-webpage/uninstall.ps1
test -f windows/validation/Validate-ChocoTask.ps1
test -f install.sh
test -f linux/install.sh
```

Expected: all commands exit successfully.

- [ ] **Step 7: Commit how-to guides**

Run:

```bash
git add docs/how-to
git commit -m "docs: add operational how-to guides"
```

Expected: commit succeeds.

## Task 4: Reference Docs

**Files:**
- Create: `docs/reference/repository-layout.md`
- Create: `docs/reference/scripts.md`
- Create: `docs/reference/generated-files-and-secrets.md`

- [ ] **Step 1: Create reference directory**

Run:

```bash
mkdir -p docs/reference
```

Expected: `docs/reference/` exists.

- [ ] **Step 2: Write repository layout reference**

Create `docs/reference/repository-layout.md` with this content:

````markdown
# Repository Layout

| Path | Purpose |
|---|---|
| `README.md` | Front door and links into the documentation tree. |
| `install.sh` | Top-level OS detector for Unix-like shells. |
| `windows/` | Windows installer, profile, package list, automation, and validation scripts. |
| `windows/install.ps1` | Main Windows setup script. |
| `windows/applications/chocolatey/packages.config` | Chocolatey package list used by `windows/install.ps1`. |
| `windows/Microsoft.PowerShell_profile.ps1` | PowerShell profile copied by the Windows installer. |
| `windows/automation/Schedule-ChocoUpgrade.ps1` | Creates or updates the Chocolatey auto-upgrade task. |
| `windows/automation/daily-webpage/` | Daily webpage scheduled task scripts and task XML. |
| `windows/validation/Validate-ChocoTask.ps1` | Interactive validator for the Chocolatey auto-upgrade task. |
| `linux/` | Linux Git hook installer and hook scripts. |
| `linux/install.sh` | Installs Linux Git hooks into `$HOME/.git_hooks`. |
| `linux/git-hooks/prepare-commit-msg` | Git hook for commit message assistance. |
| `common/` | Shared assets used by platform-specific scripts. |
| `common/git-prompts/commit-prompt.txt` | Prompt used by the commit message hook. |
| `docs/` | Diataxis documentation. |
````

- [ ] **Step 3: Write scripts reference**

Create `docs/reference/scripts.md` with this content:

````markdown
# Scripts Reference

| Script | Platform | Purpose | Run command | Main side effects |
|---|---|---|---|---|
| `install.sh` | Linux/macOS shell | Detect OS and delegate setup. | `./install.sh` | On Linux, sources `linux/install.sh`; on Windows-like shells, tells user to run PowerShell installer. |
| `linux/install.sh` | Linux | Install global Git hooks. | `./install.sh` or `source linux/install.sh` | Recreates `$HOME/.git_hooks`, symlinks hooks, sets global `core.hooksPath`. |
| `linux/git-hooks/prepare-commit-msg` | Linux Git | Generate commit messages during Git commit flow. | Runs through Git hook. | Uses `common/git-prompts/commit-prompt.txt`. |
| `windows/install.ps1` | Windows | Main Windows machine setup. | `.\windows\install.ps1` | Installs Chocolatey, packages, Windows Terminal, PowerShell profile, Git config, scheduled tasks. |
| `windows/automation/Schedule-ChocoUpgrade.ps1` | Windows | Create or update Chocolatey auto-upgrade task. | `.\windows\automation\Schedule-ChocoUpgrade.ps1` | Creates `Chocolatey Auto Upgrade` scheduled task running as SYSTEM. |
| `windows/automation/daily-webpage/install.ps1` | Windows | Install or update daily webpage unlock task. | `.\windows\automation\daily-webpage\install.ps1 -TaskName "OpenDailyPageOnUnlock"` | Copies scripts to `C:\Scripts`; registers scheduled task. |
| `windows/automation/daily-webpage/uninstall.ps1` | Windows | Remove daily webpage unlock task. | `.\windows\automation\daily-webpage\uninstall.ps1 -TaskName "OpenDailyPageOnUnlock" -Purge` | Removes scheduled task and optionally copied scripts/logs. |
| `windows/automation/daily-webpage/open_daily_page.ps1` | Windows | Open configured URL once per day. | Called by scheduled task. | Writes daily flag and log under `%LOCALAPPDATA%\DailyWebpage`. |
| `windows/automation/daily-webpage/open_daily_page.vbs` | Windows | Hidden launcher for PowerShell script. | Called by scheduled task. | Starts `open_daily_page.ps1` without a visible console window. |
| `windows/validation/Validate-ChocoTask.ps1` | Windows | Inspect and optionally test Chocolatey auto-upgrade. | `.\windows\validation\Validate-ChocoTask.ps1` | Reads scheduled task state and Chocolatey logs; optionally starts task and dry-run. |
````

- [ ] **Step 4: Write generated files and secrets reference**

Create `docs/reference/generated-files-and-secrets.md` with this content:

````markdown
# Generated Files and Secrets

## Generated files and locations

| Location | Created by | Purpose |
|---|---|---|
| `$HOME/.git_hooks` | `linux/install.sh` | Global Git hooks target directory. |
| Git global `core.hooksPath` | `linux/install.sh` | Points Git at `$HOME/.git_hooks`. |
| Active PowerShell profile path in `$PROFILE` | `windows/install.ps1` | Receives a copy of `windows/Microsoft.PowerShell_profile.ps1`. |
| `C:\Scripts\open_daily_page.ps1` | `windows/automation/daily-webpage/install.ps1` | Daily webpage task script copy. |
| `C:\Scripts\open_daily_page.vbs` | `windows/automation/daily-webpage/install.ps1` | Hidden launcher for daily webpage task. |
| `%LOCALAPPDATA%\DailyWebpage\run.log` | `open_daily_page.ps1` | Daily webpage task log. |
| `%LOCALAPPDATA%\DailyWebpage\YYYY-MM-DD.flag` | `open_daily_page.ps1` | Per-day run guard. |
| `C:\ProgramData\chocolatey\logs\Chocolatey-AutoUpgrade.log` | Chocolatey auto-upgrade task | Package upgrade log when Chocolatey uses the default install path. |

## Scheduled tasks

| Task name | Created by | Run identity | Purpose |
|---|---|---|---|
| `Chocolatey Auto Upgrade` | `windows/automation/Schedule-ChocoUpgrade.ps1` | `SYSTEM`, highest privileges | Weekly Chocolatey package upgrades. |
| `OpenDailyPageOnUnlock` | `windows/automation/daily-webpage/install.ps1` | Current interactive user, least privilege | Opens the configured webpage once per day on workstation unlock. |

## Files that should not be committed

Do not commit:

- Root-level `client_secret*.json` files.
- OAuth client secrets downloaded from cloud providers.
- Files ending in `:Zone.Identifier`.
- Personal Espanso files matched by `.gitignore`, including `espanso/match/secrets.yml`, `espanso/match/personal.yml`, `espanso/match/*-private.yml`, and `espanso/match/*-sensitive.yml`.

Move secret files outside the dotfiles workspace or ignore them locally in
`.git/info/exclude`.
````

- [ ] **Step 5: Verify reference paths**

Run:

```bash
for path in README.md install.sh windows windows/install.ps1 windows/applications/chocolatey/packages.config windows/Microsoft.PowerShell_profile.ps1 windows/automation/Schedule-ChocoUpgrade.ps1 windows/automation/daily-webpage windows/validation/Validate-ChocoTask.ps1 linux linux/install.sh linux/git-hooks/prepare-commit-msg common common/git-prompts/commit-prompt.txt docs; do test -e "$path" || { echo "missing $path"; exit 1; }; done
```

Expected: no output and exit code `0`.

- [ ] **Step 6: Commit reference docs**

Run:

```bash
git add docs/reference
git commit -m "docs: add dotfiles reference docs"
```

Expected: commit succeeds.

## Task 5: Explanation Docs

**Files:**
- Create: `docs/explanation/cross-platform-organization.md`
- Create: `docs/explanation/automation-and-privilege-model.md`

- [ ] **Step 1: Create explanation directory**

Run:

```bash
mkdir -p docs/explanation
```

Expected: `docs/explanation/` exists.

- [ ] **Step 2: Write cross-platform organization explanation**

Create `docs/explanation/cross-platform-organization.md` with this content:

````markdown
# Cross-Platform Organization

The repository is organized by platform because machine setup differs sharply
between Windows and Linux.

`windows/` contains PowerShell setup, Chocolatey packages, scheduled tasks,
and the PowerShell profile. These files assume Windows APIs, Windows paths,
Task Scheduler, and Administrator PowerShell.

`linux/` contains the Linux Git hook installer and hook scripts. The current
Linux setup is intentionally narrower than Windows setup: it focuses on
installing global Git hooks from this repository.

`common/` contains shared assets that can be used by platform-specific scripts.
The commit prompt lives there because the hook behavior is Linux-specific but
the prompt text is not inherently tied to Linux.

`install.sh` is the Unix-like entry point. It detects Linux and macOS. Linux is
implemented today; macOS is detected but has no dedicated setup script yet.
Windows setup uses `windows/install.ps1` directly because it needs PowerShell
and Administrator behavior.
````

- [ ] **Step 3: Write automation and privilege explanation**

Create `docs/explanation/automation-and-privilege-model.md` with this content:

````markdown
# Automation and Privilege Model

Windows setup needs elevated privileges because package installation,
Chocolatey configuration, Windows Terminal installation, and scheduled task
registration can touch machine-level state.

`windows/install.ps1` checks for Administrator privileges and relaunches itself
when needed. This keeps the setup path simple on a fresh machine.

The Chocolatey auto-upgrade task runs as `SYSTEM` with highest privileges so it
can upgrade machine-installed packages without requiring an interactive user
session. The tradeoff is that the task should stay narrow: it runs Chocolatey
upgrade commands and writes Chocolatey logs.

The daily webpage task runs as the current interactive user with least
privilege. It is user-facing automation, so it should not run as SYSTEM. The
installer copies `open_daily_page.ps1` and `open_daily_page.vbs` to
`C:\Scripts` because the scheduled task needs a stable path outside the Git
working tree.

Secret-like files do not belong in this repository. OAuth client files such as
`client_secret*.json` should be stored outside the dotfiles workspace or
ignored locally. The repository documents secret patterns so setup remains
repeatable without normalizing accidental secret storage.
````

- [ ] **Step 4: Commit explanation docs**

Run:

```bash
git add docs/explanation
git commit -m "docs: explain dotfiles organization and automation"
```

Expected: commit succeeds.

## Task 6: Existing Feature README Cleanup

**Files:**
- Modify: `windows/automation/daily-webpage/README.md`

- [ ] **Step 1: Replace stale daily webpage README**

Replace `windows/automation/daily-webpage/README.md` with this content:

````markdown
# Daily Webpage Automation

This feature opens the configured webpage once per day on workstation unlock.

For task-focused instructions, use:

- [Install daily webpage task](../../../docs/how-to/install-daily-webpage-task.md)
- [Uninstall daily webpage task](../../../docs/how-to/uninstall-daily-webpage-task.md)

Runtime details:

- Scheduled task: `OpenDailyPageOnUnlock`
- Copied scripts: `C:\Scripts\open_daily_page.ps1`, `C:\Scripts\open_daily_page.vbs`
- Log: `%LOCALAPPDATA%\DailyWebpage\run.log`
- Run guard: `%LOCALAPPDATA%\DailyWebpage\YYYY-MM-DD.flag`
- Trigger: workstation unlock
````

- [ ] **Step 2: Verify relative links**

Run:

```bash
test -f docs/how-to/install-daily-webpage-task.md
test -f docs/how-to/uninstall-daily-webpage-task.md
rg -n "windows/daily-webpage|cd windows/daily-webpage" windows/automation/daily-webpage/README.md
```

Expected:

- Both `test` commands pass.
- `rg` exits with no matches.

- [ ] **Step 3: Commit feature README cleanup**

Run:

```bash
git add windows/automation/daily-webpage/README.md
git commit -m "docs: fix daily webpage README links"
```

Expected: commit succeeds.

## Task 7: Final Documentation Validation

**Files:**
- Inspect: `README.md`
- Inspect: `docs/**/*.md`
- Inspect: `windows/automation/daily-webpage/README.md`

- [ ] **Step 1: Check stale path strings are gone from user docs**

Run:

```bash
rg -n "setup\\.ps1|(^|[^[:alnum:]_/.-])applications/chocolatey/packages\\.config|user-profile|windows/daily-webpage|LICENSE\\.md" README.md docs/tutorials docs/how-to docs/reference docs/explanation windows/automation/daily-webpage/README.md
```

Expected: no matches.

- [ ] **Step 2: Check required docs exist**

Run:

```bash
for path in docs/tutorials/new-windows-machine.md docs/tutorials/new-linux-machine.md docs/how-to/install-daily-webpage-task.md docs/how-to/uninstall-daily-webpage-task.md docs/how-to/validate-chocolatey-auto-upgrade.md docs/how-to/install-git-hooks.md docs/reference/repository-layout.md docs/reference/scripts.md docs/reference/generated-files-and-secrets.md docs/explanation/cross-platform-organization.md docs/explanation/automation-and-privilege-model.md; do test -f "$path" || { echo "missing $path"; exit 1; }; done
```

Expected: no output and exit code `0`.

- [ ] **Step 3: Check README links target existing files**

Run:

```bash
for path in docs/tutorials/new-windows-machine.md docs/tutorials/new-linux-machine.md docs/how-to/install-daily-webpage-task.md docs/how-to/install-git-hooks.md docs/reference/scripts.md docs/reference/repository-layout.md docs/reference/generated-files-and-secrets.md LICENSE; do test -f "$path" || { echo "missing $path"; exit 1; }; done
```

Expected: no output and exit code `0`.

- [ ] **Step 4: Check secret values were not documented**

Run:

```bash
rg -n "client_secret_[[:alnum:]-]+\\.apps\\.googleusercontent\\.com\\.json|private_key|client_id.*\\.apps\\.googleusercontent\\.com" README.md docs/tutorials docs/how-to docs/reference docs/explanation windows/automation/daily-webpage/README.md
```

Expected: no matches. The docs may mention the generic pattern `client_secret*.json`, but not the local filename or embedded identifiers.

- [ ] **Step 5: Review changed files**

Run:

```bash
git status --porcelain=v1
git diff --stat HEAD
```

Expected:

- Only intended documentation files are changed after the last task commit.
- Pre-existing untracked root-level `client_secret*.json` files may still appear.

- [ ] **Step 6: Commit final validation adjustments if needed**

If Step 1 through Step 5 required documentation fixes, run:

```bash
git add README.md docs windows/automation/daily-webpage/README.md
git commit -m "docs: validate Diataxis documentation"
```

Expected: commit succeeds only when there are validation fixes to commit. If there are no changes, skip this commit.

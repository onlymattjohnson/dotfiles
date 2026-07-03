# Git Pull Fast-Forward Only Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Configure fresh Windows and Linux dotfiles installs so global Git pulls are fast-forward only.

**Architecture:** Keep the change inside the existing platform installers instead of introducing a shared abstraction. Windows sets the Git default in `windows/install.ps1` after confirming `git` is available; Linux sets it in `linux/install.sh` alongside the existing global Git hook configuration.

**Tech Stack:** PowerShell, Bash, Git global config, Markdown docs, GitHub issues through `gh`.

## Global Constraints

- Fresh Windows and Linux setup should automatically configure global Git pulls to fast-forward only.
- Rerunning either installer should leave `pull.ff` set to `only`.
- Keep the setting duplicated for now; do not introduce a cross-platform Git defaults abstraction in this implementation.
- Update `docs/tutorials/new-windows-machine.md`, `docs/tutorials/new-linux-machine.md`, and `docs/reference/scripts.md`.
- Document a future issue to consolidate shared Git global defaults across Windows and Linux installers.

---

## File Structure

- Modify `windows/install.ps1`: set global `pull.ff only` inside the existing Git global settings region after Git availability is confirmed.
- Modify `linux/install.sh`: set global `pull.ff only` after `core.hooksPath` is configured.
- Modify `docs/tutorials/new-windows-machine.md`: add `pull.ff=only` to the Windows installer expected results.
- Modify `docs/tutorials/new-linux-machine.md`: add `pull.ff=only` to Linux setup and verification.
- Modify `docs/reference/scripts.md`: add `pull.ff only` to the side effects for both platform installers.
- External follow-up: create a GitHub issue in `onlymattjohnson/dotfiles` for later DRY consolidation of shared Git defaults.

## Task 1: Configure Git Pull Policy In Installers

**Files:**
- Modify: `windows/install.ps1`
- Modify: `linux/install.sh`

**Interfaces:**
- Consumes: Existing installer entry points `windows/install.ps1` and `linux/install.sh`.
- Produces: Global Git config key `pull.ff` with string value `only`.

- [ ] **Step 1: Inspect current Git config blocks**

Run:

```powershell
rg -n "Configure Git Global Settings|core\\.hooksPath|git config --global" windows/install.ps1 linux/install.sh
```

Expected:

- `windows/install.ps1` has a `Configure Git Global Settings` region.
- `linux/install.sh` sets global `core.hooksPath`.

- [ ] **Step 2: Add Windows Git pull policy**

In `windows/install.ps1`, inside the `else` branch that runs when `git` is available, add this block before the existing `user.name` check:

```powershell
        & git config --global pull.ff only
        Write-Host "✅ Git global pull.ff set to 'only'." -ForegroundColor Green
```

The surrounding code should look like this:

```powershell
    } else {
        & git config --global pull.ff only
        Write-Host "✅ Git global pull.ff set to 'only'." -ForegroundColor Green

        # Check if user.name is already set globally
        $currentGitUserName = & git config --global user.name 2>$null
```

- [ ] **Step 3: Add Linux Git pull policy**

In `linux/install.sh`, after the existing `core.hooksPath` success message, add:

```bash
info "Setting Git pull.ff to only..."
git config --global pull.ff only
success "Git pull.ff configured"
```

The surrounding code should look like this:

```bash
info "Setting Git core.hooksPath to $HOOKS_TARGET_DIR..."
git config --global core.hooksPath "$HOOKS_TARGET_DIR"
success "Git hooksPath configured"

info "Setting Git pull.ff to only..."
git config --global pull.ff only
success "Git pull.ff configured"
```

- [ ] **Step 4: Verify script syntax**

Run:

```powershell
$tokens = $null; $parseErrors = $null; $null = [System.Management.Automation.Language.Parser]::ParseFile((Resolve-Path 'windows/install.ps1'), [ref]$tokens, [ref]$parseErrors); if ($parseErrors.Count) { $parseErrors | Format-List; exit 1 }
bash -n linux/install.sh
```

Expected:

- PowerShell parser exits with code `0`.
- `bash -n` exits with code `0`.

- [ ] **Step 5: Commit installer changes**

Run:

```powershell
git add windows/install.ps1 linux/install.sh
git commit -m "feat: configure git pull fast-forward only"
```

Expected: commit succeeds.

## Task 2: Update Setup And Script Documentation

**Files:**
- Modify: `docs/tutorials/new-windows-machine.md`
- Modify: `docs/tutorials/new-linux-machine.md`
- Modify: `docs/reference/scripts.md`

**Interfaces:**
- Consumes: Installer behavior from Task 1.
- Produces: Documentation that tells future setup users that `pull.ff=only` is applied automatically.

- [ ] **Step 1: Update Windows tutorial expected results**

In `docs/tutorials/new-windows-machine.md`, add this bullet to the expected result list for running `windows/install.ps1`:

```markdown
- Git global `pull.ff=only` is configured to prevent accidental pull merge commits.
```

Place it next to the existing Git identity bullet.

- [ ] **Step 2: Update Linux tutorial expected results**

In `docs/tutorials/new-linux-machine.md`, add this bullet to the expected result list for running `./install.sh`:

```markdown
- Git global `pull.ff=only` is configured to prevent accidental pull merge commits.
```

Then update the verification command block from:

```bash
git config --global core.hooksPath
ls -la "$HOME/.git_hooks"
```

to:

```bash
git config --global core.hooksPath
git config --global pull.ff
ls -la "$HOME/.git_hooks"
```

Add this expected-result bullet:

```markdown
- `git config --global pull.ff` prints `only`.
```

- [ ] **Step 3: Update scripts reference**

In `docs/reference/scripts.md`, update the `linux/install.sh` side effects so they mention:

```markdown
sets global `core.hooksPath`, and sets global `pull.ff` to `only`
```

Update the `windows/install.ps1` side effects so they mention:

```markdown
Git identity and `pull.ff=only`
```

- [ ] **Step 4: Verify documentation mentions the setting**

Run:

```powershell
rg -n "pull\\.ff(=|`? to `?)only|pull\\.ff.*only" docs/tutorials/new-windows-machine.md docs/tutorials/new-linux-machine.md docs/reference/scripts.md
```

Expected: matches appear in all three files.

- [ ] **Step 5: Commit documentation changes**

Run:

```powershell
git add docs/tutorials/new-windows-machine.md docs/tutorials/new-linux-machine.md docs/reference/scripts.md
git commit -m "docs: document git pull fast-forward policy"
```

Expected: commit succeeds.

## Task 3: Create DRY Follow-Up Issue

**Files:**
- External: GitHub issue in `onlymattjohnson/dotfiles`

**Interfaces:**
- Consumes: The design decision to duplicate the setting for now.
- Produces: A tracked follow-up issue for consolidating shared Git defaults later.

- [ ] **Step 1: Confirm GitHub CLI access**

Run:

```powershell
gh auth status
```

Expected: exits with code `0` for an authenticated GitHub account that can create issues in `onlymattjohnson/dotfiles`.

- [ ] **Step 2: Create the follow-up issue**

Run:

```powershell
gh issue create --repo onlymattjohnson/dotfiles --title "Consolidate shared Git global defaults across platform installers" --body @'
## Context

The Windows and Linux installers now both configure `git config --global pull.ff only`.

That duplication is intentional for the first implementation because the repository is already split between PowerShell and Bash setup paths, and one shared setting is not enough to justify a cross-platform abstraction.

## Desired outcome

When enough shared Git defaults exist, design a small common mechanism so Windows and Linux setup apply the same Git defaults without copy/pasting every setting.

## Scope notes

- Preserve the existing Windows PowerShell and Linux Bash entry points.
- Avoid making fresh-machine setup harder to understand.
- Include `pull.ff=only` in whatever shared defaults mechanism is chosen.
'@
```

Expected: command prints a new GitHub issue URL.

- [ ] **Step 3: Verify the issue exists**

Run:

```powershell
gh issue list --repo onlymattjohnson/dotfiles --search "Consolidate shared Git global defaults across platform installers" --limit 5
```

Expected: output includes the new issue title.

## Task 4: Final Verification

**Files:**
- Inspect: `windows/install.ps1`
- Inspect: `linux/install.sh`
- Inspect: `docs/tutorials/new-windows-machine.md`
- Inspect: `docs/tutorials/new-linux-machine.md`
- Inspect: `docs/reference/scripts.md`

**Interfaces:**
- Consumes: Tasks 1 through 3.
- Produces: Verified branch ready for review or merge.

- [ ] **Step 1: Confirm installer config commands exist**

Run:

```powershell
rg -n "git config --global pull\\.ff only" windows/install.ps1 linux/install.sh
```

Expected: two matches, one in each installer.

- [ ] **Step 2: Re-run syntax checks**

Run:

```powershell
$tokens = $null; $parseErrors = $null; $null = [System.Management.Automation.Language.Parser]::ParseFile((Resolve-Path 'windows/install.ps1'), [ref]$tokens, [ref]$parseErrors); if ($parseErrors.Count) { $parseErrors | Format-List; exit 1 }
bash -n linux/install.sh
```

Expected: both checks exit with code `0`.

- [ ] **Step 3: Confirm docs mention the policy**

Run:

```powershell
rg -n "pull\\.ff.*only" docs/tutorials/new-windows-machine.md docs/tutorials/new-linux-machine.md docs/reference/scripts.md
```

Expected: matches appear in all three files.

- [ ] **Step 4: Review changed history and working tree**

Run:

```powershell
git log --oneline -4
git status --short
```

Expected:

- Recent commits include the installer change and docs change.
- `git status --short` is clean, unless only unrelated pre-existing local files are present.

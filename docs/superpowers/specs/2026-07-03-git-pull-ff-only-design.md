# Git Pull Fast-Forward Only Design

## Context

The Git branch workflow note in the Obsidian vault recommends setting:

```powershell
git config --global pull.ff only
```

This prevents accidental merge commits from plain `git pull`. When a pull
cannot fast-forward, Git stops and requires an explicit choice: rebase, merge,
or move work to a branch.

The dotfiles repository already configures Git in platform-specific installers.
Windows handles Git identity in `windows/install.ps1`. Linux installs global
hooks and sets `core.hooksPath` in `linux/install.sh`.

## Goal

Fresh Windows and Linux setup should automatically configure global Git pulls
to fast-forward only.

## Design

Add the setting directly to each existing platform installer:

- In `windows/install.ps1`, after confirming `git` is available, run
  `git config --global pull.ff only` near the existing global Git settings.
- In `linux/install.sh`, after setting `core.hooksPath`, run
  `git config --global pull.ff only`.

The commands are idempotent. Rerunning either installer should leave
`pull.ff` set to `only`.

This design intentionally keeps the setting duplicated for now. The
repository is already split between PowerShell and Bash setup paths, and one
shared setting is not enough reason to introduce a cross-platform Git defaults
abstraction.

## Documentation

Update the setup and reference docs where the installer side effects are
described:

- `docs/tutorials/new-windows-machine.md`
- `docs/tutorials/new-linux-machine.md`
- `docs/reference/scripts.md`

Each should mention that setup configures global `pull.ff=only`.

## Follow-Up

Create or document a future issue to consolidate shared Git global defaults
across Windows and Linux installers. That work should wait until there are
enough shared settings to justify designing a common mechanism.

## Validation

Implementation should verify:

- The Windows installer still has valid PowerShell syntax around the Git
  configuration block.
- The Linux installer still has valid Bash syntax.
- The updated docs mention `pull.ff=only` or `pull.ff only` in the relevant
  setup results and script side effects.
- `git status --short` shows only the intended changes.

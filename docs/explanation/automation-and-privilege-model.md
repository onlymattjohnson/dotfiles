# Automation And Privilege Model

This repository automates machine setup and recurring local tasks, so the privilege model is part of the design. Some automation needs elevation because it changes system-level package state or scheduled task registration. Other automation is user-facing and should stay inside the current user's session.

The goal is not to avoid privileges entirely. The goal is to use the least privilege that still matches the job, and to keep elevated automation narrow enough that its behavior is understandable.

## Windows Setup Elevation

Windows setup needs elevation for practical reasons. Package installation, Chocolatey configuration, Windows Terminal installation, and scheduled task registration can all require Administrator rights depending on the machine state and policy. A non-elevated installer would fail partway through common fresh-machine setup paths or require the user to rerun individual steps manually.

`windows/install.ps1` handles this by relaunching itself as Administrator when needed. That favors a simple fresh-machine workflow over a more fragmented setup where the user must know which steps require elevation before starting.

The tradeoff is that the installer has broad setup authority while it runs. That makes it important for the installer to stay focused on machine setup responsibilities that are expected from a dotfiles bootstrap script.

## Chocolatey Auto-Upgrade Task

The Chocolatey auto-upgrade task runs as `SYSTEM` with highest privileges so package upgrades can happen without an interactive user session. This matches the job: `choco upgrade all` may need system-level access, and scheduled maintenance should not depend on a user being signed in at the right time.

That privilege level is intentionally high, so the task should stay narrow. Its action should remain limited to Chocolatey package upgrades and logging rather than becoming a general-purpose automation runner. The risk is not only that the task is elevated; it is that an elevated scheduled task can become a tempting place to add unrelated work. Keeping it narrow preserves the reason it was granted those privileges.

## Daily Webpage Task

The daily webpage task is different. It opens a page for the current interactive user, so it should run as that user with least privilege. Running it as `SYSTEM` would be the wrong boundary: the task is user-facing, depends on an interactive desktop session, and does not need machine-wide authority.

The installer copies the daily webpage scripts to `C:\Scripts` before registering the scheduled task. Task Scheduler needs stable paths that survive normal Git working tree changes, branch switches, or repository moves. Copying the launcher scripts out of the working tree makes the registered task less fragile while keeping the source scripts tracked in the repository.

This does create a small duplication tradeoff. Updating the tracked daily webpage scripts is not enough by itself; the installed copies in `C:\Scripts` must also be refreshed by rerunning the installer or otherwise copying the changed scripts. That tradeoff is preferable to having a scheduled task point directly into a mutable checkout.

## Secrets And Local Excludes

Secret-like files do not belong in this repository. OAuth client files matching patterns such as `client_secret*.json` should live outside the dotfiles workspace or be ignored locally when they are only needed on one machine. The same principle applies to other credentials, private tokens, and machine-local authorization material.

Local excludes are useful for machine-only safety. A developer can add local patterns to `.git/info/exclude` when a file should be ignored on one machine without changing repository policy for everyone else.

Tracked `.gitignore` should carry broadly useful patterns instead: generated files, common local artifacts, and secret-like filename patterns that are likely to matter across machines. That keeps shared ignore rules valuable without encoding one machine's private filenames or identifiers into the repository.

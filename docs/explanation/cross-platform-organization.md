# Cross-Platform Organization

This repository is organized by platform because Windows and Linux setup differ sharply. The split is not only about file paths or shell syntax. The Windows setup depends on Windows APIs, Windows package managers, Task Scheduler, Administrator PowerShell, and PowerShell profile behavior. The Linux setup currently has a narrower job: installing global Git hooks into a user account.

Keeping those concerns in separate directories makes the assumptions visible. A script under `windows/` can reasonably use Windows paths, PowerShell cmdlets, Chocolatey, `winget`, scheduled tasks, and elevation checks. A script under `linux/` can reasonably assume a Unix-like home directory, shell scripts, executable bits, symlinks, and Git configuration. Shared assets live outside both so they do not become accidentally tied to one platform.

## Windows

The `windows/` directory contains the PowerShell setup path for Windows machines. It includes the main installer, Chocolatey package configuration, scheduled task automation, validation scripts, and PowerShell profile assets.

Those files assume a Windows environment. `windows/install.ps1` expects to run in PowerShell, can relaunch itself with Administrator privileges, installs or configures Chocolatey, installs packages, configures Windows Terminal when possible, and registers scheduled automation. Other Windows scripts use Task Scheduler and Windows paths such as `C:\Scripts`.

That makes `windows/` the right place for setup that would be misleading or impossible on Linux. The tradeoff is that Windows setup has more privilege and machine-state behavior than the Linux setup, so its documentation needs to call out what it changes outside the repository.

There is one known layout limitation in the current Windows path: the tracked PowerShell profile file exists at `windows/Microsoft.PowerShell_profile.ps1`, while `windows/install.ps1` currently looks for a different source path. As a result, the tracked profile file is not applied by the installer until the source path or file layout is reconciled.

## Linux

The `linux/` directory contains the Linux setup that exists today: a Git hook installer and the hook scripts it installs. This is intentionally narrower than the Windows setup. It focuses on global Git hooks by installing scripts into a stable hook directory and configuring Git to use that directory through `core.hooksPath`.

That narrower scope matters. A new Linux machine may still need package installation, shell setup, editor setup, or desktop configuration, but those are not currently represented here. The repository should not imply that `linux/` has parity with `windows/` until those responsibilities actually exist.

## Common Assets

The `common/` directory contains shared assets. The commit prompt text used by the Linux Git hook lives there because the text itself is not inherently Linux-specific. Today it is consumed by a hook under `linux/`, but the prompt could also be reused by another platform or tool without changing its meaning.

This keeps platform directories focused on platform behavior, while `common/` holds material that can cross those boundaries.

## Entry Points

`install.sh` is the Unix-like entry point. It detects Linux and macOS, runs the Linux setup where implemented, and recognizes macOS even though there is no dedicated macOS setup script yet. That shape leaves room for a future macOS path without pretending it already exists.

Windows uses `windows/install.ps1` directly instead of going through `install.sh`. That is because the Windows setup needs PowerShell and Administrator behavior from the beginning. Routing Windows through a Unix-like shell entry point would hide the real execution model and make fresh-machine setup less direct.

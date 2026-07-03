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
| Install or update the Kobo Calibre auto-launch task | [Install Kobo Calibre auto-launch](docs/how-to/install-kobo-calibre-auto-launch.md) |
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

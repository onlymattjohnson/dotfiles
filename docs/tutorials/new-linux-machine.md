# New Linux Machine

Use this walkthrough to install the Linux Git hook setup from this repository.

## Prerequisites

- Git installed.
- Bash available at `/bin/bash` and through `/usr/bin/env bash`.
- The `gemini` CLI installed and configured if you want the installed `prepare-commit-msg` hook to generate commit messages. Hook installation succeeds without it.

## 1. Clone the repository

Run:

```bash
cd "$HOME"
git clone https://github.com/onlymattjohnson/dotfiles.git .dotfiles
cd .dotfiles
```

Expected result: the repository exists at `$HOME/.dotfiles`. This path matters
because `linux/install.sh` expects the repository there.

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
- Git global `pull.ff=only` is configured to prevent accidental pull merge commits.

## 3. Verify Git hooks

Run:

```bash
git config --global core.hooksPath
git config --global pull.ff
ls -la "$HOME/.git_hooks"
```

Expected result:

- `git config --global core.hooksPath` prints `/home/<user>/.git_hooks` or the equivalent home path.
- `git config --global pull.ff` prints `only`.
- `prepare-commit-msg` is present and executable.

## Recovery notes

- If the installer cannot find hooks, confirm the repository is cloned at `$HOME/.dotfiles`.
- If hooks do not run, confirm `git config --global core.hooksPath` points to `$HOME/.git_hooks`.
- If commit message generation fails, inspect `linux/git-hooks/prepare-commit-msg`.

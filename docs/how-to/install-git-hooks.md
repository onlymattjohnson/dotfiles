# Install Git Hooks

This guide installs the Linux Git hooks managed by this repository.

Run from the repository root on Linux:

```bash
./install.sh
```

Expected result:

- Hooks from `linux/git-hooks/` are linked into `$HOME/.git_hooks`.
- Linked hooks are executable.
- Global `core.hooksPath` is set to `$HOME/.git_hooks`.

The `gemini` CLI must be installed and configured for the `prepare-commit-msg` hook to generate commit messages.

Verify:

```bash
git config --global core.hooksPath
ls -la "$HOME/.git_hooks"
```

Expected result: `prepare-commit-msg` exists.

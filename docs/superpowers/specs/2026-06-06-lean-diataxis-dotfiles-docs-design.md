# Lean Diataxis Dotfiles Documentation Design

## Context

This dotfiles repository has useful setup scripts, but the documentation is
not yet organized to Diataxis standards. The current root README mixes
orientation, tutorial, reference, and customization guidance, and some paths
are stale. The daily webpage automation has a small README, but it also points
to an incorrect path. The repository should be documented primarily for future
personal use on a new machine, with Windows and Linux treated as first-class
setup targets.

## Audience

The primary reader is the future maintainer of these dotfiles, especially when
setting up or recovering a machine. The docs should optimize for correctness,
quick recall, and operational usefulness rather than public-product polish.

## Documentation Architecture

The root `README.md` will become a concise front door. It will explain what
the repo is, which operating systems are supported, and where to start. It
will link into a small Diataxis docs tree instead of duplicating the full
manual.

Create this structure:

```text
docs/
  tutorials/
    new-windows-machine.md
    new-linux-machine.md
  how-to/
    install-daily-webpage-task.md
    uninstall-daily-webpage-task.md
    validate-chocolatey-auto-upgrade.md
    install-git-hooks.md
  reference/
    repository-layout.md
    scripts.md
    generated-files-and-secrets.md
  explanation/
    cross-platform-organization.md
    automation-and-privilege-model.md
```

## Content Model

Tutorials are linear, outcome-driven walkthroughs. They should assume a fresh
machine, include prerequisites, exact commands, expected results, and short
recovery notes for common failures.

How-to guides solve one repeat task each. They should be concise recipes for
installing, uninstalling, validating, or updating a specific piece of the
setup. They should not explain the whole repository.

Reference docs are factual lookup pages. They should use tables for paths,
script purposes, arguments, generated files, logs, scheduled task names, and
known sensitive-file patterns.

Explanation docs capture reasoning and tradeoffs. They should explain why the
repo is split into `windows/`, `linux/`, and `common/`; why Windows automation
uses scheduled tasks; why some files are copied to `C:\Scripts`; and why
secret-like files should not live in the repo workspace.

## Scope

This project is documentation-only. It should not change installer behavior,
scheduled task behavior, package lists, hook behavior, or shell profile
behavior. If implementation reveals a script bug that prevents truthful docs,
the implementation plan should call that out separately instead of silently
refactoring scripts.

The work should fix stale documentation paths, including references to
nonexistent files such as `setup.ps1`, root-level
`applications/chocolatey/packages.config`, and `user-profile/` PowerShell
profile paths.

The docs should explicitly cover the current secret-risk class represented by
root-level `client_secret*.json` files, without including secret values.

## Validation

The implementation should verify:

- All documented repo-relative paths exist.
- All documented commands use real script names and directories.
- README links resolve.
- Diataxis separation is preserved: tutorials teach by walkthrough, how-to
  guides solve one task, reference pages provide facts, and explanation pages
  provide rationale.
- No secret values are included.
- `git status --porcelain` shows only intended documentation/spec changes,
  aside from pre-existing untracked local files.

## Success Criteria

The documentation is sufficient when a future maintainer can:

- Set up a new Windows machine from docs without reading `windows/install.ps1`
  first.
- Set up Linux git hooks from docs without reading `linux/install.sh` first.
- Find exact paths, logs, scheduled task names, package locations, and script
  purposes from reference docs.
- Understand what files should not be committed and why.
- Understand the repository's OS split and automation privilege choices.

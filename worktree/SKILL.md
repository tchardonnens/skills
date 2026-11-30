---
name: worktree
description: Manage dashboard repo worktrees using the local dashboard helper script. Use when the user asks to create, check out, set up, inspect, open, enter, list, or remove dashboard worktrees; mentions wt, worktree, branch worktree, PR worktree, or dashboard worktree setup. Prefer /Users/thomas.chardonnens/Dev/dashboard/scripts/worktree/worktree.sh over ad hoc git worktree commands for creation.
---

# Worktree

## Source Of Truth

Use the dashboard repo helper:

```bash
/Users/thomas.chardonnens/Dev/dashboard/scripts/worktree/worktree.sh
```

When running as an agent, call the absolute path above. Do not rely on shell aliases being loaded. The user's interactive shell may also expose:

```bash
wt
```

The old custom script at `~/Dev/wt` should not be used.

## Create Or Checkout

Create or reuse a branch worktree:

```bash
WORKTREES_DIR=~/Dev/worktrees /Users/thomas.chardonnens/Dev/dashboard/scripts/worktree/worktree.sh --branch <branch-name>
```

Create a new branch from a specific base:

```bash
WORKTREES_DIR=~/Dev/worktrees /Users/thomas.chardonnens/Dev/dashboard/scripts/worktree/worktree.sh --branch <branch-name> --base <base-ref>
```

Check out a PR by number or URL. This requires an authenticated `gh` CLI:

```bash
WORKTREES_DIR=~/Dev/worktrees /Users/thomas.chardonnens/Dev/dashboard/scripts/worktree/worktree.sh --pr <number-or-url>
```

Choose an explicit location only when the user asks:

```bash
WORKTREES_DIR=~/Dev/worktrees /Users/thomas.chardonnens/Dev/dashboard/scripts/worktree/worktree.sh --branch <branch-name> --path <dir>
```

If no arguments are provided, the script runs an interactive prompt. Avoid interactive mode in automation unless the user explicitly wants to drive the prompts.

## Behavior

The script:

- creates worktrees at `$WORKTREES_DIR/dashboard/<branch>` (`WORKTREES_DIR=~/Dev/worktrees`; set it explicitly when calling from an agent, since `.zshrc` may not be loaded);
- sanitizes `/` in branch names for the path, e.g. `feat/x` becomes `feat-x`;
- reuses an existing worktree at the target path if it is already registered;
- copies gitignored local config files into matching paths in the worktree;
- runs `make -C <worktree-path> -k installdeps` and continues if unrelated installs fail.

Report the created path and branch back to the user. If dependency installation fails, mention that setup continued and quote the relevant failing service or command if visible.

## Inspect Or Remove

The helper script is for creation and checkout. For inspection:

```bash
git -C /Users/thomas.chardonnens/Dev/dashboard worktree list
```

For removal, check for uncommitted work first unless the user explicitly asked for a forceful cleanup:

```bash
git -C <worktree-path> status --short
git -C /Users/thomas.chardonnens/Dev/dashboard worktree remove <worktree-path>
git -C /Users/thomas.chardonnens/Dev/dashboard branch -d <branch-name>
```

Use `branch -D` or `worktree remove --force` only with explicit user intent.

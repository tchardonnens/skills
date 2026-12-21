---
name: clean-disk
description: Free disk space on this Mac when it is nearly full, by pruning tool caches and deduplicating identical files with APFS clones. Use when asked to clean the disk, free space, or prune caches.
---

# Clean disk

Free space using only things that are safe to prune: tool caches, unused Docker data, and duplicate files. Never delete git worktrees, VM disks (Docker, Kiri), app data, or anything the user might need.

## Run

```sh
~/.codex/skills/clean-disk/scripts/clean-disk.sh
```

It prints free space before and after each phase:

1. Prune caches with each tool's own command: uv, pnpm, npm, Go, Homebrew, pre-commit, Docker (dangling images, unused volumes, build cache).
2. Deduplicate `~/Dev/worktrees` and `~/Dev/dashboard` with `fclones` (installed via Homebrew if missing). Identical files become APFS clones: every path keeps its own file, and editing one never changes another. Extra roots can be passed as arguments.

Each step runs for several minutes on a big tree; poll the session instead of restarting it. Avoid running while an install or build writes to the same tree: fclones then skips the files that vanished mid-scan, harmlessly.

## After

Report freed space per phase. If it's still tight, list the largest remaining items (`du -sh ~/Library/Application\ Support/* ~/Library/Caches/* ~/.cache/* | sort -h | tail`) and suggest actions the user takes themselves, for example clearing Spotify's offline cache in its settings or removing worktrees they no longer need. Don't delete those yourself.

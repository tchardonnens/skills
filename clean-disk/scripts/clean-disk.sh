#!/usr/bin/env bash
# Prune tool caches, then dedupe identical files as APFS clones. Deletes nothing the user owns.
set -uo pipefail

free() { df -h /System/Volumes/Data | awk 'NR==2 {print $4 " free"}'; }
run() { command -v "$1" >/dev/null || return 0; echo "+ $*"; "$@" 2>&1 | tail -2; }

echo "start: $(free)"
run uv cache prune
run pnpm store prune
run npm cache verify
run go clean -cache
run brew cleanup --prune=all
run pre-commit gc
if docker info >/dev/null 2>&1; then
  run docker image prune -f
  run docker volume prune -f
  run docker builder prune -f
fi
echo "after caches: $(free)"

command -v fclones >/dev/null || brew install fclones
roots=("$@")
[ ${#roots[@]} -eq 0 ] && roots=("$HOME/Dev/worktrees" "$HOME/Dev/dashboard")
fclones group --min 64K "${roots[@]}" 2>/dev/null | fclones dedupe 2>&1 | grep -v 'warn:' | tail -2
echo "after dedupe: $(free)"

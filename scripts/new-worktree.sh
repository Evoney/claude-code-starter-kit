#!/usr/bin/env bash
# Creates an isolated worktree (one folder per agent/task) from the current branch.
# Usage: scripts/new-worktree.sh <branch-name> [base-branch]
set -euo pipefail

name="${1:?Usage: new-worktree.sh <branch-name> [base-branch]}"
base="${2:-$(git branch --show-current)}"
root="$(git rev-parse --show-toplevel)"
dir="$(dirname "$root")/$(basename "$root")-$name"

git worktree add -b "$name" "$dir" "$base"
echo
echo "Worktree created at: $dir"
echo "Next step:     cd \"$dir\" && claude"
echo "Remove later:  git worktree remove \"$dir\""

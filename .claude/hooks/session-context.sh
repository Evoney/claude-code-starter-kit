#!/usr/bin/env bash
# SessionStart: injects where the last agent stopped (HANDOFF.md) and the git state into the context.
# This hook's output (stdout) is added to the session context.
set -u

root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
cd "$root" 2>/dev/null || exit 0

if [ -s HANDOFF.md ]; then
  echo "## HANDOFF.md (where the last agent stopped)"
  head -n 60 HANDOFF.md
  echo
fi

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "## Git"
  echo "Branch: $(git branch --show-current 2>/dev/null)"
  changed="$(git status --porcelain 2>/dev/null | wc -l | tr -d ' ')"
  echo "Changed files: $changed"
  echo "Recent commits:"
  git log --oneline -n 5 2>/dev/null
fi

exit 0

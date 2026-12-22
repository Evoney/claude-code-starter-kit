#!/usr/bin/env bash
# SessionStart: injeta no contexto onde o último agente parou (HANDOFF.md) e o estado do git.
# A saída (stdout) deste hook é adicionada ao contexto da sessão.
set -u

root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
cd "$root" 2>/dev/null || exit 0

if [ -s HANDOFF.md ]; then
  echo "## HANDOFF.md (onde o último agente parou)"
  head -n 60 HANDOFF.md
  echo
fi

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "## Git"
  echo "Branch: $(git branch --show-current 2>/dev/null)"
  changed="$(git status --porcelain 2>/dev/null | wc -l | tr -d ' ')"
  echo "Arquivos alterados: $changed"
  echo "Últimos commits:"
  git log --oneline -n 5 2>/dev/null
fi

exit 0

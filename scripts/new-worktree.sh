#!/usr/bin/env bash
# Cria uma worktree isolada (uma pasta por agente/tarefa) a partir da branch atual.
# Uso: scripts/new-worktree.sh <nome-da-branch> [branch-base]
set -euo pipefail

name="${1:?Uso: new-worktree.sh <nome-da-branch> [branch-base]}"
base="${2:-$(git branch --show-current)}"
root="$(git rev-parse --show-toplevel)"
dir="$(dirname "$root")/$(basename "$root")-$name"

git worktree add -b "$name" "$dir" "$base"
echo
echo "Worktree criada em: $dir"
echo "Próximo passo:  cd \"$dir\" && claude"
echo "Remover depois: git worktree remove \"$dir\""

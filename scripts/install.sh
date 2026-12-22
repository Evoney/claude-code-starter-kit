#!/usr/bin/env bash
# Instala o kit em um projeto existente SEM sobrescrever nada que já exista.
#
# Uso:
#   scripts/install.sh [pasta-do-projeto] [--force] [--dry-run] [--minimal]
#
#   --force     sobrescreve arquivos existentes
#   --dry-run   só mostra o que faria
#   --minimal   instala só o essencial: CLAUDE.md, AGENTS.md, settings e hooks
#
# Arquivos que já existem e são "de configuração" (CLAUDE.md, settings.json, .mcp.json)
# ganham uma cópia lateral *.starter.* para você mesclar à mão.
set -euo pipefail

KIT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET="."
FORCE=0; DRY=0; MIN=0

for arg in "$@"; do
  case "$arg" in
    --force) FORCE=1 ;;
    --dry-run) DRY=1 ;;
    --minimal) MIN=1 ;;
    -h|--help) sed -n '2,13p' "$0"; exit 0 ;;
    -*) echo "Opção desconhecida: $arg" >&2; exit 1 ;;
    *) TARGET="$arg" ;;
  esac
done

[ -d "$TARGET" ] || { echo "Pasta não encontrada: $TARGET" >&2; exit 1; }
TARGET="$(cd "$TARGET" && pwd)"
[ "$TARGET" = "$KIT" ] && { echo "Informe a pasta do SEU projeto (não a do kit)." >&2; exit 1; }

copied=0; skipped=0; side=0

say() { printf '%s\n' "$*"; }

# install_file <relpath-origem> [relpath-destino] [lateral:starter]
install_file() {
  local src="$KIT/$1" rel="${2:-$1}" mode="${3:-}"
  local dst="$TARGET/$rel"
  [ -e "$src" ] || return 0

  if [ -e "$dst" ] && [ "$FORCE" -eq 0 ]; then
    if [ "$mode" = "lateral" ]; then
      local base ext side_dst
      base="${rel%.*}"; ext="${rel##*.}"
      side_dst="$TARGET/${base}.starter.${ext}"
      say "  ~ já existe: $rel  ->  cópia lateral: ${base}.starter.${ext}"
      if [ "$DRY" -eq 0 ]; then mkdir -p "$(dirname "$side_dst")"; cp -L "$src" "$side_dst"; fi
      side=$((side+1))
    else
      say "  = já existe, mantido: $rel"
      skipped=$((skipped+1))
    fi
    return 0
  fi

  say "  + $rel"
  if [ "$DRY" -eq 0 ]; then
    mkdir -p "$(dirname "$dst")"
    cp -L "$src" "$dst"
  fi
  copied=$((copied+1))
}

install_dir() {
  local dir="$1"
  [ -d "$KIT/$dir" ] || return 0
  while IFS= read -r f; do
    install_file "${f#$KIT/}"
  done < <(find "$KIT/$dir" -type f | sort)
}

say "Instalando em: $TARGET"
[ "$DRY" -eq 1 ] && say "(dry-run: nada será gravado)"
say

install_file CLAUDE.md CLAUDE.md lateral
install_file CLAUDE.md AGENTS.md
install_file .claude/settings.json .claude/settings.json lateral
install_dir .claude/hooks

if [ "$MIN" -eq 0 ]; then
  install_dir .claude/skills
  install_dir .claude/agents
  install_dir .claude/commands
  install_file .mcp.json .mcp.json lateral
  install_file DESIGN.md
  install_file HANDOFF.md
  install_file docs/README.md
  install_file docs/decisions/0000-template.md
  install_file .github/workflows/claude.yml
  install_file .github/workflows/ci.yml
  install_file .github/pull_request_template.md
  install_file .env.example
  install_file scripts/new-worktree.sh
fi

if [ "$DRY" -eq 0 ]; then
  chmod +x "$TARGET"/.claude/hooks/*.sh 2>/dev/null || true
  chmod +x "$TARGET"/scripts/new-worktree.sh 2>/dev/null || true

  # .gitignore: acrescenta só as linhas que faltam
  touch "$TARGET/.gitignore"
  for line in ".env" ".env.*" "!.env.example" ".claude/settings.local.json" "CLAUDE.local.md" "out/"; do
    grep -qxF "$line" "$TARGET/.gitignore" || echo "$line" >> "$TARGET/.gitignore"
  done
fi

say
say "Pronto: $copied copiado(s), $skipped mantido(s), $side cópia(s) lateral(is) para mesclar."
say
say "Próximos passos:"
say "  1. Edite CLAUDE.md (comandos, regras, 'nunca tocar') e DESIGN.md."
say "     Depois mantenha AGENTS.md igual: rm AGENTS.md && ln -s CLAUDE.md AGENTS.md"
say "  2. Se aparecerem arquivos *.starter.*, mescle com os seus e apague as cópias."
say "  3. Abra o Claude Code na pasta e rode /hooks e /permissions para conferir."
say "  4. Para o @claude nos PRs: /install-github-app e secret ANTHROPIC_API_KEY."

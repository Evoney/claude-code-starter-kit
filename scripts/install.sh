#!/usr/bin/env bash
# Installs the kit into an existing project WITHOUT overwriting anything that already exists.
#
# Usage:
#   scripts/install.sh [project-folder] [--force] [--dry-run] [--minimal]
#
#   --force     overwrite existing files
#   --dry-run   only show what it would do
#   --minimal   install only the essentials: CLAUDE.md, AGENTS.md, settings and hooks
#
# Existing "config" files (CLAUDE.md, settings.json, .mcp.json) get a side copy
# named *.starter.* so you can merge by hand.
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
    -*) echo "Unknown option: $arg" >&2; exit 1 ;;
    *) TARGET="$arg" ;;
  esac
done

[ -d "$TARGET" ] || { echo "Folder not found: $TARGET" >&2; exit 1; }
TARGET="$(cd "$TARGET" && pwd)"
[ "$TARGET" = "$KIT" ] && { echo "Pass the folder of YOUR project (not the kit's)." >&2; exit 1; }

copied=0; skipped=0; side=0

say() { printf '%s\n' "$*"; }

# install_file <source-relpath> [dest-relpath] [side-copy: lateral]
install_file() {
  local src="$KIT/$1" rel="${2:-$1}" mode="${3:-}"
  local dst="$TARGET/$rel"
  [ -e "$src" ] || return 0

  if [ -e "$dst" ] && [ "$FORCE" -eq 0 ]; then
    if [ "$mode" = "lateral" ]; then
      local base ext side_dst
      base="${rel%.*}"; ext="${rel##*.}"
      side_dst="$TARGET/${base}.starter.${ext}"
      say "  ~ already exists: $rel  ->  side copy: ${base}.starter.${ext}"
      if [ "$DRY" -eq 0 ]; then mkdir -p "$(dirname "$side_dst")"; cp -L "$src" "$side_dst"; fi
      side=$((side+1))
    else
      say "  = already exists, kept: $rel"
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

say "Installing into: $TARGET"
[ "$DRY" -eq 1 ] && say "(dry run: nothing will be written)"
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

  # .gitignore: append only the missing lines
  touch "$TARGET/.gitignore"
  for line in ".env" ".env.*" "!.env.example" ".claude/settings.local.json" "CLAUDE.local.md" "out/"; do
    grep -qxF "$line" "$TARGET/.gitignore" || echo "$line" >> "$TARGET/.gitignore"
  done
fi

say
say "Done: $copied copied, $skipped kept, $side side cop$([ "$side" -eq 1 ] && echo y || echo ies) to merge."
say
say "Next steps:"
say "  1. Edit CLAUDE.md (commands, rules, 'never touch') and DESIGN.md."
say "     Then keep AGENTS.md identical: rm AGENTS.md && ln -s CLAUDE.md AGENTS.md"
say "  2. If *.starter.* files appeared, merge them with yours and delete the copies."
say "  3. Open Claude Code in the folder and run /hooks and /permissions to check."
say "  4. For @claude on PRs: /install-github-app and the ANTHROPIC_API_KEY secret."

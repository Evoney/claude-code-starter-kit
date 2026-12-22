#!/usr/bin/env bash
# Smoke test for the install methods. No network needed.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
work="$(mktemp -d)"
fail() { echo "FAIL: $1" >&2; exit 1; }
check() { [ -f "$1/CLAUDE.md" ] && [ -x "$1/.claude/hooks/block-danger.sh" ] || fail "$2"; echo "ok: $2"; }

mkdir "$work/a" "$work/b" "$work/c"
bash "$ROOT/scripts/install.sh" "$work/a" >/dev/null
check "$work/a" "install.sh"

node "$ROOT/bin/cli.js" "$work/b" >/dev/null
check "$work/b" "npx entry point"

tar -czf "$work/kit.tar.gz" -C "$ROOT/.." --exclude=.git "$(basename "$ROOT")"
KIT_TARBALL_URL="file://$work/kit.tar.gz" bash "$ROOT/scripts/remote-install.sh" "$work/c" >/dev/null
check "$work/c" "remote-install.sh"

for f in "$ROOT"/.claude-plugin/*.json "$ROOT"/plugin/hooks.json; do
  node -e 'JSON.parse(require("fs").readFileSync(process.argv[1]))' "$f" || fail "$f"
done
echo "ok: plugin manifests"

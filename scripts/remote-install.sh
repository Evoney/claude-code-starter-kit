#!/usr/bin/env bash
# Installs the kit without cloning: downloads a tarball to a temp folder and runs install.sh.
#
# Usage (download, read, then run):
#   curl -fsSLO https://raw.githubusercontent.com/Evoney/claude-code-starter-kit/main/scripts/remote-install.sh
#   bash remote-install.sh [project-folder] [--force] [--dry-run] [--minimal]
#
# Environment:
#   KIT_REF          branch, tag or commit to install (default: main)
#   KIT_TARBALL_URL  full tarball URL (overrides KIT_REF; for forks and mirrors)
set -euo pipefail

# Everything runs inside main() so a partially downloaded script does nothing.
main() {
  local ref url tmp
  ref="${KIT_REF:-main}"
  url="${KIT_TARBALL_URL:-https://codeload.github.com/Evoney/claude-code-starter-kit/tar.gz/$ref}"
  tmp="$(mktemp -d)"
  trap "rm -r -f '$tmp'" EXIT

  curl -fsSL "$url" -o "$tmp/kit.tar.gz"
  mkdir "$tmp/kit"
  tar -xzf "$tmp/kit.tar.gz" -C "$tmp/kit" --strip-components=1
  bash "$tmp/kit/scripts/install.sh" "$@"
}

main "$@"

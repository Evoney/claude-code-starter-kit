#!/usr/bin/env bash
# PreToolUse (Bash): blocks destructive commands. Exit 2 = block and tell Claude.
# Complements the "deny" rules in settings.json (which match by prefix) with regexes.
set -u

input="$(cat)"

if command -v jq >/dev/null 2>&1; then
  cmd="$(printf '%s' "$input" | jq -r '.tool_input.command // empty')"
else
  cmd="$(printf '%s' "$input" | python3 -c 'import sys,json; print(json.load(sys.stdin).get("tool_input",{}).get("command",""))' 2>/dev/null)"
fi

[ -z "$cmd" ] && exit 0

block() {
  echo "BLOCKED by the block-danger hook: $1" >&2
  echo "Command: $cmd" >&2
  echo "If this is truly necessary, ask the user to run it manually." >&2
  exit 2
}

# recursive+forced rm, in any flag order
if printf '%s' "$cmd" | grep -Eq '(^|[;&|[:space:]])rm[[:space:]]+(-[a-zA-Z]*[rR][a-zA-Z]*[[:space:]]+)*-[a-zA-Z]*[fF]|(^|[;&|[:space:]])rm[[:space:]]+(-[a-zA-Z]*[fF][a-zA-Z]*[[:space:]]+)*-[a-zA-Z]*[rR]'; then
  block "recursive/forced rm"
fi

printf '%s' "$cmd" | grep -Eq 'git[[:space:]]+push.*(--force|[[:space:]]-f([[:space:]]|$))' && block "git push --force"
printf '%s' "$cmd" | grep -Eq 'git[[:space:]]+reset[[:space:]]+--hard' && block "git reset --hard"
printf '%s' "$cmd" | grep -Eq 'git[[:space:]]+clean[[:space:]]+-[a-zA-Z]*f' && block "git clean -f"
printf '%s' "$cmd" | grep -Eq '(curl|wget)[^|]*\|[[:space:]]*(sudo[[:space:]]+)?(ba|z)?sh' && block "piping a download straight into a shell"
printf '%s' "$cmd" | grep -Eq '(^|[;&|[:space:]])(sudo|mkfs)([[:space:]]|$)|dd[[:space:]]+if=' && block "privileged/destructive disk command"
printf '%s' "$cmd" | grep -Eq '(cat|less|more|head|tail|cp|mv)[[:space:]]+[^|;&]*\.env([[:space:]]|$)' && block "reading .env (secrets come from environment variables)"
printf '%s' "$cmd" | grep -Eqi 'drop[[:space:]]+(database|table)|truncate[[:space:]]+table' && block "destructive SQL (DROP/TRUNCATE)"

exit 0

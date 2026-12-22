#!/usr/bin/env bash
# Stop: before Claude says "done", runs the tests. If they fail (exit 2), it keeps working.
# - Only runs when there are uncommitted changes (a chat without edits doesn't trigger tests).
# - Respects stop_hook_active so it can never loop forever.
# - Turn it off with: CLAUDE_SKIP_STOP_CHECK=1
set -u

input="$(cat)"

[ "${CLAUDE_SKIP_STOP_CHECK:-0}" = "1" ] && exit 0

if command -v jq >/dev/null 2>&1; then
  active="$(printf '%s' "$input" | jq -r '.stop_hook_active // false')"
else
  active="$(printf '%s' "$input" | python3 -c 'import sys,json; print(str(json.load(sys.stdin).get("stop_hook_active",False)).lower())' 2>/dev/null)"
fi
[ "$active" = "true" ] && exit 0

root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
cd "$root" 2>/dev/null || exit 0

# No changes in the working tree? Nothing to validate.
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  [ -z "$(git status --porcelain 2>/dev/null)" ] && exit 0
fi

# Work out the test command.
test_cmd=""
if [ -s .claude/test-command ]; then
  test_cmd="$(head -n1 .claude/test-command)"
elif [ -f package.json ] && command -v node >/dev/null 2>&1; then
  has_test="$(node -e 'try{const s=require("./package.json").scripts||{};const t=s.test||"";process.stdout.write(t && !/no test specified/.test(t) ? "1":"")}catch(e){}')"
  if [ -n "$has_test" ]; then
    if   [ -f pnpm-lock.yaml ]; then test_cmd="pnpm test"
    elif [ -f yarn.lock ];      then test_cmd="yarn test"
    elif [ -f bun.lockb ] || [ -f bun.lock ]; then test_cmd="bun test"
    else test_cmd="npm test --silent"
    fi
  fi
elif [ -f pyproject.toml ] || [ -f pytest.ini ] || [ -f setup.cfg ] || [ -f tox.ini ]; then
  command -v pytest >/dev/null 2>&1 && test_cmd="pytest -q -x"
elif [ -f go.mod ]; then
  test_cmd="go test ./..."
elif [ -f Cargo.toml ]; then
  test_cmd="cargo test --quiet"
fi

[ -z "$test_cmd" ] && exit 0

runner=""
command -v timeout >/dev/null 2>&1 && runner="timeout 540"

out="$($runner bash -c "$test_cmd" 2>&1)"
status=$?

if [ $status -ne 0 ]; then
  {
    echo "Tests failed (\`$test_cmd\`, exit $status). Fix them before saying you're done."
    echo "----- last lines -----"
    printf '%s\n' "$out" | tail -n 40
  } >&2
  exit 2
fi

exit 0

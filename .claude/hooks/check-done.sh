#!/usr/bin/env bash
# Stop: antes do Claude dizer "pronto", roda os testes. Se falharem (exit 2), ele continua trabalhando.
# - Só roda se houver mudanças não commitadas (conversa sem edição não dispara testes).
# - Respeita stop_hook_active para nunca entrar em loop infinito.
# - Desligue com: CLAUDE_SKIP_STOP_CHECK=1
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

# Sem mudanças no working tree? Nada a validar.
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  [ -z "$(git status --porcelain 2>/dev/null)" ] && exit 0
fi

# Descobrir o comando de teste.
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
    echo "Os testes falharam (\`$test_cmd\`, exit $status). Corrija antes de dizer que terminou."
    echo "----- últimas linhas -----"
    printf '%s\n' "$out" | tail -n 40
  } >&2
  exit 2
fi

exit 0

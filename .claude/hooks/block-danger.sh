#!/usr/bin/env bash
# PreToolUse (Bash): bloqueia comandos destrutivos. Exit 2 = bloqueia e avisa o Claude.
# Complementa as regras "deny" do settings.json (que casam por prefixo) com regex.
set -u

input="$(cat)"

if command -v jq >/dev/null 2>&1; then
  cmd="$(printf '%s' "$input" | jq -r '.tool_input.command // empty')"
else
  cmd="$(printf '%s' "$input" | python3 -c 'import sys,json; print(json.load(sys.stdin).get("tool_input",{}).get("command",""))' 2>/dev/null)"
fi

[ -z "$cmd" ] && exit 0

block() {
  echo "BLOQUEADO pelo hook block-danger: $1" >&2
  echo "Comando: $cmd" >&2
  echo "Se isso for realmente necessário, peça ao usuário para rodar manualmente." >&2
  exit 2
}

# rm recursivo+forçado em qualquer ordem de flags
if printf '%s' "$cmd" | grep -Eq '(^|[;&|[:space:]])rm[[:space:]]+(-[a-zA-Z]*[rR][a-zA-Z]*[[:space:]]+)*-[a-zA-Z]*[fF]|(^|[;&|[:space:]])rm[[:space:]]+(-[a-zA-Z]*[fF][a-zA-Z]*[[:space:]]+)*-[a-zA-Z]*[rR]'; then
  block "rm recursivo/forçado"
fi

printf '%s' "$cmd" | grep -Eq 'git[[:space:]]+push.*(--force|[[:space:]]-f([[:space:]]|$))' && block "git push --force"
printf '%s' "$cmd" | grep -Eq 'git[[:space:]]+reset[[:space:]]+--hard' && block "git reset --hard"
printf '%s' "$cmd" | grep -Eq 'git[[:space:]]+clean[[:space:]]+-[a-zA-Z]*f' && block "git clean -f"
printf '%s' "$cmd" | grep -Eq '(curl|wget)[^|]*\|[[:space:]]*(sudo[[:space:]]+)?(ba|z)?sh' && block "pipe de download direto para o shell"
printf '%s' "$cmd" | grep -Eq '(^|[;&|[:space:]])(sudo|mkfs)([[:space:]]|$)|dd[[:space:]]+if=' && block "comando privilegiado/destrutivo de disco"
printf '%s' "$cmd" | grep -Eq '(cat|less|more|head|tail|cp|mv)[[:space:]]+[^|;&]*\.env([[:space:]]|$)' && block "leitura de .env (segredos vêm de variáveis de ambiente)"
printf '%s' "$cmd" | grep -Eqi 'drop[[:space:]]+(database|table)|truncate[[:space:]]+table' && block "SQL destrutivo (DROP/TRUNCATE)"

exit 0

# CLAUDE.md

Regras da casa. Mantenha este arquivo **curto**: cada linha aqui é lida em toda sessão.
Preencha os campos marcados com `TODO` e apague o que não se aplica.

## Projeto
TODO: uma frase sobre o que é este projeto e quem usa.

## Comandos
- Instalar: `TODO` (ex.: `pnpm install`)
- Rodar local: `TODO`
- Testes: `TODO` (ex.: `pnpm test`)
- Lint / formatar: `TODO`
- Typecheck: `TODO`
- Build: `TODO`

> Se o comando de teste não for detectável automaticamente, grave-o em `.claude/test-command`
> (uma linha). O hook de "Stop" usa esse arquivo.

## Estilo de código
- Siga o estilo que já existe nos arquivos vizinhos antes de inventar um novo.
- Mudanças pequenas e focadas. Sem refatoração fora do escopo do pedido.
- Nomes em inglês no código; textos para o usuário final no idioma do produto.

## Nunca tocar
- `.env*`, `secrets/`, chaves e tokens (as chaves vêm de variáveis de ambiente).
- Arquivos gerados (`dist/`, `build/`, lockfiles editados à mão).
- TODO: pastas legadas ou congeladas do seu projeto.

## Como trabalhar
1. Trabalho grande ou ambíguo: entre em **plan mode** (Shift+Tab) e espere aprovação.
2. Antes de dizer "pronto": rode testes, lint e typecheck (`/verify`). Mostre o resultado real.
3. Não declare sucesso sem evidência (saída do teste, screenshot, log).
4. Mudança visual: rode a skill `visual-review` (3 larguras de tela).
5. Job grande (landing, site, refactor amplo): peça uma segunda opinião com `codex-review`.
6. Ao parar no meio, atualize `HANDOFF.md` (`/handoff`).

## Onde ficam as coisas
- `DESIGN.md`: cores, tipografia, espaçamento.
- `docs/`: decisões (`docs/decisions/`), specs e planos.
- `HANDOFF.md`: onde o último agente parou.
- `.claude/skills/`: procedimentos reutilizáveis. `.claude/agents/`: subagentes.

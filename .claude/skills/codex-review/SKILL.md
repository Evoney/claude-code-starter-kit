---
name: codex-review
description: Pedir uma segunda opinião de outra IA (Codex CLI ou Gemini CLI) sobre um diff ou plano, corrigir e revisar de novo até não restar nada sério. Use em jobs grandes antes de abrir PR.
---

# Revisão por outra IA

Modelo diferente enxerga erros que o primeiro não vê. Use antes de PR em mudanças grandes.

## Revisão de código (diff)
1. Gere o diff: `git diff main...HEAD > /tmp/review.diff` (ou `git diff` para mudanças locais).
2. Chame o revisor:
   - Codex: `codex exec "Revise este diff como um revisor sênior. Liste bugs, riscos de segurança e casos de borda. Classifique cada item: crítico / importante / menor. Diff em /tmp/review.diff"`
   - Gemini: `gemini -p "<mesmo prompt>"`
3. Se nenhum CLI externo estiver instalado, use o subagente `reviewer` (contexto limpo) e avise o usuário que foi o mesmo modelo.

## Revisão de plano (antes de codar)
Envie o plano e peça: riscos, lacunas e o que ele faria diferente. Registre as respostas em `docs/plans/`.

## Loop de verificação
```
revisar → corrigir os itens críticos/importantes → revisar de novo
         repete até "nada sério sobrando" → só então abrir PR
```
Limite: 3 rodadas. Se ainda houver itens críticos, pare e mostre ao usuário.

## Cuidados
- Não envie segredos nem `.env` no prompt ou no diff.
- Trate a saída do revisor como sugestão: verifique cada achado no código antes de aplicar.

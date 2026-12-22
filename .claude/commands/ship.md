---
description: Checklist de entrega: verificar, revisar com outra IA, atualizar handoff e preparar PR
---

Prepare a entrega desta branch:

1. Rode `/verify`. Tudo deve estar verde.
2. Se a mudança for grande, rode a skill `codex-review` até "nada sério sobrando".
3. Atualize docs afetadas (README, `docs/decisions/` se houve decisão).
4. Atualize `HANDOFF.md` (`/handoff`).
5. Mostre `git status` e `git diff --stat`.
6. Proponha título e descrição de PR (o que mudou, por quê, como testar, riscos). **Pergunte** antes de commitar, dar push ou abrir o PR.

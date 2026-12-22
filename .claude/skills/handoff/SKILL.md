---
name: handoff
description: Atualizar o HANDOFF.md com o estado da sessão para que o próximo agente (ou pessoa) continue de onde esta parou. Use ao encerrar uma sessão ou antes de trocar de agente.
---

# Handoff

Reescreva `HANDOFF.md` (não apenas acrescente) com estas seções, curtas e concretas:

- **Objetivo atual**: uma frase.
- **Feito**: o que já está pronto e verificado.
- **Em andamento / parou aqui**: arquivo, função ou passo exato. Inclua o último comando que rodou e o resultado.
- **Próximos passos**: lista numerada, na ordem.
- **Decisões e armadilhas**: o que foi decidido e por quê; o que quebrou e como contornou. Decisões importantes também viram arquivo em `docs/decisions/`.
- **Como verificar**: comandos de teste/lint/build relevantes.

Regras: sem segredos, sem copiar logs enormes (resuma e aponte o arquivo), sem prometer o que não foi testado. Confirme os fatos com `git status` e `git log` antes de escrever.

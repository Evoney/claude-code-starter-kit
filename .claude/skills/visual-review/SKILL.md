---
name: visual-review
description: Abrir a página real no navegador headless, tirar screenshots em 3 larguras e revisar layout, texto cortado e elementos quebrados. Use depois de qualquer mudança visual.
---

# Revisão visual

Pré-requisito: MCP `playwright` (já configurado em `.mcp.json`) e o app rodando localmente.

## Passos
1. Suba o app (comando em `CLAUDE.md`) e anote a URL.
2. Para cada página/estado alterado, capture screenshots em **375px, 768px e 1280px** de largura.
3. Inspecione cada imagem procurando:
   - texto cortado, sobreposto ou fora do container
   - rolagem horizontal inesperada
   - imagens esticadas ou quebradas
   - contraste ruim, foco invisível
   - diferenças em relação ao `DESIGN.md` (cores, fontes, espaçamento)
4. Interaja: clique nos botões principais, abra menus/modais, envie um formulário com dados inválidos.
5. Verifique o console do navegador: erros e warnings novos contam como falha.
6. Liste o que está **quebrado** (com a largura onde ocorre), corrija e refaça as capturas.

## Segunda opinião visual (opcional)
Em páginas importantes, envie os screenshots a outro modelo (ver `codex-review`) para apontar o que passou despercebido.

Só diga "ok visualmente" depois de ter olhado as capturas dos três tamanhos.

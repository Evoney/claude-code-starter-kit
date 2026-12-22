---
name: frontend-design
description: Criar ou alterar telas, páginas e componentes de UI seguindo o DESIGN.md do projeto. Use ao construir landing pages, apps, dashboards ou qualquer interface.
---

# Frontend & design

1. Leia `DESIGN.md` (cores, tipografia, espaçamento, componentes). Não invente tokens novos sem necessidade.
2. Procure componentes existentes antes de criar um novo. Reutilize.
3. Construa mobile-first. Teste mentalmente 375px, 768px e 1280px.
4. Acessibilidade: HTML semântico, foco visível, contraste AA, `alt` em imagens, alvos de toque ≥ 44px.
5. Estados completos: carregando, vazio, erro, sucesso, desabilitado.

## Check "cara de IA"
Antes de entregar, confirme que NÃO tem: gradiente roxo genérico, emojis no lugar de ícones, grade de cards idênticos sem hierarquia, textos placeholder ("Lorem ipsum", "Feature 1"), sombras pesadas em tudo.
Tipografia e espaçamento devem criar hierarquia clara: um elemento principal por seção.

## Fechamento
Rode a skill `visual-review` para ver a página real em 3 larguras. Se o projeto tiver Figma MCP, compare com o frame original.

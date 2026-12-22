---
name: documents
description: Gerar slides (pptx), PDFs e planilhas (xlsx) a partir de dados ou texto, e conferir o resultado renderizado. Use quando o pedido for um arquivo de apresentação, relatório ou planilha.
---

# Slides, PDFs e planilhas

## Ferramentas
- Se as skills oficiais de documentos da Anthropic estiverem instaladas (`pptx`, `pdf`, `xlsx`), use-as primeiro.
- Senão: `python-pptx` (slides), `openpyxl` (planilhas com fórmulas), `reportlab` ou HTML→PDF via Playwright (PDF).
- Conversão/preview: `libreoffice --headless --convert-to pdf arquivo.pptx`.

## Fluxo
1. Reúna o conteúdo (dados, texto) **antes** de montar o arquivo.
2. Gere o arquivo em `out/` (pasta ignorada pelo git, a menos que o usuário peça o contrário).
3. **Layout check**: converta para PDF, rasterize páginas com `pdftoppm -png -r 80` e olhe cada página. Procure texto cortado, sobreposição, tabelas estouradas, fontes inconsistentes.
4. Planilhas: use fórmulas reais (não valores colados), congele cabeçalho, formate números/datas, rode um recálculo e confira que não há `#REF!`/`#DIV/0!`.
5. Informe o caminho do arquivo e o que cada aba/slide contém.

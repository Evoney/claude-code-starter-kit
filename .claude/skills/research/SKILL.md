---
name: research
description: Pesquisar documentação, issues e a web com fontes anexadas a cada afirmação. Use para comparar bibliotecas, investigar um erro, ou levantar o estado da arte antes de decidir.
---

# Pesquisa

1. Defina 2 a 5 **perguntas** concretas. Pergunta vaga gera resposta vaga.
2. Para trabalho amplo, dispare vários subagentes `researcher` **em paralelo**, um por pergunta, cada um com contexto próprio.
3. Ordem de fontes: documentação oficial atual (MCP `context7` quando disponível) > código-fonte/issues do projeto > posts técnicos > fóruns.
4. **Fontes anexadas**: cada afirmação relevante termina com link. Sem link = marcar como "não verificado".
5. Para APIs e bibliotecas, confirme a **versão** instalada no projeto antes de confiar na doc (`package.json`, lockfile).
6. Entregue: resposta direta no topo, depois evidências, depois incertezas. Se houver decisão a tomar, registre em `docs/decisions/`.

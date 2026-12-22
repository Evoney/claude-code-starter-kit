---
name: backend-data
description: Criar ou alterar APIs, jobs, schemas e migrações de banco. Use em trabalho de backend, modelagem de dados e integrações.
---

# Backend & dados

Para tarefas grandes, delegue ao subagente `backend` (uma tarefa, contexto próprio).

## Regras
1. Entenda o schema atual antes de propor mudanças (leia migrações/models; use o MCP do banco em **somente leitura** quando existir).
2. Toda mudança de schema é uma **migração versionada**, reversível quando possível. Nunca altere o banco "na mão".
3. Valide entradas na borda (tipos, tamanhos, formatos). Erros retornam código HTTP correto e mensagem útil, sem vazar detalhes internos.
4. Endpoints e jobs novos nascem com teste (caso feliz + ao menos um caso de erro).
5. Consultas: evite N+1, crie índice para colunas filtradas com frequência, use paginação.
6. Segredos só por variável de ambiente. Nunca em código, logs ou testes.
7. Jobs: idempotentes (rodar duas vezes não duplica efeito) e com retry/backoff.

## Fechamento
Rode testes + typecheck. Descreva no resumo: o que mudou no schema, como migrar e como reverter.

---
name: batch-llm
description: Rodar classificação ou extração com LLM em grande volume (milhares de itens) usando um conjunto de avaliação pequeno antes e a Batch API da Anthropic para reduzir custo. Use em jobs em lote.
---

# Jobs de LLM em lote

## Ordem obrigatória
1. **Eval set primeiro**: separe ~50 linhas rotuladas à mão (ou revisadas) e meça acerto antes de escalar. Nunca rode 50.000 sem isso.
2. Itere o prompt no eval set até a métrica ser aceitável. Registre prompt e métrica em `docs/`.
3. **Script em lote** escrito pelo Claude Code, versionado, com:
   - leitura em streaming (não carregar tudo na memória)
   - saída incremental + checkpoint para retomar após falha
   - validação do formato da resposta (JSON schema) e contagem de falhas
   - idempotência (reexecutar não duplica)
4. **Batch API** (Message Batches da Anthropic): processamento assíncrono com desconto de custo, ideal quando não precisa de resposta imediata. Consulte a documentação atual para limites e formato.
5. Amostre 100 resultados do lote final e confira à mão antes de usar os dados.

## Custo
Calcule `itens × tokens médios × preço` com uma amostra real antes de disparar e confirme com o usuário.

## Segurança
Chave da API em variável de ambiente. Dados pessoais: minimize o que é enviado e respeite a política de privacidade do projeto.

---
name: media-apis
description: Gerar imagens, voz e áudio via APIs externas (imagem, TTS, transcrição) com chaves em variáveis de ambiente. Use para capas, ilustrações, narração e legendas.
---

# Imagens, voz e áudio por API

## Regras de ouro
- Chaves **somente** em variáveis de ambiente (ver `.env.example`). Nunca imprima, logue ou commite a chave.
- Escreva um script curto em `scripts/` ou `tools/` para cada fluxo; não cole chamadas soltas no chat.
- Salve saídas em `out/` e registre o prompt/parâmetros usados ao lado do arquivo (`.json`), para reproduzir.

## Imagens
1. Prompt = assunto + estilo + paleta (do `DESIGN.md`) + o que evitar.
2. **Visual check**: abra a imagem, confira texto legível, mãos/rostos, cortes. Gere variações em vez de aceitar a primeira.
3. Respeite licença/uso permitido do provedor; não gere imagens de pessoas reais identificáveis.

## Voz e áudio
1. Roteiro → texto final aprovado → TTS. Faça um trecho de 10 a 15 s antes do áudio inteiro.
2. **Listen-through**: confira tempo, pausas, nomes próprios e números lidos corretamente.
3. Para legendas: transcrição com timestamps, depois revisão manual de nomes e termos técnicos.

## Custos
Antes de rodar em lote, estime o custo (itens × preço) e confirme com o usuário se passar de um limite razoável.

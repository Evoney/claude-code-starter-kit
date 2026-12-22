---
name: video-motion
description: Criar vídeos e animações feitos com código (React/Remotion + ffmpeg), incluindo conferência de quadros-chave. Use quando pedirem vídeo, motion graphics ou animação exportável.
---

# Vídeo & motion

## Stack sugerida
- **Remotion** (cenas como componentes React) para motion graphics e vídeos orientados a dados.
- **ffmpeg** para cortar, juntar, legendar e codificar.

## Fluxo
1. Roteiro curto primeiro: lista de cenas com duração e texto/áudio de cada uma.
2. Uma cena = um componente. Reaproveite tokens do `DESIGN.md` (cores, fontes).
3. **Frame check**: renderize *stills* dos momentos-chave (início, meio, fim de cada cena) e inspecione antes de renderizar o vídeo inteiro. Ex.: `npx remotion still <Comp> out/cena1.png --frame=45`.
4. Renderize final: `npx remotion render <Comp> out/video.mp4`.
5. Codifique com `ffmpeg -c:v libx264 -preset veryfast -crf 20` (qualidade/tempo equilibrados); só use preset lento se o usuário pedir máxima qualidade.
6. Confira duração, resolução e áudio com `ffprobe`.

Nunca use imagens, músicas ou fontes sem licença clara.

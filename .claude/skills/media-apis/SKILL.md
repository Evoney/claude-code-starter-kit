---
name: media-apis
description: Generate images, voice and audio through external APIs (image, TTS, transcription) with keys in environment variables. Use for covers, illustrations, narration and captions.
---

# Images, voice and audio via API

## Golden rules
- Keys **only** in environment variables (see `.env.example`). Never print, log or commit a key.
- Write a short script in `scripts/` or `tools/` for each flow; don't paste loose calls into the chat.
- Save outputs in `out/` and record the prompt/parameters used next to the file (`.json`) so it can be reproduced.

## Images
1. Prompt = subject + style + palette (from `DESIGN.md`) + what to avoid.
2. **Visual check**: open the image and check legible text, hands/faces, crops. Generate variations instead of accepting the first one.
3. Respect the provider's license/permitted use; don't generate images of identifiable real people. Don't clone or imitate a real person's voice without their consent.

## Voice and audio
1. Script → approved final text → TTS. Do a 10 to 15 s sample before the whole audio.
2. **Listen-through**: check timing, pauses, proper names and numbers read correctly.
3. For captions: transcription with timestamps, then manual review of names and technical terms.

## Costs
Before running a batch, estimate the cost (items × price) and confirm with the user if it exceeds a reasonable limit.

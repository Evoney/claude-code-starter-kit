---
name: video-motion
description: Create videos and animations made with code (React/Remotion + ffmpeg), including key-frame checks. Use when asked for a video, motion graphics or an exportable animation.
---

# Video & motion

## Suggested stack
- **Remotion** (scenes as React components) for motion graphics and data-driven videos.
- **ffmpeg** to cut, join, caption and encode.
- Remotion needs a paid license for some companies: check its terms before adopting it at work.

## Flow
1. Short script first: a list of scenes with duration and text/audio for each.
2. One scene = one component. Reuse tokens from `DESIGN.md` (colors, fonts).
3. **Frame check**: render *stills* of the key moments (start, middle, end of each scene) and inspect them before rendering the whole video. E.g. `npx remotion still <Comp> out/scene1.png --frame=45`.
4. Final render: `npx remotion render <Comp> out/video.mp4`.
5. Encode with `ffmpeg -c:v libx264 -preset veryfast -crf 20` (balanced quality/time); only use a slower preset if the user asks for maximum quality.
6. Check duration, resolution and audio with `ffprobe`.

Never use images, music or fonts without a clear license.

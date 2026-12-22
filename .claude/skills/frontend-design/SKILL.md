---
name: frontend-design
description: Build or change screens, pages and UI components following the project's DESIGN.md. Use when building landing pages, apps, dashboards or any interface.
---

# Frontend & design

1. Read `DESIGN.md` (colors, typography, spacing, components). Don't invent new tokens unless necessary. If it still has `TODO`s, take the values from the existing code and say which ones you assumed.
2. Look for existing components before creating a new one. Reuse.
3. Build mobile-first. Mentally test 375px, 768px and 1280px.
4. Accessibility: semantic HTML, visible focus, AA contrast, `alt` on images, touch targets of at least 44px. Respect `prefers-reduced-motion`; text over blur or images still needs 4.5:1.
5. Complete states: loading, empty, error, success, disabled.

## "Made by AI" check
Before delivering, confirm it has NONE of: a generic purple gradient, emojis in place of icons, a grid of identical cards with no hierarchy, placeholder text ("Lorem ipsum", "Feature 1"), heavy shadows on everything.
Typography and spacing should create clear hierarchy: one primary element per section.

## Closing
Run the `visual-review` skill to see the real page at 3 widths. If the project has a Figma MCP, compare against the original frame.

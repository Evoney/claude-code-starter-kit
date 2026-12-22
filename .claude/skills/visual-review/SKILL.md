---
name: visual-review
description: Open the real page in a headless browser, take screenshots at 3 widths and review layout, cut-off text and broken elements. Use after any visual change.
---

# Visual review

Prerequisite: the `playwright` MCP (already configured in `.mcp.json`) and the app running locally. Without the MCP, write a short Playwright script; if no browser can run, say the check was **not done**.

## Steps
1. Start the app (command in `CLAUDE.md`) and note the URL.
2. For each changed page/state, capture screenshots at **375px, 768px and 1280px** wide.
3. Inspect each image looking for:
   - cut-off, overlapping or out-of-container text
   - unexpected horizontal scroll
   - stretched or broken images
   - poor contrast, invisible focus
   - differences from `DESIGN.md` (colors, fonts, spacing)
4. Interact: click the main buttons, open menus/modals, submit a form with invalid data.
5. Check `document.documentElement.scrollWidth` against the viewport width to catch hidden horizontal scroll. Check the browser console: new errors and warnings count as failures.
6. List what is **broken** (with the width where it happens), fix it and re-capture.

## Visual second opinion (optional)
On important pages, send the screenshots to another model (see `codex-review`) to point out what went unnoticed.

Only say "visually OK" after you've looked at the captures at all three sizes.

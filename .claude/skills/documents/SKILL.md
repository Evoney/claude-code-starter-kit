---
name: documents
description: Generate slides (pptx), PDFs and spreadsheets (xlsx) from data or text, and check the rendered result. Use when the request is for a presentation, report or spreadsheet file.
---

# Slides, PDFs and spreadsheets

## Tools
- If Anthropic's official document skills (`pptx`, `pdf`, `xlsx`) are installed, use them first.
- Otherwise: `python-pptx` (slides), `openpyxl` (spreadsheets with formulas), `reportlab` or HTML-to-PDF via Playwright (PDF).
- Conversion/preview: `libreoffice --headless --convert-to pdf file.pptx`.

## Flow
1. Gather the content (data, text) **before** building the file.
2. Generate the file in `out/` (git-ignored unless the user says otherwise).
3. **Layout check**: convert to PDF, rasterize pages with `pdftoppm -png -r 80` and look at every page. Look for cut-off text, overlaps, overflowing tables, inconsistent fonts.
4. Spreadsheets: use real formulas (not pasted values), freeze the header row, format numbers/dates, recalculate (open and convert with LibreOffice; `openpyxl` does not compute formulas) and confirm there are no `#REF!`/`#DIV/0!`. Store untrusted text starting with `=`, `+`, `-` or `@` as text, not as a formula.
5. Report the file path and what each sheet/slide contains.

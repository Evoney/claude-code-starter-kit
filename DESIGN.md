# DESIGN.md

Single source of truth for the visual language. The `frontend-design` skill reads this file before building any screen.
Fill it in with your product's real values (replace the examples).

## Colors
| Token | Value | Use |
|---|---|---|
| `--color-bg` | `#0B0B0F` | page background |
| `--color-surface` | `#15151C` | cards, panels |
| `--color-text` | `#F4F4F6` | primary text |
| `--color-muted` | `#9A9AA8` | secondary text |
| `--color-accent` | `#E8704F` | primary action, links |
| `--color-danger` | `#E5484D` | errors |
| `--color-success` | `#30A46C` | success |

Minimum contrast: 4.5:1 for normal text (WCAG AA).

## Typography
- Headings: TODO (e.g. Inter 700)
- Body: TODO (e.g. Inter 400, 16px / 1.6)
- Code: TODO (e.g. JetBrains Mono)
- Scale: 12 / 14 / 16 / 20 / 24 / 32 / 48

## Spacing and shape
- Spacing scale: 4, 8, 12, 16, 24, 32, 48, 64
- Border radius: 8px (cards), 999px (pills)
- Shadows: subtle; prefer 1px borders over heavy shadows

## Components
List the existing components (Button, Card, Input...) and where they live in the code.
Reuse before creating new ones.

## Tone and content
- Product language: TODO
- Voice: TODO (e.g. direct, no jargon)
- Avoid the "made by AI" look: no generic purple gradients, no emojis as icons, no grids of identical cards.

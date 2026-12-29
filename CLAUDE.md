# CLAUDE.md

House rules. Keep this file **short**: every line here is read in every session.
Fill in the fields marked `TODO` and delete what doesn't apply.

## Project
TODO: one sentence on what this project is and who uses it.

## Commands
- Install: `TODO` (e.g. `pnpm install`)
- Run locally: `TODO`
- Tests: `TODO` (e.g. `pnpm test`); one file: `TODO`
- Lint / format: `TODO`
- Typecheck: `TODO`
- Build: `TODO`

> If the test command can't be detected automatically, put it in `.claude/test-command`
> (one line). The "Stop" hook uses that file.

## Code style
- Follow the style of the neighboring files before inventing a new one.
- Small, focused changes. No refactoring outside the scope of the request.
- Fix the cause, not the symptom. Never weaken a test to make it pass.
- Writing or fixing code: follow the `coding-standards` skill.
- Code identifiers in English; end-user text in the product's language.

## Never touch
- `.env*`, `secrets/`, keys and tokens (keys come from environment variables).
- Generated files (`dist/`, `build/`, hand-edited lockfiles).
- TODO: legacy or frozen folders in your project.

## How to work
1. Large or ambiguous work: enter **plan mode** (Shift+Tab) and wait for approval.
2. Before saying "done": run tests, lint and typecheck (`/verify`). Show the real output.
3. Don't claim success without evidence (test output, screenshot, log).
4. Visual change: run the `visual-review` skill (3 screen widths).
5. Big job (landing page, site, broad refactor): get a second opinion with `codex-review`.
6. When you stop midway, update `HANDOFF.md` (`/handoff`).

## Where things live
- `DESIGN.md`: colors, typography, spacing.
- `docs/`: decisions (`docs/decisions/`), specs and plans.
- `HANDOFF.md`: where the last agent stopped.
- `.claude/skills/`: reusable procedures. `.claude/agents/`: subagents.

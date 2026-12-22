---
name: codex-review
description: Ask another AI (Codex CLI or Gemini CLI) for a second opinion on a diff or plan, fix, and review again until nothing serious is left. Use on big jobs before opening a PR.
---

# Review by another AI

A different model catches mistakes the first one doesn't. Use it before a PR on large changes.

## Code review (diff)
1. Generate the diff: `git diff main...HEAD > /tmp/review.diff` (or `git diff HEAD` for local changes). Use the repo's real base branch if it isn't `main`, and `git add -N .` first so new files show up.
2. Call the reviewer:
   - Codex: `codex exec "Review this diff as a senior reviewer. List bugs, security risks and edge cases. Rate each item: critical / important / minor. Diff at /tmp/review.diff"`
   - Gemini: `gemini -p "<same prompt>"`
3. If no external CLI is installed, use the `reviewer` subagent (clean context) and tell the user it was the same model.

## Plan review (before coding)
Send the plan and ask for: risks, gaps and what it would do differently. Record the answers in `docs/plans/`.

## Verification loop
```
review → fix the critical/important items → review again
         repeat until "nothing serious left" → only then open the PR
```
Limit: 3 rounds. If critical items remain, stop and show the user.

## Cautions
- Don't send secrets or `.env` in the prompt or the diff.
- Treat the reviewer's output as suggestions: verify each finding in the code before applying it.

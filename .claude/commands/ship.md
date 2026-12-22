---
description: Delivery checklist: verify, review with another AI, update handoff and prepare the PR
---

Prepare this branch for delivery:

1. Run `/verify`. Everything must be green.
2. If the change is large, run the `codex-review` skill until "nothing serious left".
3. Update affected docs (README, `docs/decisions/` if a decision was made).
4. Update `HANDOFF.md` (`/handoff`).
5. Show `git status` and `git diff --stat`.
6. Propose a PR title and description (what changed, why, how to test, risks). **Ask** before committing, pushing or opening the PR.

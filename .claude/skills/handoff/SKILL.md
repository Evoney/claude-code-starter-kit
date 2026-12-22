---
name: handoff
description: Update HANDOFF.md with the session state so the next agent (or person) can continue where this one stopped. Use when ending a session or before switching agents.
---

# Handoff

Rewrite `HANDOFF.md` (don't just append) with these sections, short and concrete:

- **Current goal**: one sentence.
- **Done**: what is already finished and verified.
- **In progress / stopped here**: the exact file, function or step. Include the last command run and its result.
- **Next steps**: a numbered list, in order.
- **Decisions and pitfalls**: what was decided and why; what broke and how it was worked around. Important decisions also become a file in `docs/decisions/`.
- **How to verify**: relevant test/lint/build commands.

Rules: no secrets, no pasting huge logs (summarize and point to the file), no promising what wasn't tested. Confirm the facts with `git status` and `git log` before writing, and record the branch and last commit.

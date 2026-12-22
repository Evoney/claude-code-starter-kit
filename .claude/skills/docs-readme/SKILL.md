---
name: docs-readme
description: Write or update a README, onboarding guides and documentation for people new to the project. Use when documenting a repository or feature.
---

# Docs & README

Write for someone who has never seen the project.

## Minimal README
1. What it is and who it's for (2 sentences).
2. Prerequisites and **how to run it in 5 commands or fewer**.
3. How to test.
4. Folder structure (only the essentials).
5. Environment variables (name, purpose, fictional example). Never real values.
6. How to contribute / open a PR.

## Newcomer test
Only document commands you have run or read in the project's files. Never guess a flag or a script name.

After writing, follow the README steps **literally** in a clean folder (or have a subagent with no context do it). Every step that fails or requires guessing becomes a README fix.

## Repo map
If missing, create/update a "Where things live" section pointing to `docs/`, `DESIGN.md` and `CLAUDE.md`.

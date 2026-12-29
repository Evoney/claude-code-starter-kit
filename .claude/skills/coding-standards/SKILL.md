---
name: coding-standards
description: Engineering practices for writing, fixing or refactoring code - scope, design, errors, security, dependencies, tests and commits. Use when implementing a feature, fixing a bug or refactoring in any language.
---

# Coding standards

Defaults for any stack. `CLAUDE.md`, the project's linter and the style of the neighboring code win when they disagree. These are guidelines: if one makes this change worse, skip it and say why.

## 1. Before writing
- Read the code you will change, its callers and its tests. Search for a helper that already does the job.
- State what "done" looks like as something you can run: a test, a command, a screenshot.
- **Bug**: reproduce it first, ideally as a failing test. Fix the cause, not the symptom, then look for the same mistake elsewhere and report what you find.
- **Refactor**: behavior stays the same. If the code has no tests, add ones that pin today's behavior before touching it.

## 2. Design
- Write the simplest code that solves today's problem. No options, layers or abstractions for needs nobody has yet.
- A little duplication is better than the wrong abstraction. Extract when the copies must change together, not because they look alike.
- One function, one job. Prefer early returns to deep nesting, and keep I/O at the edges so the logic can be tested without mocks.
- Names say what a thing is or does, with units when they matter (`timeoutMs`). Comments say **why**; if one explains what the code does, rewrite the code.
- Make invalid states hard to represent: precise types, no `any` or unchecked casts to silence the compiler.
- Delete dead code instead of commenting it out.

## 3. Errors and edge cases
- Never swallow an error. Handle it, or add context and let it go up. An empty `catch` is a bug.
- When a check fails or can't run, deny: access, payment and validation code fails closed.
- Walk through: empty, null, zero, very large, duplicate, out of order, two at once, and the network dying halfway.
- External calls have a timeout. Retry only what is safe to run twice. Release files, locks and connections on the error path too.
- Store and compare times in UTC. Never use floating point for money.

## 4. Security
- Treat all outside input as hostile, and validate it on the server. Use parameterized queries, escape output for where it lands, and never build a shell command from input.
- Check on every request that this user may act on **this** record.
- No secrets or personal data in code, logs, URLs, error messages or test fixtures.
- Use the platform's or a well-known library's crypto and authentication. Never write your own.

## 5. Dependencies
- Prefer the standard library or what is already installed. A new dependency needs a reason, and the user's yes.
- Before adding one, confirm that the exact package name exists in the official registry and is maintained: invented or misspelled names are an attack route. Commit the lockfile.
- Check the docs for the **installed** version instead of trusting memory of the API.

## 6. Tests
- Test behavior through the public interface, not internals. A refactor shouldn't break tests.
- Cover the happy path, the edges from section 3 that can really happen, and every bug you fix.
- See each new test fail without the change. A test that can't fail proves nothing.
- No sleeps, real network, real clock or dependence on test order. Mock only what you don't own.
- Never weaken, skip or delete a test, or special-case its input, just to get green.

## 7. Performance
Measure before optimizing. Fix the obvious up front: a query or request inside a loop, an unbounded list, loading everything to use one item.

## 8. Before "done"
1. Read your own `git diff` line by line. Remove debug prints, leftovers and anything the request didn't need.
2. Keep refactors and formatting out of a behavior change: separate commits, each one working. The message says what changed and why.
3. Run `/verify` and show the output. Say what you didn't test.

## Sources
[Google Engineering Practices](https://google.github.io/eng-practices/review/reviewer/looking-for.html) · [OWASP Top 10:2025](https://top10.owasp.org/2025/0x00_2025-Introduction/) · [Best practices for Claude Code](https://code.claude.com/docs/en/best-practices)

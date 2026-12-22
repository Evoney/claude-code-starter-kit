---
name: backend-data
description: Build or change APIs, jobs, schemas and database migrations. Use for backend work, data modeling and integrations.
---

# Backend & data

For large tasks, delegate to the `backend` subagent (one task, its own context).

## Rules
1. Understand the current schema before proposing changes (read migrations/models; use a database MCP in **read-only** mode if one is configured; see `.mcp.optional.json`).
2. Every schema change is a **versioned migration**, reversible when possible. Never change the database by hand.
3. Validate input at the edge (types, sizes, formats) and check **authorization** on every endpoint: who may act on *this* record, not just who is logged in. Errors return the right HTTP status and a useful message, without leaking internals.
4. New endpoints and jobs ship with tests (happy path plus at least one error case).
5. Queries: avoid N+1, add an index for frequently filtered columns, paginate.
6. Secrets only via environment variables. Never in code, logs or tests.
7. Jobs: idempotent (running twice doesn't duplicate effects) and with retry/backoff.
8. Destructive changes (drop, rename, type change) go in two deploys: add and backfill first, remove after nothing reads the old shape.
9. External calls have a timeout. Never run a migration or script against production without the user's explicit yes.

## Closing
Run tests + typecheck. In the summary, describe: what changed in the schema, how to migrate and how to roll back.

# Claude Code Starter Kit

A drop-in setup for [Claude Code](https://claude.com/claude-code): house rules, safe permissions, hooks, skills, subagents, MCP servers and CI, ready to copy into any project.

> **Note:** the kit's own files (`CLAUDE.md`, skills, agents, hook messages) are written in Portuguese (pt-BR). Translate them to your team's language as needed; the structure works the same.

**Project page:** https://evoney.github.io/claude-code-starter-kit/

Core idea: **the repository is the memory.** Everything the agent needs to know lives in versioned files, so the next session (yours, another dev's, or another agent's) starts where the last one stopped.

## Quick install

```bash
git clone https://github.com/Evoney/claude-code-starter-kit.git
cd claude-code-starter-kit
scripts/install.sh /path/to/your/project --dry-run   # preview what will happen
scripts/install.sh /path/to/your/project
```

The installer **never overwrites** anything. If `CLAUDE.md`, `.claude/settings.json` or `.mcp.json` already exist, it writes a `*.starter.*` copy next to them for you to merge by hand.
Options: `--minimal` (rules, permissions and hooks only), `--force` (overwrite), `--dry-run`.

You can also use GitHub's **Use this template** button (if the repository is marked as a template) and delete what you don't need.

After installing:

1. Edit `CLAUDE.md` (test/build commands, rules, "never touch") and `DESIGN.md`.
2. Open `claude` in the project folder and check `/hooks`, `/permissions` and `/mcp`.
3. For `@claude` on pull requests: run `/install-github-app` and create the `ANTHROPIC_API_KEY` secret.

## What's in the kit

| Layer | Files | Purpose |
|---|---|---|
| House rules | `CLAUDE.md`, `AGENTS.md` | Commands, style, what not to touch. `AGENTS.md` is a copy for other agents. |
| Permissions | `.claude/settings.json` | `allow` read/test/lint, `ask` push/install, `deny` `.env`, `~/.ssh`, `rm -rf`, force-push. |
| Hooks | `.claude/hooks/` | Block dangerous commands, format on edit, run tests before "done", inject `HANDOFF.md` at session start. |
| Skills | `.claude/skills/` | Design, backend, docs, documents, video, research, second-AI review, visual review, media APIs, batch jobs, handoff. |
| Subagents | `.claude/agents/` | `backend`, `researcher`, `reviewer`, `tester`. |
| Commands | `.claude/commands/` | `/verify`, `/ship`, `/handoff`. |
| MCP | `.mcp.json`, `.mcp.optional.json` | Playwright and Context7 by default; Supabase (read-only), GitHub and Figma as optional examples. |
| CI / GitHub | `.github/` | Generic `ci.yml` (Node and Python), `claude.yml` (`@claude` on PRs), PR template. |
| Knowledge | `DESIGN.md`, `docs/`, `HANDOFF.md` | Design tokens, decision records (ADRs), where the last agent stopped. |
| Parallel work | `scripts/new-worktree.sh` | One worktree (folder) per agent/task. |

## How the workflow runs

```
You decide/approve → Claude Code (main agent) plans and splits the work
   → subagents do the heavy lifting
   → hooks block the dangerous stuff and require green tests before "done"
   → (big jobs) another AI reviews → fix → review again
   → PR → CI green → merge
```

- **Plan mode:** Shift+Tab. Claude writes the plan, you approve it before any code.
- **Verification:** `/verify` runs tests/lint/typecheck/build and shows the real output.
- **Shipping:** `/ship` closes the loop (verify, review, docs, handoff, PR) and asks before committing or pushing.
- **Handoff:** `/handoff` updates `HANDOFF.md`; the SessionStart hook shows it in the next session.

## Customization

- **Test command not detected?** Put it in `.claude/test-command` (one line). The `check-done.sh` hook uses that file.
- **Turn off the test gate** for one session: `CLAUDE_SKIP_STOP_CHECK=1 claude`.
- **Personal config:** use `.claude/settings.local.json` and `CLAUDE.local.md` (already git-ignored).
- **More permissions:** adjust `allow`/`ask`/`deny` for your stack (the kit is conservative on purpose).
- **Document skills (pptx/pdf/xlsx):** the `documents` skill uses Anthropic's official document skills when installed (see the `anthropics/skills` repository) and falls back to Python libraries otherwise.
- **Second-AI review:** install the Codex CLI and/or Gemini CLI. Without them, the skill falls back to the `reviewer` subagent.

## Security

- Secrets never enter the context: `.env*` and `~/.ssh` are in `deny`; keys come from environment variables.
- The `block-danger.sh` hook is a **safety net, not a sandbox**. For untrusted code, use a container or VM.
- Database MCPs: prefer `--read-only`. Always review what an `ask` rule prompts before approving.
- Hooks run commands on your machine. Read the scripts before adopting the kit.

## Layout

```
.
├── CLAUDE.md / AGENTS.md
├── DESIGN.md  HANDOFF.md
├── .mcp.json  .mcp.optional.json  .env.example
├── .claude/
│   ├── settings.json
│   ├── hooks/      block-danger · format-lint · check-done · session-context
│   ├── skills/     11 skills
│   ├── agents/     backend · researcher · reviewer · tester
│   └── commands/   verify · ship · handoff
├── .github/        workflows (ci, claude) · pull_request_template.md
├── docs/           decisions/ (ADRs), specs, plans
└── scripts/        install.sh · new-worktree.sh
```

## Contributing

Issues and PRs are welcome. Keep `CLAUDE.md` short and skills focused: every loaded file costs context.

## License

MIT. See [LICENSE](LICENSE).

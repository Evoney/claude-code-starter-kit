# Claude Code Starter Kit

A drop-in setup for [Claude Code](https://claude.com/claude-code): house rules, safe permissions, hooks, skills, subagents, MCP servers and CI, ready to copy into any project.

**Project page:** https://evoney.github.io/claude-code-starter-kit/

Core idea: **the repository is the memory.** Everything the agent needs to know lives in versioned files, so the next session (yours, another dev's, or another agent's) starts where the last one stopped.

## Install

Pick one. Every script method accepts `--dry-run`, `--minimal` and `--force`, and **never overwrites** unless you pass `--force`: existing `CLAUDE.md`, `.claude/settings.json` or `.mcp.json` get a `*.starter.*` copy to merge by hand.

### 1. npx (no clone)

Run inside your project. Needs Node.js and bash (Git Bash or WSL on Windows).

```bash
npx github:Evoney/claude-code-starter-kit --dry-run
npx github:Evoney/claude-code-starter-kit
```

### 2. Shell script (no Node)

Download, read it, then run it inside your project:

```bash
curl -fsSLO https://raw.githubusercontent.com/Evoney/claude-code-starter-kit/main/scripts/remote-install.sh
bash remote-install.sh . --dry-run
bash remote-install.sh .
```

### 3. Claude Code plugin (no files in your repo)

In a Claude Code session:

```
/plugin marketplace add Evoney/claude-code-starter-kit
/plugin install starter-kit@evoney
```

The plugin brings the hooks, skills, subagents, commands and MCP servers. It does **not** bring `CLAUDE.md`, permissions, CI or `DESIGN.md`/`docs/`: use a script method for those. Don't combine both in one project, or the hooks run twice.

### 4. Clone

```bash
git clone https://github.com/Evoney/claude-code-starter-kit.git
claude-code-starter-kit/scripts/install.sh /path/to/your/project
```

### 5. Ask Claude Code

Paste this into a session in your project:

> Clone https://github.com/Evoney/claude-code-starter-kit into a temporary folder, read its hooks, run `scripts/install.sh` here with `--dry-run`, compare with my current setup and install only after I say OK.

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
| Skills | `.claude/skills/` | Coding standards, design, backend, docs, documents, video, research, second-AI review, visual review, media APIs, batch jobs, PR babysitting, pre-merge review, handoff. |
| Subagents | `.claude/agents/` | `backend`, `researcher`, `reviewer`, `tester`. |
| Commands | `.claude/commands/` | `/verify`, `/ship`. (`/handoff` comes from the skill.) |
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
   → PR → CI green → pre-merge review → merge
```

- **Plan mode:** Shift+Tab. Claude writes the plan, you approve it before any code.
- **Coding standards:** the `coding-standards` skill loads when Claude writes, fixes or refactors code: small scope, root-cause fixes, errors, security, dependencies and tests that can fail. The `reviewer` subagent and `/ship` check against it. Your `CLAUDE.md` and linter win when they disagree.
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
│   ├── skills/     14 skills
│   ├── agents/     backend · researcher · reviewer · tester
│   └── commands/   verify · ship
├── .github/        workflows (ci, claude) · pull_request_template.md
├── docs/           decisions/ (ADRs), specs, plans
├── .claude-plugin/ plugin.json · marketplace.json  (plus plugin/hooks.json)
├── bin/  tests/    npx entry point · installer smoke test (npm test)
└── scripts/        install.sh · remote-install.sh · new-worktree.sh
```

## Contributing

Issues and PRs are welcome. Keep `CLAUDE.md` short and skills focused: every loaded file costs context.

## License

MIT. See [LICENSE](LICENSE).

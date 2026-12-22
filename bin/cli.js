#!/usr/bin/env node
// Entry point for `npx github:Evoney/claude-code-starter-kit`: forwards to scripts/install.sh.
const { spawnSync } = require("node:child_process");
const path = require("node:path");

const script = path.join(__dirname, "..", "scripts", "install.sh");
const result = spawnSync("bash", [script, ...process.argv.slice(2)], { stdio: "inherit" });

if (result.error) {
  console.error("Could not run bash. On Windows, use Git Bash or WSL.");
  process.exit(1);
}
process.exit(result.status ?? 1);

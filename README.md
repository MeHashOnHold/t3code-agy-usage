# Antigravity Usage Check for T3 Code

Check your remaining Antigravity quota (`agy -p /usage --output-format json --print-timeout 20s`) with **0 AI tokens** via:

1. **T3 Code Project Action** — one-click button in **Thread details** or **Command Palette** (`Ctrl+K` / `Cmd+K`)
2. **Terminal command** (`agy-usage`) — formatted output with local reset times
3. **Agent Skill** (`/agy-usage`) — automatically adds the Project Action to any newly created T3 Code project

> **Why?** T3 Code PR [#43026](https://github.com/pingdotgg/t3code/pull/43026) removed direct calls to Google's internal `v1internal` quota endpoints to protect accounts from being flagged. Running `/usage` through the official `agy` CLI (`>= 1.1.11`) reads your quota locally without spoofing headers or spending turns (`num_turns: 0`).

---

## Install as a Skill

```bash
npx skills add MeHashOnHold/t3code-agy-usage
```

Or copy `skills/agy-usage/` into `~/.gemini/config/skills/agy-usage/` (and `~/.agents/skills/agy-usage/`).

---

## Or Paste This Prompt Into T3 Code

```text
Set up a zero-token Antigravity usage checker for me using the official `agy` CLI (`agy -p /usage --output-format json --print-timeout 20s`):

1. Create a standalone script in my home directory (e.g. `~/.gemini/bin/agy-usage.ps1` on Windows or `~/.gemini/bin/agy-usage.sh` on macOS/Linux) that runs `agy -p /usage --output-format json --print-timeout 20s` and prints each model group's remaining percentage and local reset time (ignoring `1970-01-01` placeholder dates).
2. Add a shell function/alias (`agy-usage`) to my shell profile (`$PROFILE` on PowerShell, `~/.zshrc` or `~/.bashrc` on macOS/Linux) that runs that script.
3. Add an **Antigravity Usage** Project Action (`id: "agy-usage"`, `runOnWorktreeCreate: false`) to all of my existing T3 Code projects (including "No project") that executes the script directly (using `-NoProfile -ExecutionPolicy Bypass -File` on Windows) so I can check limits from Thread Details or `Ctrl+K` with 0 AI tokens.
4. Create a global `agy-usage` skill in `~/.gemini/config/skills/agy-usage/SKILL.md` (and `~/.agents/skills/agy-usage/SKILL.md`) that can add the **Antigravity Usage** Project Action to any newly created T3 Code project on demand.
```

---

## Included Files

- [`skills/agy-usage/SKILL.md`](skills/agy-usage/SKILL.md) — T3 Code / agent skill definition
- [`scripts/agy-usage.ps1`](scripts/agy-usage.ps1) — Windows PowerShell script
- [`scripts/agy-usage.sh`](scripts/agy-usage.sh) — macOS / Linux shell script

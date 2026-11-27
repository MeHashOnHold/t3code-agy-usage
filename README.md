# Antigravity Usage Check for T3 Code (`agy` Limits Workaround)

A simple, **zero-token** way to check your **Antigravity usage limits and remaining quota** in **T3 Code** (`v0.1.13+` / Nightly) using the official `agy` CLI—without touching internal Google APIs or risking your account.

Works on **Windows, macOS, and Linux** in three ways:
1. **A T3 Code Project Action** — one-click button in **Thread details** or `Ctrl+K` / `Cmd+K`
2. **A terminal command (`agy-usage`)** — prints your remaining % and local reset times for Gemini, Claude, and GPT pools
3. **An Agent Skill (`/agy-usage`)** — drops the Project Action onto any new T3 Code project when you ask

---

## Why is this needed? (a bit of context)

If your **Antigravity quota suddenly vanished from `Usage → Limits`**, **`Thread details`**, or **`/usage-limits`** after updating to **T3 Code v0.1.13** (or Nightly `2026-11-25+`), nothing is broken on your end.

- **What happened:** In PR [`pingdotgg/t3code#43026`](https://github.com/pingdotgg/t3code/pull/43026), T3 Code removed its built-in Antigravity quota check because it was hitting Google's internal `cloudcode-pa.googleapis.com/v1internal` APIs with a spoofed User-Agent—which Google warned could get accounts flagged.
- **How this works instead:** On `agy >= 1.1.11`, running `agy -p /usage --output-format json --print-timeout 20s` asks the **official `agy` CLI** directly. It returns your 5-hour and weekly quota buckets (`gemini-5h`, `gemini-weekly`, `3p-5h`, `3p-weekly`) and spends **0 tokens / 0 turns** (`num_turns: 0`).
- **Temporary fix:** Once Antigravity officially exposes quota info over **ACP (Agent Client Protocol)** and T3 Code brings it back natively, you won't need this workaround anymore.

---

## Install as a Skill

```bash
npx skills add MeHashOnHold/t3code-agy-usage
```

Or drop `skills/agy-usage/` into `~/.gemini/config/skills/agy-usage/` (and `~/.agents/skills/agy-usage/`).

---

## Or Just Paste This Prompt Into T3 Code

Don't want to set it up manually? Paste this into any T3 Code thread and let your agent do it for you:

```text
Set up a zero-token Antigravity usage checker for me using the official `agy` CLI (`agy -p /usage --output-format json --print-timeout 20s`):

1. Create a standalone script in my home directory (e.g. `~/.gemini/bin/agy-usage.ps1` on Windows or `~/.gemini/bin/agy-usage.sh` on macOS/Linux) that runs `agy -p /usage --output-format json --print-timeout 20s` and prints each model group's remaining percentage and local reset time (ignoring `1970-01-01` placeholder dates).
2. Add a shell function/alias (`agy-usage`) to my shell profile (`$PROFILE` on PowerShell, `~/.zshrc` or `~/.bashrc` on macOS/Linux) that runs that script.
3. Add an **Antigravity Usage** Project Action (`id: "agy-usage"`, `runOnWorktreeCreate: false`) to all of my existing T3 Code projects (including "No project") that executes the script directly (using `-NoProfile -ExecutionPolicy Bypass -File` on Windows) so I can check limits from Thread Details or `Ctrl+K` with 0 AI tokens.
4. Create a global `agy-usage` skill in `~/.gemini/config/skills/agy-usage/SKILL.md` (and `~/.agents/skills/agy-usage/SKILL.md`) that can add the **Antigravity Usage** Project Action to any newly created T3 Code project on demand.
```

---

## A couple of things to keep in mind

- **Manual only:** It only runs when you click the button or run `agy-usage`—there's no background polling.
- **Multiple Antigravity accounts in T3 Code:** T3 Code isolates each Antigravity instance in its own profile folder, while `agy` in your terminal uses your default `~/.gemini/antigravity-cli` login. If you juggle multiple accounts in T3 Code, `agy-usage` will check whichever account is signed into your default `agy` CLI (unless you isolate each profile with separate `USERPROFILE`/`HOME` dirs + `AGY_CLI_FORCE_FILE_TOKEN_STORAGE=1`, and `SSH_CONNECTION` on `1.5.x`).

## What's in this repo

- [`skills/agy-usage/SKILL.md`](skills/agy-usage/SKILL.md) — T3 Code / agent skill
- [`scripts/agy-usage.ps1`](scripts/agy-usage.ps1) — Windows PowerShell script
- [`scripts/agy-usage.sh`](scripts/agy-usage.sh) — macOS / Linux shell script

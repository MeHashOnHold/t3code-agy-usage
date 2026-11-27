# Antigravity Usage Check for T3 Code (`agy` Limits Workaround)

A **zero-token** way to check your **Antigravity usage limits and remaining quota** after **T3 Code** (`v0.1.13+` / Nightly) removed its built-in quota display—using the official `agy` CLI instead of Google's internal APIs.

---

## Why is this needed? (a bit of context)

If your **Antigravity quota suddenly vanished from `Usage → Limits`**, **`Thread details`**, or **`/usage-limits`** after updating to **T3 Code v0.1.13** (or Nightly `2026-11-25+`), nothing is broken on your end.

- **What happened:** In PR [`pingdotgg/t3code#43026`](https://github.com/pingdotgg/t3code/pull/43026), T3 Code removed its built-in Antigravity quota check because it was hitting Google's internal `cloudcode-pa.googleapis.com/v1internal` APIs with a spoofed User-Agent—which Google warned could get accounts flagged.
- **How this works instead:** On `agy >= 1.1.11`, `agy -p /usage --output-format json --print-timeout 20s` asks the **official `agy` CLI** directly. It returns your 5-hour and weekly quota buckets (`gemini-5h`, `gemini-weekly`, `3p-5h`, `3p-weekly`) and spends **0 tokens / 0 turns** (`num_turns: 0`).
- **Temporary fix:** Once Antigravity officially exposes quota info over **ACP (Agent Client Protocol)** and T3 Code brings it back natively, you won't need this workaround anymore.

> [!WARNING]
> **Heads up:** Google has stated that wrapping `agy -p /usage` inside a third-party app isn't supported under consumer plans. That's the situation right now, so here's what you can do for now:

---

```text
----------------------------------------------------------------------
Run it yourself in a terminal / one-click Desktop shortcut
  Run `agy-usage` manually in your own cmd/PowerShell/Terminal window
  (or double-click a Desktop shortcut) completely outside T3 Code.
  Safest workaround — you're just running the official CLI yourself.
--------------------------------- OR ---------------------------------
Use the T3 Code Project Action / Skill (gray area)
  Adds a one-click "Antigravity Usage" button in Thread details / Ctrl+K.
  Convenient, but launching `agy -p /usage` from inside a 3rd-party app
  is a gray area. Accounts can get flagged for even touching a 3rd party
  app with a ten feet pole. Use at your own risk.
--------------------------------- OR ---------------------------------
Just suck it up and use the official Antigravity app
  Open the terrible official Antigravity desktop app/IDE (or run
  `/usage` interactively inside `agy` itself) whenever you want to
  check your limits. 100% official, zero risk.
----------------------------------------------------------------------
```

---

## Standalone Terminal Command & One-Click Shortcut (Outside T3 Code)

1. Save [`scripts/agy-usage.ps1`](scripts/agy-usage.ps1) to `~/.gemini/bin/agy-usage.ps1` (Windows) or [`scripts/agy-usage.sh`](scripts/agy-usage.sh) to `~/.gemini/bin/agy-usage.sh` (macOS/Linux, `chmod +x`).
2. **Terminal command:** Add `agy-usage` to your shell profile (`$PROFILE` on PowerShell, `~/.zshrc` or `~/.bashrc` on macOS/Linux).
3. **One-click Desktop shortcut (Windows):**
   Create a Desktop shortcut (or a `Check Antigravity Usage.cmd` file) with:
   ```bat
   powershell -NoExit -NoProfile -ExecutionPolicy Bypass -File "%USERPROFILE%\.gemini\bin\agy-usage.ps1"
   ```
   Double-click it anytime—stays completely outside T3 Code.

---

## T3 Code Project Action & Skill (Gray Area)

```bash
npx skills add MeHashOnHold/t3code-agy-usage
```

Or drop `skills/agy-usage/` into `~/.gemini/config/skills/agy-usage/` (and `~/.agents/skills/agy-usage/`).

### Or Just Paste This Prompt Into T3 Code

*(Tell your agent to skip steps 3 & 4 if you only want the standalone terminal command / Desktop shortcut.)*

```text
Set up a zero-token Antigravity usage checker for me using the official `agy` CLI (`agy -p /usage --output-format json --print-timeout 20s`):

1. Create a standalone script in my home directory (e.g. `~/.gemini/bin/agy-usage.ps1` on Windows or `~/.gemini/bin/agy-usage.sh` on macOS/Linux) that runs `agy -p /usage --output-format json --print-timeout 20s` and prints each model group's remaining percentage and local reset time (ignoring `1970-01-01` placeholder dates).
2. Add a shell function/alias (`agy-usage`) to my shell profile (`$PROFILE` on PowerShell, `~/.zshrc` or `~/.bashrc` on macOS/Linux) that runs that script.
3. (Optional — gray area under Google's consumer ToS) Add an **Antigravity Usage** Project Action (`id: "agy-usage"`, `runOnWorktreeCreate: false`) to all of my existing T3 Code projects (including "No project") that executes the script directly (using `-NoProfile -ExecutionPolicy Bypass -File` on Windows) so I can check limits from Thread Details or `Ctrl+K` with 0 AI tokens.
4. (Optional) Create a global `agy-usage` skill in `~/.gemini/config/skills/agy-usage/SKILL.md` (and `~/.agents/skills/agy-usage/SKILL.md`) that can add the **Antigravity Usage** Project Action to any newly created T3 Code project on demand.
```

---

## What's in this repo

- [`scripts/agy-usage.ps1`](scripts/agy-usage.ps1) — Windows PowerShell script
- [`scripts/agy-usage.sh`](scripts/agy-usage.sh) — macOS / Linux shell script
- [`skills/agy-usage/SKILL.md`](skills/agy-usage/SKILL.md) — T3 Code / agent skill (optional)

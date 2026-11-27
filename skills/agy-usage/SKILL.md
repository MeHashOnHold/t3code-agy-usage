---
name: agy-usage
description: Add the zero-token "Antigravity Usage" Project Action (and optional shell command) to T3 Code projects so you can check Antigravity limits from Thread Details or Ctrl+K.
---

# Antigravity Usage Action Setup

Use this skill when the user wants to add the **Antigravity Usage** Project Action to the current thread's project (or all/newly created projects) so they can check their Antigravity quota with **0 AI tokens**.

## Steps

1. Ensure the standalone script exists on the user's machine:
   - **Windows:** `~/.gemini/bin/agy-usage.ps1` (runs `agy -p /usage --output-format json --print-timeout 20s` and prints remaining % and local reset times).
   - **macOS / Linux:** `~/.gemini/bin/agy-usage.sh` (`chmod +x`).
2. Call `t3_project_list` (and `t3_thread_read` if needed to identify the current project) to inspect the project's existing `scripts` array.
3. If the target project does not already have a script with `id: "agy-usage"`, call `t3_project_update` on that `projectId`, preserving all existing `scripts` and appending:
   - **Windows:** (replace `<USER>` with the user's actual Windows profile path, since PowerShell does not expand `%USERPROFILE%`)
     ```json
     {
       "id": "agy-usage",
       "name": "Antigravity Usage",
       "command": "powershell -NoProfile -ExecutionPolicy Bypass -File \"C:\\Users\\<USER>\\.gemini\\bin\\agy-usage.ps1\"",
       "icon": "debug",
       "runOnWorktreeCreate": false
     }
     ```
   - **macOS / Linux:**
     ```json
     {
       "id": "agy-usage",
       "name": "Antigravity Usage",
       "command": "$HOME/.gemini/bin/agy-usage.sh",
       "icon": "debug",
       "runOnWorktreeCreate": false
     }
     ```
4. Confirm to the user that **Antigravity Usage** is now available in **Thread details** and the **Command Palette** (`Ctrl+K` / `Cmd+K`) for that project and runs with **0 AI tokens**.

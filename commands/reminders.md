---
name: reminders
description: List all active reminders
allowed-tools: Bash(cat *), Read
---

Show all active reminders from the file `${CLAUDE_PLUGIN_ROOT}/data/active-reminders.jsonl`.

If the file is empty or doesn't exist, say "No active reminders."

For each reminder, show:
- The message
- When it's due (convert epoch to human-readable, and show how long from now)

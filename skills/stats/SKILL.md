---
name: stats
description: Show session and productivity statistics. Use when the user asks about their coding stats, session duration, how long they've been at it, or wants an activity overview.
user-invocable: true
allowed-tools: Bash(bash *), Read
argument-hint: "e.g., 'today', 'this week', 'how long have I been going'"
---

# Stats

Show productivity stats for the current session, today, or the week.

Current time: !`date '+%Y-%m-%d %H:%M:%S'`

## Understanding the User

| User says | Scope |
|---|---|
| (no args) / `session` / `how long have I been going` | current session |
| `today` / `how was today` | today |
| `this week` / `weekly` / `how was my week` | this week |
| `am I being productive` | today (with encouragement) |

## Data Sources

Read whatever data files exist — handle missing files gracefully:

1. **Session duration:**
```bash
bash ${CLAUDE_PLUGIN_ROOT}/scripts/session-stats-tracker.sh status
```

2. **Time log:** `${CLAUDE_PLUGIN_ROOT}/data/time-log.jsonl`
3. **Notes:** `${CLAUDE_PLUGIN_ROOT}/data/notes.jsonl`
4. **Reminders:** `${CLAUDE_PLUGIN_ROOT}/data/active-reminders.jsonl`
5. **Bookmarks:** `${CLAUDE_PLUGIN_ROOT}/data/bookmarks.jsonl`

## Output

Present a clean summary. Only show sections with data:

```
Clank Stats — Session
─────────────────────
Session duration:   45 minutes
Tasks tracked:      3 (2h 15m total)
Notes taken:        5
Reminders set:      2
Bookmarks saved:    1
```

For today/weekly, aggregate from time-log.jsonl grouped by date.

## Behavior
- Keep it clean and scannable
- If no data exists yet, say "No activity tracked yet. Use /clank:track, /clank:note, or /clank:remind to get started."
- If the user asks "am I being productive", give a lighthearted response based on the data
- Don't invent data — only report what's in the files

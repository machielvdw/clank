---
name: stats
description: Show session and productivity statistics. Use when the user asks about their coding stats, session duration, or activity.
user-invocable: true
allowed-tools: Bash(bash *), Read
argument-hint: "[session|today|week] — defaults to session"
---

# Stats

Show productivity stats for the current session, today, or the week.

## Data Sources

1. **Session stats:** `${CLAUDE_PLUGIN_ROOT}/data/session-stats.json`
2. **Time log:** `${CLAUDE_PLUGIN_ROOT}/data/time-log.jsonl`
3. **Notes count:** `${CLAUDE_PLUGIN_ROOT}/data/notes.jsonl`
4. **Reminders fired:** `${CLAUDE_PLUGIN_ROOT}/data/active-reminders.jsonl`

## Implementation

```bash
# Session duration
bash ${CLAUDE_PLUGIN_ROOT}/scripts/session-stats-tracker.sh status

# Today's tracked time
grep "$(date '+%Y-%m-%d')" ${CLAUDE_PLUGIN_ROOT}/data/time-log.jsonl 2>/dev/null | wc -l

# Notes today
grep "$(date '+%Y-%m-%d')" ${CLAUDE_PLUGIN_ROOT}/data/notes.jsonl 2>/dev/null | wc -l
```

## Output Format

```
## Clank Stats — Session

⏱  Session duration:  45 minutes
📋 Tasks tracked:     3 (2h 15m total)
📝 Notes taken:       5
🔔 Reminders set:     2

## Today
Total tracked time:   4h 30m
Tasks completed:      6
```

## Behavior
- Show a clean, readable stats dashboard
- If data files don't exist yet, show "No data yet" gracefully
- For weekly view, show a simple day-by-day breakdown

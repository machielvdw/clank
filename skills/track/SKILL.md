---
name: track
description: Track time spent on tasks. Use when the user wants to start/stop a timer, log time, or see a time report.
user-invocable: true
allowed-tools: Bash(bash *), Read, Write
argument-hint: "start <task> | stop | status | report"
---

# Track

Simple time tracking for coding tasks.

## Storage

Time entries stored in: `${CLAUDE_PLUGIN_ROOT}/data/time-log.jsonl`
Active timer stored in: `${CLAUDE_PLUGIN_ROOT}/data/active-timer.json`

## Commands

**Start tracking:**
Save to active-timer.json:
```json
{"task": "working on auth feature", "started": 1705312200, "started_human": "2025-01-15 14:30:00"}
```

**Stop tracking:**
1. Read active-timer.json to get start time
2. Calculate elapsed time
3. Append completed entry to time-log.jsonl:
```json
{"task": "working on auth feature", "started": "2025-01-15 14:30:00", "stopped": "2025-01-15 15:45:00", "duration_mins": 75}
```
4. Clear active-timer.json
5. Announce the duration

**Status:** Show current running timer and elapsed time.

**Report:** Read time-log.jsonl and summarize:
- Today's total time
- Time per task
- Weekly breakdown if enough data

## Behavior
- When starting, confirm the task name and start time
- When stopping, announce duration in a friendly way ("You spent 1h 15m on auth feature")
- Play a sound on stop: `bash ${CLAUDE_PLUGIN_ROOT}/scripts/play-sound.sh Purr`
- If user starts a new task without stopping, auto-stop the previous one first

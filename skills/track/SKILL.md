---
name: track
description: Track time spent on tasks. Use when the user wants to start/stop a timer, log time, check how long they've been working, or see a time report.
user-invocable: true
allowed-tools: Bash(bash *), Read, Write
argument-hint: "e.g., 'start auth feature', 'stop', 'how long have I been working', 'report'"
---

# Track

Simple time tracking for coding tasks.

Current time: !`date '+%Y-%m-%d %H:%M:%S'`

## Understanding the User

| User says | Intent |
|---|---|
| `start auth feature` | start timer for "auth feature" |
| `working on the API refactor` | start timer for "API refactor" |
| `start` | start timer (ask what they're working on, or use "untitled") |
| `stop` / `done` / `finished` | stop current timer |
| `status` / `how long have I been working` / `what am I tracking` | show active timer |
| `report` / `how did I spend my time` / `show my hours` | show time report |
| `today` / `what did I do today` | show today's entries |

If the input doesn't match stop/status/report, treat it as starting a new timer with the text as the task name. Strip filler like "start", "working on", "begin" from the task name.

## Storage

Active timer: `${CLAUDE_PLUGIN_ROOT}/data/active-timer.json`
```json
{"task":"auth feature","started":1705312200,"started_human":"2025-01-15 14:30:00"}
```

Time log: `${CLAUDE_PLUGIN_ROOT}/data/time-log.jsonl`
```json
{"task":"auth feature","started":"2025-01-15 14:30:00","stopped":"2025-01-15 15:45:00","duration_mins":75,"date":"2025-01-15"}
```

## Starting

1. Check if a timer is already running — if so, auto-stop it first and log that entry
2. Write the new timer to active-timer.json
3. Confirm: "Tracking: auth feature (started at 14:30)"

## Stopping

1. Read active-timer.json
2. Calculate elapsed time
3. Append to time-log.jsonl
4. Remove active-timer.json
5. Play a sound: `bash ${CLAUDE_PLUGIN_ROOT}/scripts/play-sound.sh Purr`
6. Announce: "Tracked 1h 15m on auth feature"

Format durations in a human-friendly way:
- Under 1 minute: "45s"
- Under 1 hour: "23m"
- Over 1 hour: "1h 15m"

## Report

Read time-log.jsonl and summarize. Group by date, then by task:
```
## Today — Jan 15
  auth feature        1h 15m
  API refactor          45m
  code review           30m
                     --------
  Total:             2h 30m
```

## Behavior
- Keep confirmations brief and friendly
- If stopping with no active timer, say so
- If starting while already tracking, auto-stop the previous task seamlessly

---
name: remind
description: Set a timed reminder with macOS notification and sound. Use when the user asks to be reminded about something, set a timer, or schedule an alert.
user-invocable: true
allowed-tools: Bash(bash *), Read
argument-hint: "<duration> <message> — e.g., '15m check on build' or '1h lunch break'"
---

# Remind

Set timed reminders that fire macOS native notifications with sound and text-to-speech.

Current time: !`date '+%Y-%m-%d %H:%M:%S'`

## Parsing User Input

Users will speak naturally. Extract two things from $ARGUMENTS:
1. **Duration** — convert to total seconds
2. **Message** — the thing they want to be reminded about

The input can be in any order or phrasing. Examples:

| User says | Duration | Message |
|---|---|---|
| `5m calm down` | 300s | calm down |
| `remind me in 1 hour to check the build` | 3600s | check the build |
| `in 30 seconds save my work` | 30s | save my work |
| `take a break 20 minutes` | 1200s | take a break |
| `1h30m lunch break` | 5400s | lunch break |
| `10 push to prod` | 600s (bare number = minutes) | push to prod |
| `half an hour standup` | 1800s | standup |

Duration keywords to recognize:
- `s`, `sec`, `second(s)` → seconds
- `m`, `min`, `minute(s)` → minutes
- `h`, `hr`, `hour(s)` → hours
- `half an hour` → 1800s
- `quarter of an hour` → 900s
- Compound: `1h30m`, `1 hour and 30 minutes` → 5400s
- Bare number → assume minutes

## Setting a Reminder

```bash
bash ${CLAUDE_PLUGIN_ROOT}/scripts/remind-daemon.sh <seconds> "<message>" [sound]
```

After setting, confirm to the user:
- What the reminder is for
- When it will fire (the time, not just duration)
- That they'll get a notification + voice announcement

## Listing Reminders

When the user says "list", "show", or "reminders":

```bash
bash ${CLAUDE_PLUGIN_ROOT}/scripts/remind-list.sh
```

## Cancelling Reminders

Cancel a specific reminder by ID:
```bash
bash ${CLAUDE_PLUGIN_ROOT}/scripts/remind-cancel.sh <id>
```

Cancel all reminders:
```bash
bash ${CLAUDE_PLUGIN_ROOT}/scripts/remind-cancel.sh all
```

## Available Sounds
Basso, Blow, Bottle, Frog, Funk, Glass, Hero, Morse, Ping, Pop, Purr, Sosumi, Submarine, Tink

Default sound is "Hero". If the user asks for a specific sound or vibe (e.g. "something gentle"), pick an appropriate one.

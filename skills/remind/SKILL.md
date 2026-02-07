---
name: remind
description: Set a timed reminder with macOS notification and sound. Use when the user asks to be reminded about something, set a timer, or schedule an alert.
user-invocable: true
allowed-tools: Bash(bash *remind*), Bash(bash *notify*), Bash(cat *), Bash(grep *), Read
argument-hint: "<duration> <message> — e.g., '15m check on build' or '1h lunch break'"
---

# Remind

Set timed reminders that fire macOS native notifications with sound and text-to-speech.

## Usage

The user will provide a duration and message via $ARGUMENTS. Parse the duration into seconds:
- `30s` = 30 seconds
- `5m` = 5 minutes (300 seconds)
- `1h` = 1 hour (3600 seconds)
- `1h30m` = 1 hour 30 minutes (5400 seconds)

## Commands

**Set a reminder:**
```bash
bash ${CLAUDE_PLUGIN_ROOT}/scripts/remind-daemon.sh <seconds> "<message>" [sound]
```

**List active reminders:**
```bash
cat ${CLAUDE_PLUGIN_ROOT}/data/active-reminders.jsonl 2>/dev/null
```

**Clear all reminders:**
```bash
# Kill background sleep processes and clear the file
pkill -f "remind-daemon" 2>/dev/null
> ${CLAUDE_PLUGIN_ROOT}/data/active-reminders.jsonl
```

## Available Sounds
Basso, Blow, Bottle, Frog, Funk, Glass, Hero, Morse, Ping, Pop, Purr, Sosumi, Submarine, Tink

## Behavior
- Confirm to the user what was set: duration, message, and expected fire time
- If the user says "list" or "show" reminders, show active ones
- If the user says "clear" or "cancel", remove all active reminders
- Default sound is "Hero" for reminders

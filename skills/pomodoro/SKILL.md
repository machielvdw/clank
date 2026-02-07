---
name: pomodoro
description: Start a Pomodoro focus timer with work/break cycles. Use when the user wants to do focused work sessions, pomodoro technique, or deep focus time.
user-invocable: true
allowed-tools: Bash(bash *), Read
argument-hint: "e.g., 'start', '30 min work 10 min break', 'stop'"
---

# Pomodoro

Run Pomodoro work/break cycles with macOS notifications, sounds, and text-to-speech.

Current time: !`date '+%Y-%m-%d %H:%M:%S'`

## Understanding the User

Users will speak naturally. Extract the **intent** and optional **durations**.

| User says | Intent | Work | Break |
|---|---|---|---|
| `start` | start | 25m | 5m |
| `start a pomodoro` | start | 25m | 5m |
| `30 min work 10 min break` | start | 30m | 10m |
| `45 minutes focus` | start | 45m | 5m |
| `short session` | start | 15m | 3m |
| `long session` | start | 50m | 10m |
| `stop` or `cancel` | stop | — | — |
| `status` or `how long left` | status | — | — |

Defaults: 25 minutes work, 5 minutes break.

## Starting a Pomodoro

Write a background script inline and execute it:

```bash
WORK_SECS=$((WORK_MINS * 60))
BREAK_MINS=5
PLUGIN_ROOT="${CLAUDE_PLUGIN_ROOT}"

(
  # Work phase start notification
  bash "$PLUGIN_ROOT/scripts/notify.sh" "Clank Pomodoro" "Focus time! ${WORK_MINS} minutes starting now." "Blow"

  sleep "$WORK_SECS"

  # Break notification + voice + dialog
  bash "$PLUGIN_ROOT/scripts/notify.sh" "Clank Pomodoro" "Break time! Take ${BREAK_MINS} minutes to rest." "Hero"
  osascript -e 'say "Break time. You earned it." using "Samantha"'
  osascript -e "display dialog \"Break time! Take ${BREAK_MINS} minutes to rest.\" buttons {\"OK\"} default button \"OK\" with title \"Clank Pomodoro\""
) &

echo $! > "$PLUGIN_ROOT/data/pomodoro-pid.txt"
```

Save the PID so it can be stopped later.

## Stopping a Pomodoro

```bash
if [ -f "${CLAUDE_PLUGIN_ROOT}/data/pomodoro-pid.txt" ]; then
  kill $(cat "${CLAUDE_PLUGIN_ROOT}/data/pomodoro-pid.txt") 2>/dev/null
  rm "${CLAUDE_PLUGIN_ROOT}/data/pomodoro-pid.txt"
fi
```

## Behavior
- On start, confirm the work/break durations and when the break will happen
- On stop, confirm it was cancelled
- If user starts a new pomodoro while one is running, stop the old one first
- Keep the tone encouraging — "Let's lock in for 25 minutes" etc.

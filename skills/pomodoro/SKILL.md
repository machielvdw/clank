---
name: pomodoro
description: Start a Pomodoro focus timer with work/break cycles. Use when the user wants to do focused work sessions or pomodoro technique.
user-invocable: true
allowed-tools: Bash(bash *), Read
argument-hint: "[work_mins] [break_mins] — defaults to 25/5"
---

# Pomodoro

Run Pomodoro work/break cycles with macOS notifications, sounds, and text-to-speech announcements.

## Usage

Parse $ARGUMENTS for optional custom durations. Defaults: 25 min work, 5 min break.

## Implementation

Start a Pomodoro by running a background process:

```bash
WORK_MINS=${1:-25}
BREAK_MINS=${2:-5}
PLUGIN_ROOT="${CLAUDE_PLUGIN_ROOT}"

(
  # Work phase
  bash "$PLUGIN_ROOT/scripts/notify.sh" "Clank Pomodoro" "Focus time! ${WORK_MINS} minutes of work starting now." "Blow"
  sleep $((WORK_MINS * 60))

  # Break notification
  bash "$PLUGIN_ROOT/scripts/notify.sh" "Clank Pomodoro" "Break time! Take ${BREAK_MINS} minutes to rest." "Hero"
  osascript -e "say \"Break time! You earned it.\" using \"Samantha\""
  osascript -e 'display dialog "Break time! Take a rest." buttons {"Start Next Session", "Done"} default button "Done" with title "Clank Pomodoro"'
) &
```

## Behavior
- Announce the start of each phase with a notification
- At break time, show a dialog box with options to continue or stop
- Tell the user their pomodoro has started and when to expect the break notification

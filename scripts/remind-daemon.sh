#!/bin/bash
# Clank — background reminder daemon
# Usage: remind-daemon.sh <seconds> <message> [sound]
# Spawns a background process that sleeps then fires a notification

SECONDS_DELAY="$1"
MESSAGE="$2"
SOUND="${3:-Hero}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
DATA_DIR="$(dirname "$SCRIPT_DIR")/data"
REMINDER_ID="$$"

# Save reminder to active list
mkdir -p "$DATA_DIR"
echo "{\"id\": ${REMINDER_ID}, \"message\": \"${MESSAGE}\", \"due\": $(( $(date +%s) + SECONDS_DELAY )), \"created\": $(date +%s)}" >> "$DATA_DIR/active-reminders.jsonl"

# Background: sleep, notify, then remove from active list
(
  sleep "$SECONDS_DELAY"
  bash "$SCRIPT_DIR/notify.sh" "Clank Reminder" "$MESSAGE" "$SOUND"
  osascript -e "say \"Reminder: ${MESSAGE}\" using \"Samantha\""
  # Remove this reminder from active list
  if [ -f "$DATA_DIR/active-reminders.jsonl" ]; then
    grep -v "\"id\": ${REMINDER_ID}" "$DATA_DIR/active-reminders.jsonl" > "$DATA_DIR/active-reminders.tmp" && mv "$DATA_DIR/active-reminders.tmp" "$DATA_DIR/active-reminders.jsonl"
  fi
) &

echo "Reminder set (ID: ${REMINDER_ID}). Will fire in ${SECONDS_DELAY}s."

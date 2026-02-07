#!/bin/bash
# Clank — background reminder daemon
# Usage: remind-daemon.sh <seconds> <message> [sound]
# Spawns a background process that sleeps then fires a notification

set -euo pipefail

SECONDS_DELAY="$1"
MESSAGE="$2"
SOUND="${3:-Hero}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
DATA_DIR="$(dirname "$SCRIPT_DIR")/data"

mkdir -p "$DATA_DIR"

# Generate a unique ID from timestamp + random suffix
REMINDER_ID="$(date +%s)$$"

NOW=$(date +%s)
DUE=$((NOW + SECONDS_DELAY))
DUE_HUMAN=$(date -r "$DUE" '+%H:%M:%S')

# Escape message for safe JSON embedding
JSON_MESSAGE=$(printf '%s' "$MESSAGE" | sed 's/\\/\\\\/g; s/"/\\"/g')

# Spawn the background timer
(
  sleep "$SECONDS_DELAY"

  # Fire notification
  bash "$SCRIPT_DIR/notify.sh" "Clank Reminder" "$MESSAGE" "$SOUND"

  # Speak it aloud
  # Escape single quotes for AppleScript
  SAFE_MSG=$(printf '%s' "$MESSAGE" | sed "s/'/\\\\'/g")
  osascript -e "say \"Reminder: ${SAFE_MSG}\" using \"Samantha\""

  # Remove from active list
  if [ -f "$DATA_DIR/active-reminders.jsonl" ]; then
    grep -v "\"id\":\"${REMINDER_ID}\"" "$DATA_DIR/active-reminders.jsonl" > "$DATA_DIR/active-reminders.tmp" 2>/dev/null
    mv "$DATA_DIR/active-reminders.tmp" "$DATA_DIR/active-reminders.jsonl"
  fi
) &

BG_PID=$!

# Save reminder with the actual background PID so we can cancel it
echo "{\"id\":\"${REMINDER_ID}\",\"pid\":${BG_PID},\"message\":\"${JSON_MESSAGE}\",\"due\":${DUE},\"due_human\":\"${DUE_HUMAN}\",\"created\":${NOW},\"sound\":\"${SOUND}\"}" >> "$DATA_DIR/active-reminders.jsonl"

echo "Reminder set (ID: ${REMINDER_ID}, PID: ${BG_PID}). Will fire at ${DUE_HUMAN} (in ${SECONDS_DELAY}s)."

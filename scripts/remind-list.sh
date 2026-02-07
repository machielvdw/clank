#!/bin/bash
# Clank — list active reminders in human-readable format
# Usage: remind-list.sh

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
DATA_DIR="$(dirname "$SCRIPT_DIR")/data"
REMINDERS_FILE="$DATA_DIR/active-reminders.jsonl"

if [ ! -f "$REMINDERS_FILE" ] || [ ! -s "$REMINDERS_FILE" ]; then
  echo "No active reminders."
  exit 0
fi

NOW=$(date +%s)
COUNT=0

while IFS= read -r line; do
  [ -z "$line" ] && continue

  ID=$(echo "$line" | sed -n 's/.*"id":"\([^"]*\)".*/\1/p')
  PID=$(echo "$line" | sed -n 's/.*"pid":\([0-9]*\).*/\1/p')
  MESSAGE=$(echo "$line" | sed -n 's/.*"message":"\([^"]*\)".*/\1/p')
  DUE=$(echo "$line" | sed -n 's/.*"due":\([0-9]*\).*/\1/p')
  DUE_HUMAN=$(echo "$line" | sed -n 's/.*"due_human":"\([^"]*\)".*/\1/p')

  # Check if the background process is still alive
  if ! kill -0 "$PID" 2>/dev/null; then
    STATUS="(expired)"
  else
    REMAINING=$((DUE - NOW))
    if [ "$REMAINING" -le 0 ]; then
      STATUS="(firing now)"
    elif [ "$REMAINING" -lt 60 ]; then
      STATUS="(in ${REMAINING}s)"
    elif [ "$REMAINING" -lt 3600 ]; then
      STATUS="(in $((REMAINING / 60))m)"
    else
      STATUS="(in $((REMAINING / 3600))h $((REMAINING % 3600 / 60))m)"
    fi
  fi

  echo "  ${ID}  |  ${DUE_HUMAN}  |  ${MESSAGE}  ${STATUS}"
  COUNT=$((COUNT + 1))
done < "$REMINDERS_FILE"

echo ""
echo "${COUNT} active reminder(s)."

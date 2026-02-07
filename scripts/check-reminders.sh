#!/bin/bash
# Clank — check for overdue/pending reminders on session start
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
DATA_DIR="$(dirname "$SCRIPT_DIR")/data"
REMINDERS_FILE="$DATA_DIR/active-reminders.jsonl"

if [ ! -f "$REMINDERS_FILE" ] || [ ! -s "$REMINDERS_FILE" ]; then
  exit 0
fi

NOW=$(date +%s)
OVERDUE=0
PENDING=0

while IFS= read -r line; do
  DUE=$(echo "$line" | grep -o '"due": [0-9]*' | grep -o '[0-9]*')
  if [ -n "$DUE" ]; then
    if [ "$DUE" -le "$NOW" ]; then
      OVERDUE=$((OVERDUE + 1))
    else
      PENDING=$((PENDING + 1))
    fi
  fi
done < "$REMINDERS_FILE"

if [ "$OVERDUE" -gt 0 ] || [ "$PENDING" -gt 0 ]; then
  echo "Clank: You have ${OVERDUE} overdue and ${PENDING} pending reminder(s)."
fi

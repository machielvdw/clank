#!/bin/bash
# Clank — cancel a reminder by ID or "all"
# Usage: remind-cancel.sh <id|all>

set -euo pipefail

TARGET="${1:-}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
DATA_DIR="$(dirname "$SCRIPT_DIR")/data"
REMINDERS_FILE="$DATA_DIR/active-reminders.jsonl"

if [ -z "$TARGET" ]; then
  echo "Usage: remind-cancel.sh <id|all>"
  exit 1
fi

if [ ! -f "$REMINDERS_FILE" ] || [ ! -s "$REMINDERS_FILE" ]; then
  echo "No active reminders to cancel."
  exit 0
fi

if [ "$TARGET" = "all" ]; then
  # Kill all background reminder processes
  while IFS= read -r line; do
    [ -z "$line" ] && continue
    PID=$(echo "$line" | sed -n 's/.*"pid":\([0-9]*\).*/\1/p')
    if [ -n "$PID" ] && kill -0 "$PID" 2>/dev/null; then
      kill "$PID" 2>/dev/null || true
    fi
  done < "$REMINDERS_FILE"

  > "$REMINDERS_FILE"
  echo "All reminders cancelled."
else
  # Find and kill the specific reminder
  MATCH=$(grep "\"id\":\"${TARGET}\"" "$REMINDERS_FILE" 2>/dev/null || true)

  if [ -z "$MATCH" ]; then
    echo "No reminder found with ID: ${TARGET}"
    exit 1
  fi

  PID=$(echo "$MATCH" | sed -n 's/.*"pid":\([0-9]*\).*/\1/p')
  MESSAGE=$(echo "$MATCH" | sed -n 's/.*"message":"\([^"]*\)".*/\1/p')

  if [ -n "$PID" ] && kill -0 "$PID" 2>/dev/null; then
    kill "$PID" 2>/dev/null || true
  fi

  grep -v "\"id\":\"${TARGET}\"" "$REMINDERS_FILE" > "$REMINDERS_FILE.tmp" 2>/dev/null || true
  mv "$REMINDERS_FILE.tmp" "$REMINDERS_FILE"

  echo "Cancelled reminder: ${MESSAGE}"
fi

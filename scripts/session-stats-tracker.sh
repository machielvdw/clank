#!/bin/bash
# Clank — lightweight session stats tracker
# Usage: session-stats-tracker.sh [start|stop|status]
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
DATA_DIR="$(dirname "$SCRIPT_DIR")/data"
STATS_FILE="$DATA_DIR/session-stats.json"
ACTION="${1:-status}"

mkdir -p "$DATA_DIR"

case "$ACTION" in
  start)
    echo "{\"session_start\": $(date +%s), \"date\": \"$(date '+%Y-%m-%d %H:%M:%S')\"}" > "$STATS_FILE"
    ;;
  stop)
    if [ -f "$STATS_FILE" ]; then
      START=$(grep -o '"session_start": [0-9]*' "$STATS_FILE" | grep -o '[0-9]*')
      NOW=$(date +%s)
      if [ -n "$START" ]; then
        DURATION=$((NOW - START))
        MINS=$((DURATION / 60))
        echo "Session duration: ${MINS} minutes"
      fi
    fi
    ;;
  status)
    if [ -f "$STATS_FILE" ]; then
      START=$(grep -o '"session_start": [0-9]*' "$STATS_FILE" | grep -o '[0-9]*')
      NOW=$(date +%s)
      if [ -n "$START" ]; then
        DURATION=$((NOW - START))
        MINS=$((DURATION / 60))
        echo "Current session: ${MINS} minutes"
      fi
    else
      echo "No active session."
    fi
    ;;
esac

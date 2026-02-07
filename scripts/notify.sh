#!/bin/bash
# Clank — macOS native notification
# Usage: notify.sh "Title" "Message" [sound]
# Sound names: Basso, Blow, Bottle, Frog, Funk, Glass, Hero, Morse, Ping, Pop, Purr, Sosumi, Submarine, Tink

TITLE="${1:-Clank}"
MESSAGE="${2:-Hey!}"
SOUND="${3:-Glass}"

# Escape for AppleScript (handle quotes and backslashes)
escape_for_applescript() {
  printf '%s' "$1" | sed 's/\\/\\\\/g; s/"/\\"/g'
}

SAFE_TITLE=$(escape_for_applescript "$TITLE")
SAFE_MESSAGE=$(escape_for_applescript "$MESSAGE")

osascript -e "display notification \"${SAFE_MESSAGE}\" with title \"${SAFE_TITLE}\" sound name \"${SOUND}\""

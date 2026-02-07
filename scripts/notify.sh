#!/bin/bash
# Clank — macOS native notification
# Usage: notify.sh "Title" "Message" [sound]
# Sound names: Basso, Blow, Bottle, Frog, Funk, Glass, Hero, Morse, Ping, Pop, Purr, Sosumi, Submarine, Tink

TITLE="${1:-Clank}"
MESSAGE="${2:-Hey!}"
SOUND="${3:-Glass}"

osascript -e "display notification \"${MESSAGE}\" with title \"${TITLE}\" sound name \"${SOUND}\""

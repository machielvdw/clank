#!/bin/bash
# Clank — play a macOS system sound
# Usage: play-sound.sh [sound_name]
# Available: Basso, Blow, Bottle, Frog, Funk, Glass, Hero, Morse, Ping, Pop, Purr, Sosumi, Submarine, Tink

SOUND="${1:-Glass}"
SOUND_PATH="/System/Library/Sounds/${SOUND}.aiff"

if [ -f "$SOUND_PATH" ]; then
  afplay "$SOUND_PATH" &
else
  echo "Sound '${SOUND}' not found. Available sounds:"
  ls /System/Library/Sounds/ | sed 's/.aiff//'
fi

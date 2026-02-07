---
name: say
description: Speak text aloud using macOS text-to-speech. Use when the user wants Claude to say something out loud or announce something.
user-invocable: true
allowed-tools: Bash(osascript *)
argument-hint: "<text to speak> — e.g., 'build complete' or 'tests passing'"
---

# Say

Speak text aloud using macOS native text-to-speech.

## Usage

Speak the text provided in $ARGUMENTS:

```bash
osascript -e 'say "$ARGUMENTS" using "Samantha"'
```

## Available Voices
Common voices: Samantha, Alex, Victoria, Tom, Karen, Daniel, Moira, Tessa

## Behavior
- Default voice is Samantha
- If the user specifies a voice, use that voice
- If the user asks "what voices are available", list them
- Keep spoken text concise — TTS works best with short phrases

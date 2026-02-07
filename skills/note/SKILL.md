---
name: note
description: Save or search quick notes and code snippets. Use when the user wants to jot down a thought, save a snippet, or search their notes.
user-invocable: true
allowed-tools: Bash(bash *), Read, Write, Grep
argument-hint: "<note text> — or 'list', 'search <query>', 'clear'"
---

# Note

Quick persistent notes and snippets stored as a simple JSONL file.

## Storage

Notes are stored in: `${CLAUDE_PLUGIN_ROOT}/data/notes.jsonl`

Each line is a JSON object:
```json
{"timestamp": "2025-01-15 14:30:00", "epoch": 1705312200, "note": "the API rate limits at 100/min", "tags": []}
```

## Commands

**Add a note:**
```bash
echo "{\"timestamp\": \"$(date '+%Y-%m-%d %H:%M:%S')\", \"epoch\": $(date +%s), \"note\": \"$NOTE_TEXT\", \"tags\": []}" >> ${CLAUDE_PLUGIN_ROOT}/data/notes.jsonl
```

**List all notes:** Read the JSONL file and format nicely.

**Search notes:** Grep through the file for matching text.

**Clear notes:** Truncate the file (ask for confirmation first).

## Behavior
- When adding, confirm the note was saved with timestamp
- When listing, format as a readable numbered list with timestamps
- When searching, show matching notes highlighted
- Support tags with `#tag` syntax in the note text

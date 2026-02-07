---
name: note
description: Save or search quick notes and code snippets. Use when the user wants to jot down a thought, save a snippet, or look up something they noted earlier.
user-invocable: true
allowed-tools: Bash(bash *), Read, Write, Grep
argument-hint: "e.g., 'API rate limits at 100/min', 'show my notes', 'search auth'"
---

# Note

Quick persistent notes stored as a simple JSONL file.

Current time: !`date '+%Y-%m-%d %H:%M:%S'`

## Understanding the User

| User says | Intent |
|---|---|
| `API rate limits at 100/min` | save a note |
| `remember that the deploy key is in 1password` | save a note |
| `jot down: need to refactor auth module` | save a note |
| `show my notes` / `list` / `what did I write down` | list notes |
| `search auth` / `find that note about rate limits` | search notes |
| `clear` / `delete all notes` | clear (ask confirmation first) |
| `delete the note about auth` | delete a specific note |

If it's not clearly a list/search/clear command, treat it as a new note to save.

## Storage

Notes file: `${CLAUDE_PLUGIN_ROOT}/data/notes.jsonl`

Each line:
```json
{"timestamp":"2025-01-15 14:30:00","epoch":1705312200,"note":"the API rate limits at 100/min","tags":["api"]}
```

## Saving a Note

Extract any `#hashtags` from the text as tags. Remove filler words like "remember that", "jot down", "note that" from the actual note content.

```bash
mkdir -p "${CLAUDE_PLUGIN_ROOT}/data"
echo '{"timestamp":"TIMESTAMP","epoch":EPOCH,"note":"CLEANED_NOTE","tags":["TAG1"]}' >> "${CLAUDE_PLUGIN_ROOT}/data/notes.jsonl"
```

Escape quotes in the note text for valid JSON.

## Listing Notes

Read the JSONL file and format as a clean numbered list:
```
1. [2025-01-15 14:30] API rate limits at 100/min  #api
2. [2025-01-15 15:00] deploy key is in 1password
```

## Searching Notes

Grep the JSONL file for matching text and format results the same way.

## Behavior
- When saving, confirm briefly: "Noted." or "Got it, saved."
- When listing, show most recent first
- When searching, show only matches
- Strip filler phrases — if the user says "remember that X", save just "X"

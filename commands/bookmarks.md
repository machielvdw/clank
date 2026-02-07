---
name: bookmarks
description: List all session bookmarks
allowed-tools: Read
---

Show all bookmarks from `${CLAUDE_PLUGIN_ROOT}/data/bookmarks.jsonl`.

If the file is empty or doesn't exist, say "No bookmarks yet. Use `/clank:bookmark` to save your place."

Format each bookmark showing:
- Description
- Timestamp
- Git branch and directory

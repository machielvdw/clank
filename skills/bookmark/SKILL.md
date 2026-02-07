---
name: bookmark
description: Save a session bookmark capturing what you're working on, so you can pick up later. Use when the user wants to save their place or context.
user-invocable: true
allowed-tools: Bash(bash *), Bash(git *), Read, Write
argument-hint: "<description> — e.g., 'debugging auth middleware issue'"
---

# Bookmark

Save contextual bookmarks that capture what you're working on so you can resume later.

## Storage

Bookmarks stored in: `${CLAUDE_PLUGIN_ROOT}/data/bookmarks.jsonl`

Each bookmark captures:
```json
{
  "timestamp": "2025-01-15 14:30:00",
  "description": "debugging auth middleware issue",
  "cwd": "/Users/machiel/Projects/myapp",
  "git_branch": "fix/auth-bug",
  "git_status_summary": "3 modified files",
  "recent_files": ["src/auth.py", "tests/test_auth.py"]
}
```

## Gathering Context

```bash
# Current directory
pwd

# Git branch
git branch --show-current 2>/dev/null

# Git status summary
git status --short 2>/dev/null | wc -l | xargs echo "files changed:"

# Recent files (from git)
git diff --name-only HEAD 2>/dev/null
```

## Behavior
- When saving, gather git context automatically and confirm what was saved
- When listing (`/bookmark list`), show bookmarks in reverse chronological order
- Include the git branch and working directory for each bookmark
- This helps users context-switch between tasks and resume where they left off

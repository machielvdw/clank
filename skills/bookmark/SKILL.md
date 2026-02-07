---
name: bookmark
description: Save a session bookmark capturing what you're working on, so you can pick up later. Use when the user wants to save their place, context, or come back to something.
user-invocable: true
allowed-tools: Bash(bash *), Bash(git *), Read, Write
argument-hint: "e.g., 'debugging auth bug', 'save my place', 'show bookmarks'"
---

# Bookmark

Save contextual bookmarks that capture your current working state so you can resume later.

Current time: !`date '+%Y-%m-%d %H:%M:%S'`

## Understanding the User

| User says | Intent |
|---|---|
| `debugging auth middleware issue` | save bookmark with this description |
| `save my place` / `bookmark this` | save bookmark (auto-generate description from git context) |
| `I'm switching tasks, save where I am` | save bookmark |
| `show bookmarks` / `list` / `where was I` | list bookmarks |
| `delete bookmark 3` / `clear bookmarks` | delete |

## Storage

Bookmarks file: `${CLAUDE_PLUGIN_ROOT}/data/bookmarks.jsonl`

Each line:
```json
{"timestamp":"2025-01-15 14:30:00","description":"debugging auth middleware","cwd":"/Users/machiel/Projects/myapp","git_branch":"fix/auth-bug","changed_files":["src/auth.py","tests/test_auth.py"],"file_count":2}
```

## Saving a Bookmark

Automatically gather context — the user shouldn't have to provide this:

```bash
# Current directory
pwd

# Git branch (if in a repo)
git branch --show-current 2>/dev/null

# Changed files
git diff --name-only 2>/dev/null
git diff --name-only --cached 2>/dev/null

# Untracked files
git ls-files --others --exclude-standard 2>/dev/null
```

If the user didn't provide a description, generate one from the git context (e.g., "3 files changed on branch fix/auth-bug").

Write the bookmark as a single JSON line to the JSONL file.

## Listing Bookmarks

Read the file and format as:
```
1. [2025-01-15 14:30] debugging auth middleware
   Branch: fix/auth-bug | Dir: ~/Projects/myapp | 2 files changed

2. [2025-01-15 10:00] setting up CI pipeline
   Branch: feat/ci | Dir: ~/Projects/myapp | 5 files changed
```

Most recent first.

## Behavior
- On save, confirm with a brief summary of what was captured
- Shorten paths for readability (replace home dir with ~)
- If not in a git repo, still save the bookmark with just cwd and description

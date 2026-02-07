---
name: standup
description: Generate a standup summary of recent work based on git history and session data. Use when the user wants a summary of what they worked on.
user-invocable: true
allowed-tools: Bash(git *), Bash(bash *), Read
argument-hint: "[today|yesterday|week] — defaults to today"
---

# Standup

Generate a formatted standup/status update from git activity and time tracking data.

## Data Sources

1. **Git log** (primary):
```bash
# Today's commits
git log --since="midnight" --oneline --author="$(git config user.name)" 2>/dev/null

# Yesterday's commits
git log --since="yesterday.midnight" --until="midnight" --oneline --author="$(git config user.name)" 2>/dev/null
```

2. **Git diff summary:**
```bash
git diff --stat HEAD~5 2>/dev/null
```

3. **Time tracking data** (if available):
Read `${CLAUDE_PLUGIN_ROOT}/data/time-log.jsonl` for today's entries.

4. **Notes** (if available):
Read `${CLAUDE_PLUGIN_ROOT}/data/notes.jsonl` for today's notes.

## Output Format

Generate a clean standup in this format:
```
## Standup — [Date]

**What I worked on:**
- [bullet points from commits and time log]

**Key changes:**
- [summary of files/areas changed]

**Notes:**
- [any notes from today]
```

## Behavior
- Default to "today" if no argument given
- If no git repo is found in cwd, rely on time tracking and notes only
- Keep it concise — this should be copy-pasteable into Slack

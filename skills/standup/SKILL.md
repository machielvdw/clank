---
name: standup
description: Generate a standup summary of recent work based on git history and session data. Use when the user wants a summary of what they worked on, needs to write a standup, or wants to recap their day.
user-invocable: true
allowed-tools: Bash(git *), Bash(bash *), Read
argument-hint: "e.g., 'today', 'yesterday', 'this week', 'what did I do'"
---

# Standup

Generate a formatted standup/status update from git activity and Clank data.

Current time: !`date '+%Y-%m-%d %H:%M:%S'`

## Understanding the User

| User says | Period |
|---|---|
| (no args) / `today` / `what did I do today` | today |
| `yesterday` / `what did I do yesterday` | yesterday |
| `this week` / `weekly` / `recap the week` | this week |
| `write me a standup` / `standup update` | today |
| `what have I been up to` | today |

## Data Sources

Gather from all available sources — don't fail if some are missing:

1. **Git commits:**
```bash
# Today
git log --since="midnight" --oneline --author="$(git config user.name)" 2>/dev/null

# Yesterday
git log --since="yesterday.midnight" --until="midnight" --oneline --author="$(git config user.name)" 2>/dev/null

# This week
git log --since="last monday" --oneline --author="$(git config user.name)" 2>/dev/null
```

2. **Changed files:**
```bash
git diff --stat HEAD~10 2>/dev/null
```

3. **Clank time log** (if exists):
Read `${CLAUDE_PLUGIN_ROOT}/data/time-log.jsonl` and filter by date.

4. **Clank notes** (if exists):
Read `${CLAUDE_PLUGIN_ROOT}/data/notes.jsonl` and filter by date.

## Output Format

Generate something clean and copy-pasteable:

```
## Standup — Monday, Jan 15

**What I worked on:**
- Implemented auth middleware for API routes
- Fixed rate limiting bug in user service
- Reviewed PR #42 for database migration

**Key areas touched:**
- src/auth/ (middleware, token validation)
- tests/

**Time tracked:**
- auth feature: 1h 15m
- code review: 30m

**Notes:**
- API rate limits at 100 req/min
```

## Behavior
- Only include sections that have data — skip empty sections
- Keep it concise and scannable
- If not in a git repo, rely solely on Clank data (time log, notes)
- This should be ready to paste directly into Slack or a team chat

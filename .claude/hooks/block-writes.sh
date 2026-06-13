#!/usr/bin/env bash
# PreToolUse hook used by the db-reader subagent (matcher: Bash).
# Hard guarantee that a "read-only" agent cannot mutate the database.
set -euo pipefail
cmd="${CLAUDE_TOOL_INPUT:-}"
if echo "$cmd" | grep -Eiq '\b(insert|update|delete|drop|truncate|alter|create)\b'; then
  echo "BLOCKED: db-reader is read-only. Mutating SQL is not allowed." >&2
  exit 2
fi
exit 0

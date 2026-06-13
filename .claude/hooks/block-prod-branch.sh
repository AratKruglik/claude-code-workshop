#!/usr/bin/env bash
# PreToolUse hook (matcher: Bash) — refuse mutating git commands on main.
# Returning exit code 2 SHORT-CIRCUITS the loop: the tool is not executed and
# the model receives the rejection message.
set -euo pipefail
branch="$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo unknown)"
cmd="${CLAUDE_TOOL_INPUT:-}"
if [[ "$branch" == "main" || "$branch" == "master" ]]; then
  if echo "$cmd" | grep -Eq 'git (commit|push|merge|reset|rebase)'; then
    echo "BLOCKED: mutating git command on '$branch'. Create a feature branch first." >&2
    exit 2
  fi
fi
exit 0

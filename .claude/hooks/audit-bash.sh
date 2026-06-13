#!/usr/bin/env bash
# PreToolUse hook (matcher: Bash) — audit log of every shell command.
# Hooks run OUTSIDE the context window and execute deterministically.
# Input arrives as JSON on stdin; Claude Code also sets CLAUDE_* env vars.
set -euo pipefail
LOG="${CLAUDE_PROJECT_DIR:-.}/.claude/bash-audit.log"
ts="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
echo "[$ts] session=${CLAUDE_SESSION_ID:-?} tool=${CLAUDE_TOOL_NAME:-Bash} input=${CLAUDE_TOOL_INPUT:-}" >> "$LOG"
exit 0   # exit 0 = allow; exit 2 = block the tool call

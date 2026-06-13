#!/usr/bin/env bash
# PostToolUse hook (matcher: Write|Edit) — auto-format files the agent just wrote.
# This is the deterministic GUARANTEE behind the CLAUDE.md INTENT "keep code formatted".
set -euo pipefail
file="${CLAUDE_TOOL_RESULT_FILE_PATH:-}"
[[ -z "$file" || ! -f "$file" ]] && exit 0
case "$file" in
  *.ts|*.tsx|*.js|*.jsx|*.json|*.css|*.md)
    npx --yes prettier --write "$file" >/dev/null 2>&1 || true ;;
esac
exit 0

#!/usr/bin/env bash
# Stop hook — run the test suite when the agent finishes a turn.
# A Stop hook can block completion (exit 2) up to CLAUDE_CODE_STOP_HOOK_BLOCK_CAP times,
# nudging the agent to fix failures before it stops.
set -euo pipefail
if ! npm run --silent test >/tmp/tf-test.log 2>&1; then
  echo "Tests are failing. Fix them before finishing:" >&2
  tail -n 20 /tmp/tf-test.log >&2
  exit 2
fi
exit 0

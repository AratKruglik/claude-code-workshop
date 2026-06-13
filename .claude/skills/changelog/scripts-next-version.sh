#!/usr/bin/env bash
# Helper for the `changelog` skill: print a suggested next semver from git tags.
set -euo pipefail
last="$(git describe --tags --abbrev=0 2>/dev/null || echo v0.0.0)"
echo "Last release: ${last}"
echo "Suggested next (patch): ${last%.*}.$(( ${last##*.} + 1 ))"

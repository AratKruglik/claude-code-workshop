---
name: changelog
description: Add a well-formatted entry to CHANGELOG.md following Keep a Changelog + Conventional Commits. Use when finishing a feature or fix.
---

# Update the CHANGELOG

1. Determine the change type: Added / Changed / Fixed / Removed / Security.
2. Run `scripts/next-version.sh` (in this skill folder) to suggest the next semver.
3. Prepend the entry under the `## [Unreleased]` section of `CHANGELOG.md`.
4. Keep each entry one line, imperative mood, referencing the PR/ticket.

Example:
```
## [Unreleased]
### Fixed
- Prevent duplicate task creation on double submit (#412)
```

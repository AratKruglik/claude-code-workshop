---
description: Run a detailed code review of recent changes or a specific file
argument-hint: [file or component, optional]
allowed-tools: Read, Glob, Grep, Bash(git diff:*)
model: sonnet
---

Perform a thorough code review for $ARGUMENTS.
If no argument is given, review the current `git diff` instead.

Check for:
1. Bugs and edge cases
2. Adherence to conventions in CLAUDE.md and docs/conventions.md
3. Test coverage
4. Security (injection, secret leakage, authz)

Return a structured report: 🔴 Critical / 🟡 Important / 🟢 Nits.

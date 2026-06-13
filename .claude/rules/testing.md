---
paths: "**/*.test.{ts,tsx}"
---

# Testing Rules (activate on test files only)

- Test names: "should [action] when [condition]".
- Mock external dependencies (DB, network) — never hit real APIs.
- Cover edge cases: empty input, null, boundaries.
- One logical assertion per test where practical.

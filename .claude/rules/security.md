---
paths:
  - packages/api/src/auth/**/*
  - packages/api/src/payments/**/*
---

# Security-Critical Rules (auth + payments only)

- Never log sensitive data (passwords, tokens, card numbers).
- Validate all inputs at function boundaries.
- Parameterized queries only — no string-concatenated SQL.
- Require an explicit authorization check before any data access.

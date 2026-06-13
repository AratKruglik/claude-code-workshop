---
description: Pre-deploy readiness checklist for the API
allowed-tools: Read, Grep, Bash(git status), Bash(git diff:*), Bash(npm run lint), Bash(npm run typecheck), Bash(npm run test:*)
---

Run a pre-deploy readiness check and report PASS/FAIL for each item:

1. Working tree is clean (`git status`).
2. `npm run lint` passes.
3. `npm run typecheck` passes.
4. `npm run test:api` passes.
5. No `console.log` left in `packages/api/src/`.
6. A CHANGELOG entry exists for the latest change.

End with an overall GO / NO-GO recommendation.

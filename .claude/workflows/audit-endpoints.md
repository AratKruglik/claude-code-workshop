---
name: audit-endpoints
description: Audit every API endpoint under packages/api/src/routes for missing auth checks, in parallel, with independent verification.
---

# Saved workflow: audit-endpoints

Saved from `/workflows` (press `s`). Becomes the `/audit-endpoints` command.
Run it with arguments, e.g. `Run /audit-endpoints on routes/tasks.ts and routes/users.ts`.
The script reads them from the global `args` variable.

Plan-as-code (what the orchestration script does):
1. Glob all `packages/api/src/routes/**/*.ts`.
2. For each file, spawn a subagent that checks for an `requireAuth` middleware and
   role checks on every mutating route.
3. Each finding is independently re-verified by a second "adversary" agent that
   tries to disprove it.
4. Converge results into one cited report: file:line → missing check → suggested fix.

Limits: <= 16 parallel agents, <= 1000 agents per run. Intermediate results live in
script variables, not the model context — so hundreds of files don't bloat the window.

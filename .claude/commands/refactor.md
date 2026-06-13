---
description: Large-scale, verified refactor across the codebase (uses a dynamic workflow)
argument-hint: <what to migrate, e.g. "replace deprecated dateUtil calls">
---

Create a workflow to: $ARGUMENTS

Spawn parallel subagents to handle independent files, have each verify its own
change with `npm run lint && npm test`, and converge on a single verified result.
Start with a single directory before expanding to the whole repo.

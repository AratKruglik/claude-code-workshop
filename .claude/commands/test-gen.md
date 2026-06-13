---
description: Generate unit tests for a module or service
argument-hint: <module path or name>
allowed-tools: Read, Glob, Grep, Write, Edit, Bash(npm run test:*)
---

Generate Vitest unit tests for: $ARGUMENTS

Steps:
1. Read the target module and its existing tests (if any).
2. Cover happy paths, edge cases, and error branches.
3. Mock external dependencies (DB, network).
4. Write the tests next to the module as `<name>.test.ts`.
5. Run `npm run test:api` (or the matching suite) and ensure they pass.

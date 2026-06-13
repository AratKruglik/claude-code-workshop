# CLAUDE.md — TaskFlow (root project guidelines)

> This is the **project system prompt**. The Harness loads this file at session start and
> appends its content to the system prompt. Everything here has the highest priority among
> instructions. CLAUDE.md files do NOT override each other — they **stack** down the tree
> (see packages/*/CLAUDE.md).
>
> Keep this file LEAN — universal operational core only. Domain-specific instructions live
> as path-scoped Rules in `.claude/rules/` (same high priority, but loaded only for matching
> files). See `.claude/rules/` for API, React, testing, and security rules.

## What this project is

TaskFlow is a task-management SaaS. A monorepo with three packages:

- `packages/api`    — REST API: Node.js 20 + Express + Prisma + PostgreSQL
- `packages/web`    — frontend: React 19 + Vite + TailwindCSS
- `packages/legacy` — old jQuery code (being decommissioned)

Shared code lives in `packages/shared` (types, validators, utils).

## Development commands

- `npm run dev`        — run api + web locally
- `npm test`           — all unit tests (Vitest)
- `npm run test:api`   — API tests only
- `npm run lint`       — ESLint + Prettier check
- `npm run typecheck`  — tsc --noEmit
- `npm run db:migrate` — apply Prisma migrations

Always verify your work: after code changes run `npm run lint && npm test`.

## Conventions

- React components — `PascalCase`; utilities and hooks — `camelCase`.
- No `any` in TypeScript — use `unknown` + type narrowing.
- Every public module/function — documented with JSDoc.
- API errors — only via `AppError` (see `packages/api/src/errors.ts`).
- Import shared code via the `@shared/*` alias, never relative paths.

## Forbidden

- ❌ Do not commit directly to `main` — pull requests only.
- ❌ Do not add npm dependencies without discussion (agree in the PR).
- ❌ Do not touch files in `packages/legacy/` without explicit permission (fragile code).
- ❌ Never log secrets, tokens, or PII to the console.

## Skills and agents

- For a new API endpoint use the **api-endpoint** skill.
- For database queries follow the **sql-best-practices** skill.
- For CHANGELOG entries use the **changelog** skill.
- Delegate review to the **code-reviewer** subagent, security checks to **security-auditor**.

## Context imports (#import)

#import ./docs/architecture.md
#import ./docs/conventions.md

# CLAUDE.md — packages/api (directory scope)

> This file is loaded ONLY when the agent works inside packages/api. It does not replace
> the root CLAUDE.md — it **adds** to it. Use directory scope for package-specific rules.

## API conventions

- Every route lives in `src/routes/<resource>.ts` and is registered in `src/app.ts`.
- Controllers stay thin; business logic goes into `src/services/`.
- Validate all input with Zod schemas from `@shared/validators`.
- Never run raw SQL — use Prisma. For complex reads see the `sql-best-practices` skill.
- All handlers must be wrapped with `asyncHandler()` for error propagation.

## Testing

- Each route needs a matching `*.test.ts` using `supertest`.
- Run `npm run test:api` before opening a PR.

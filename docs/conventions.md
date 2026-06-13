# Conventions (imported into CLAUDE.md via #import)

## Commits
- Conventional Commits: `feat:`, `fix:`, `chore:`, `refactor:`, `test:`, `docs:`.
- One logical change per commit.

## Branch naming
- `feature/<ticket>-short-desc`, `fix/<ticket>-short-desc`.

## Error handling
- Throw `AppError(code, message, httpStatus)` — never throw raw strings.
- Log with the structured logger (`src/logger.ts`), never `console.log`.

## Pull requests
- Must pass `npm run lint`, `npm run typecheck`, and `npm test`.
- Include a CHANGELOG entry (use the `changelog` skill).

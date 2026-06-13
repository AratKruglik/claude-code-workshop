---
paths: packages/api/**/*.ts
---

# API Rules (high priority ONLY when editing packages/api)

- Validate every request body with a Zod schema from `@shared/validators`.
- Return consistent error shapes via `AppError(code, message, httpStatus)`.
- Keep controllers thin; business logic goes in `src/services/`.
- Wrap all handlers in `asyncHandler()`.
- Log requests with a correlation id; never log secrets or PII.

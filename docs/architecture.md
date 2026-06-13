# Architecture (imported into CLAUDE.md via #import)

TaskFlow follows a layered architecture inside `packages/api`:

```
HTTP request
   ↓
routes/        → thin Express handlers, input validation (Zod)
   ↓
services/      → business logic, transactions
   ↓
repositories/  → Prisma data access (the only layer that touches the DB)
   ↓
PostgreSQL
```

Key decisions:
- The API is stateless; sessions live in Redis, not in process memory.
- All cross-package types are defined once in `packages/shared/types`.
- Background jobs use BullMQ; never block an HTTP handler on heavy work.

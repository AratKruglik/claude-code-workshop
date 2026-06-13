---
paths:
  - packages/web/**/*.tsx
  - packages/web/**/*.ts
---

# React Rules (web package)

- Functional components only; no class components.
- Tailwind utility classes for styling — no inline styles, no CSS modules.
- Data fetching via TanStack Query hooks in `src/api/`.
- Keep components under 150 lines; extract subcomponents past that.

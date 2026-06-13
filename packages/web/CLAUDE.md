# CLAUDE.md — packages/web (directory scope)

> Loaded only when working inside packages/web. Stacks on top of the root CLAUDE.md.

## Web conventions

- Functional components only; no class components.
- Styling via Tailwind utility classes — no inline `style={}` and no CSS modules.
- Data fetching through TanStack Query hooks in `src/api/`.
- Co-locate component tests as `Component.test.tsx` (Testing Library).
- Keep components under 150 lines — extract subcomponents past that.

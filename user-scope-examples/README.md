# user-scope examples (~/.claude)

These files demonstrate the **User / Global scope**. In real life they live in your
home directory at `~/.claude/` and apply to **all** your projects. They are the
WEAKEST settings scope — any project or local setting overrides them.

> The folder here is named `dot-claude/` instead of `.claude/` on purpose: a real
> nested `.claude/` inside this example would be picked up by Claude Code's own
> configuration discovery. Rename it to `.claude/` when you copy it into `~/`.

Mapping:
- `dot-claude/settings.json`        → `~/.claude/settings.json`
- `dot-claude/CLAUDE.md`            → `~/.claude/CLAUDE.md`
- `dot-claude/rules/preferences.md` → `~/.claude/rules/preferences.md` (user-level Rules)
- `dot-claude/commands/standup.md`  → `~/.claude/commands/standup.md`  (becomes /user:standup)
- `dot-claude/agents/explore-notes.md` → `~/.claude/agents/explore-notes.md`

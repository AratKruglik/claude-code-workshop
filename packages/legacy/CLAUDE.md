# CLAUDE.md — packages/legacy (directory scope) ⚠️

> Loaded only inside packages/legacy. This is a deliberate "be careful" directory scope:
> the most specific CLAUDE.md does not "win", it **adds caution** on top of broader rules.

## ⚠️ Danger zone — legacy jQuery code

- Do NOT refactor or "modernize" anything here unless explicitly asked.
- No build step covers this folder — changes ship as-is to production.
- Make the smallest possible edit; never reformat whole files.
- If a change looks risky, stop and ask before editing.

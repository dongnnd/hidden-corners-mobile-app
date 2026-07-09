# Documentation Rules

When editing docs or AI rule files:

- Keep `Again.md` short and high-signal.
- Keep detailed Flutter rules under `docs/rules/flutter/`.
- Keep Cursor, Codex, and Claude adapter files thin; they should point to canonical rules instead of becoming separate standards.
- Use English for project rules.
- If a rule changes behavior for agents, update all relevant entry files:
  - `Again.md`
  - `AGENTS.md`
  - `CLAUDE.md`
  - `.cursor/rules/*.mdc`
  - `.claude/rules/**/*.md`


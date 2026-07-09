# Again.md

This file is the mandatory entry point for Cursor, Codex, and any AI coding agent working inside `hidden-corners-mobile-app/`.

## Read Order

1. Read this file first.
2. Read [AGENT.MD](AGENT.MD) and [ARCHITECTURE.md](ARCHITECTURE.md).
3. Read the rule file that matches the work you are doing:
   - [Senior Principles](docs/rules/flutter/00-senior-principles.md)
   - [Architecture Flow](docs/rules/flutter/01-architecture-flow.md)
   - [Naming Rules](docs/rules/flutter/02-naming-rules.md)
   - [Enums And Models](docs/rules/flutter/03-enums-and-models.md)
   - [Riverpod State](docs/rules/flutter/04-riverpod-state.md)
   - [UI And Widgets](docs/rules/flutter/05-ui-and-widgets.md)
   - [Data Error And API](docs/rules/flutter/06-data-error-api.md)
   - [Testing And Review](docs/rules/flutter/07-testing-review.md)

## Tool Adapters

- Codex loads [AGENTS.md](AGENTS.md), which points back here.
- Claude Code loads [CLAUDE.md](CLAUDE.md) and `.claude/rules/`, which point back here.
- Cursor loads `.cursor/rules/*.mdc`, which point back here.
- Keep this file and `docs/rules/flutter/` as the canonical source of truth.

## Non Negotiable

- Keep the feature-first architecture.
- Widgets must not call APIs, storage, or Firebase directly.
- DTOs must not leak into UI.
- Code names must be clear and aligned with the Hidden Corners domain.
- Run the relevant format, analyze, and test commands before finishing.

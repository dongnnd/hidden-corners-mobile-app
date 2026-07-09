# Hidden Corners Mobile App

Flutter client scaffold for **Hidden Corners**, a cozy premium hidden-object mobile game.

The current app keeps the original clean architecture foundation and auth reference flow, but the visible product direction is now game-first: Home, Chapters, Collection, Profile, and a demo Relax Mode gameplay screen.

## Canonical Project Docs

- `Again.md` for the short AI entry point shared by Cursor, Codex, Claude, and other agents
- `AGENTS.md` for Codex auto-loaded project instructions
- `CLAUDE.md` and `.claude/rules/` for Claude Code auto-loaded project instructions
- `.cursor/rules/*.mdc` for Cursor project rules
- `AGENT.MD` for contributor and AI working rules
- `ARCHITECTURE.md` for the concise architecture contract
- `flutter_architecture.md` for the detailed architecture companion

## Stack

- Flutter `3.44.x` via `fvm`
- Riverpod 3 with generator
- `go_router` typed routes
- `dio` shared API client
- `json_serializable` DTOs
- `shared_preferences` + `flutter_secure_storage`
- official `gen-l10n`
- Firebase bootstrap wiring kept in place, but disabled until real configs are added

## Run

```bash
fvm flutter pub get
fvm dart run build_runner build
fvm flutter run -t lib/main_development.dart
```

## Verify

```bash
fvm flutter analyze
fvm flutter test
```

## Current Flow

- Startup route: `/`
- Login route: `/login`
- Home route: `/home`

Current note:

- login is still a scaffolded demo flow and does not yet call the real backend
- home currently contains demo data for the Hidden Corners game shell

Demo credentials:

- Email: `demo@hiddencorners.game`
- Password: `password123`

## Where To Add New Work

- Shared app setup: `lib/app/`
- Reusable core infrastructure: `lib/core/`
- Features: `lib/features/`
- Shared UI/theme: `lib/shared/`

When building a new feature, keep the existing layering:

- `domain/`
- `data/`
- `application/`
- `presentation/`

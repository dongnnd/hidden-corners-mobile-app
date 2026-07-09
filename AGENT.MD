# AGENT.MD

## Purpose

This file is the operating guide for AI coding agents and new contributors working inside `hidden-corners-mobile-app/`.

It is aligned to the repository state on `2026-07-08`.

If this file and the code disagree, prefer the current code and [ARCHITECTURE.md](ARCHITECTURE.md), then update this file.

---

## What This Project Is

`hidden-corners-mobile-app/` is the Flutter client for the Hidden Corners product.

It owns:

- app bootstrap and flavors
- mobile routing and game screen flow
- client-side state management
- DTO mapping and repositories on the device side
- local persistence and token storage
- theme, reusable widgets, and localization wiring

It does not own backend business logic, admin workflows, or database concerns.

---

## Current Reality On 2026-06-29

The current app is a clean base scaffold plus one auth reference vertical slice and one demo Hidden Corners game shell.

Implemented today:

- startup route `/`
- login route `/login`
- home route `/home` with Home, Chapters, Collection, and Profile tabs
- Riverpod-based auth session state
- a shared `Dio` API client with auth token injection
- secure storage and shared preferences wrappers
- flavor configs for `development`, `staging`, and `production`
- Firebase bootstrap placeholders

Important current limitations:

- `AuthRemoteDataSource` is still a demo stub, not a real backend integration
- demo login only accepts `demo@hiddencorners.game` / `password123`
- the stub waits briefly, validates the demo credentials, then returns a fake session
- the Laravel backend does not yet provide a real login endpoint for this app
- `AppFlavorConfig` currently points at placeholder domain URLs, not the local Laravel server

Do not assume this app is already wired end-to-end to the backend.

---

## Canonical References

Read these first when working in this project:

1. `Again.md`
2. `ARCHITECTURE.md`
3. `flutter_architecture.md`
4. `README.md`
5. the target feature code you are changing

`Again.md` is the short AI entry point. It links to the detailed Flutter senior coding rules under `docs/rules/flutter/`.

If your change affects backend contracts, inspect the backend project docs before changing mobile assumptions.

---

## Where Code Belongs

Use these locations by default:

- `lib/app/` for bootstrap, flavors, global providers, router, and Firebase wiring
- `lib/core/` for low-level technical infrastructure such as network, storage, and shared errors
- `lib/features/<feature>/` for feature-owned behavior
- `lib/shared/` for reusable theme and reusable UI building blocks
- `lib/l10n/` for localization resources
- `lib/gen/` for generated output

Inside a feature, follow the same structure already used in `lib/features/auth/`:

- `application/`
- `data/`
- `domain/`
- `presentation/`

---

## Architecture Rules

- Keep widgets dumb about infrastructure.
- Do not call `Dio`, secure storage, or Firebase directly from widgets.
- Let one Riverpod notifier own a feature's state.
- Prefer `Notifier` or `AsyncNotifier` patterns in new code.
- Do not introduce new `ChangeNotifier` or `StateNotifier` patterns.
- Repositories return domain models, not DTOs.
- DTOs stay inside the data layer.
- Keep shared technical primitives in `app/`, `core/`, or `shared/`.
- Keep product behavior inside the owning feature folder.

---

## Routing And State Guidance

- Routing uses typed `go_router` routes from `lib/app/router/app_routes.dart`.
- `appRouterProvider` redirects between splash, login, and home based on `AuthSessionController`.
- `AuthSessionController` owns the persisted signed-in session state.
- `LoginController` owns the login form state and submission flow.

When adding a new screen, decide first whether it belongs to an existing feature or a new feature folder.

---

## Data And Integration Guidance

- Use the shared `apiClientProvider` for HTTP clients.
- Preserve the auth token interceptor pattern in `lib/core/network/api_client.dart`.
- Use `flutter_secure_storage` for sensitive values like tokens.
- Use `shared_preferences` for low-risk convenience data such as last-used email.
- Convert transport payloads into DTOs first, then map them into domain models.
- If a backend payload changes, update DTOs, mappers, repositories, state, and UI together.

---

## Common Feature Workflow

When adding a mobile feature, use this order unless there is a better reason not to:

1. Define or update domain models and repository contracts.
2. Add DTOs, mappers, and repository implementation changes.
3. Add or update the Riverpod controller or notifier.
4. Build presentation widgets and pages.
5. Regenerate code if `.g.dart` files are affected.
6. Update architecture docs if the ownership or contract changed.

---

## Local Commands

Run from `hidden-corners-mobile-app/`:

```bash
fvm flutter pub get
fvm dart run build_runner build
fvm flutter analyze
fvm flutter test
fvm flutter run -t lib/main_development.dart
```

Use the other entry points when needed:

```bash
fvm flutter run -t lib/main_staging.dart
fvm flutter run -t lib/main_production.dart
```

---

## Local Demo Credentials

Current scaffold credentials:

- email: `demo@hiddencorners.game`
- password: `password123`

These are demo-only values enforced by the stub auth data source.

---

## Cross-Project Contract Reminder

This app will depend on the Hidden Corners backend for real game/auth behavior.

If any of these change, treat the work as cross-project:

- auth payloads
- token lifecycle
- chapter payload shapes
- level payload shapes
- collection item payloads
- daily challenge payloads
- remote config payloads
- notification payloads

Do not change mobile DTOs or assumptions in isolation when the server contract is the real source of change.

---

## Do Not

- Do not put feature logic into `shared/` just because it is reusable once.
- Do not call APIs directly from UI widgets.
- Do not leak DTOs into presentation code.
- Do not assume the current login flow represents the final backend integration.
- Do not bypass the feature-first folder structure with a giant global `providers/` or `pages/` pattern.

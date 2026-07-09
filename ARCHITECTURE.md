# Hidden Corners Mobile App Architecture

## Document Status

This is the canonical architecture summary for `hidden-corners-mobile-app/`.

It reflects the real project state on `2026-07-08`.

Use this file as the fast operational reference. Use `flutter_architecture.md` as the deeper rationale and longer-form design contract.

If implementation and this file disagree, prefer the code and then update this document.

---

## 1. Project Role

`hidden-corners-mobile-app/` is the Flutter client for the Hidden Corners product.

Its job is to provide:

- player-facing hidden-object game UI
- navigation
- client-side state
- device-side persistence
- transport mapping between backend payloads and app models
- flavor and environment setup

It is a separate application from the backend/admin codebase.

---

## 2. Current Implementation Snapshot

The app is currently a base scaffold plus one reference feature flow.

### 2.1 Routes implemented today

- `/` -> splash/startup
- `/login` -> login page
- `/home` -> Hidden Corners game shell with Home, Chapters, Collection, and Profile tabs

### 2.2 Feature surface implemented today

- `auth`
- `home`

The `auth` feature is the reference implementation for how future features should be organized.

### 2.3 Shared app foundations already in place

- app bootstrap
- flavor config for development, staging, and production
- Firebase initialization wrappers and option placeholders
- shared `Dio` client
- secure storage and shared preferences services
- Riverpod generator-based state management
- typed `go_router` routes
- localization generation
- reusable theme and base UI widgets

### 2.4 Important current gap

The app is not yet integrated with real authentication endpoints from the Laravel backend.

Current login behavior is intentionally a stub:

- `AuthRemoteDataSource` checks the hard-coded demo credentials
- it simulates latency with a short delay
- it returns a fake access token and refresh token
- the session is then persisted locally

This makes the app useful as a scaffold and product prototype, but it is not yet the production integration path.

---

## 3. Architectural Style

The mobile app follows a feature-first, Riverpod-first, typed-route-first architecture.

Default data flow:

```text
UI
-> feature controller / notifier
-> repository contract
-> repository implementation
-> data source
-> external system
```

Default model flow:

```text
transport or storage payload
-> DTO
-> mapper
-> domain model
```

Core principles:

- widgets render state and forward intents
- features own their own logic
- repositories hide infrastructure details
- DTOs never become UI-facing models
- shared infrastructure stays centralized

---

## 4. Repository Structure

Key areas inside `lib/`:

```text
lib/
├── app/
├── core/
├── features/
├── gen/
├── l10n/
└── shared/
```

### 4.1 Folder responsibilities

- `app/`: bootstrap, flavors, providers, router, Firebase wiring
- `core/`: low-level technical infrastructure such as API client, storage, and shared error types
- `features/`: feature-owned presentation, state, repositories, DTOs, and models
- `shared/`: reusable theme primitives and reusable UI components
- `l10n/`: localization source and generated localization output
- `gen/`: generated assets and code output

### 4.2 Feature contract

Each feature should follow the same pattern already used in `lib/features/auth/`:

```text
feature/
├── application/
├── data/
├── domain/
└── presentation/
```

Do not move feature behavior into global folders unless it is truly shared infrastructure.

---

## 5. State Management And Routing

### 5.1 Riverpod

The app uses Riverpod 3 with code generation.

Current patterns in the repo:

- `@Riverpod(keepAlive: true)` for long-lived auth session state
- `@riverpod` for feature-scoped controllers such as login form state

Preferred direction for new code:

- `Notifier` for synchronous feature state
- `AsyncNotifier` when async loading is the natural state owner

Avoid introducing new `ChangeNotifier` or `StateNotifier` patterns.

### 5.2 Router

Routing uses typed `go_router` definitions in `lib/app/router/app_routes.dart`.

`appRouterProvider` currently gates navigation like this:

- while auth session is loading, redirect to splash
- when no session exists, redirect to login
- when a session exists, keep splash and login away and redirect to home

This redirect logic is the current reference pattern for app-level auth gating.

---

## 6. Auth Reference Feature

The `auth` feature is the baseline template for future work.

Current pieces:

- `application/auth_session_controller.dart`
- `application/auth_providers.dart`
- `data/data_sources/auth_remote_data_source.dart`
- `data/data_sources/auth_local_data_source.dart`
- `data/dtos/*.dart`
- `data/mappers/auth_session_mapper.dart`
- `data/repositories/auth_repository_impl.dart`
- `domain/models/auth_session.dart`
- `domain/repositories/auth_repository.dart`
- `login/application/login_controller.dart`
- `login/presentation/pages/login_page.dart`
- `login/presentation/widgets/login_form.dart`

Responsibilities:

- remote data source handles transport behavior
- local data source handles persistence
- repository coordinates both sides
- `LoginController` owns form state and submission
- `AuthSessionController` owns the persisted signed-in session

This is the pattern to copy when adding new features such as chapters, gameplay, collection, daily challenge, shop, or profile.

---

## 7. Network, Storage, And Error Handling

### 7.1 Network

`lib/core/network/api_client.dart` provides the shared `Dio` instance.

Current behavior:

- base URL comes from `AppFlavorConfig`
- standard JSON headers are configured globally
- a queued interceptor reads the access token from secure storage
- the interceptor adds `Authorization: Bearer <token>` when available
- logging is enabled only when the flavor allows it and Flutter is in debug mode

### 7.2 Storage

Storage is intentionally split by sensitivity:

- `flutter_secure_storage` for auth session and tokens
- `shared_preferences` for low-risk convenience values

Today, auth persistence stores:

- full serialized auth session
- access token
- refresh token
- last-used email

### 7.3 Errors

Feature and repository code should normalize failures into shared app errors, not leak raw transport exceptions to the UI.

Current auth code already converts:

- unauthorized failures into `AppError.unauthorized`
- `DioException` into `AppError.network`
- unexpected failures into `AppError.unknown`

Preserve that approach as the app grows.

---

## 8. Environment And Bootstrap

Entry points currently available:

- `lib/main_development.dart`
- `lib/main_staging.dart`
- `lib/main_production.dart`

Each entry point bootstraps the app with a matching `AppFlavorConfig`.

### 8.1 Current flavor values

Development:

- app name: `Hidden Corners Dev`
- API base URL: `https://dev.api.hiddencorners.game`
- image base URL: `https://dev.cdn.hiddencorners.game`
- logging: enabled
- Firebase: disabled

Staging:

- app name: `Hidden Corners Staging`
- API base URL: `https://staging.api.hiddencorners.game`
- image base URL: `https://staging.cdn.hiddencorners.game`
- logging: enabled
- Firebase: disabled

Production:

- app name: `Hidden Corners`
- API base URL: `https://api.hiddencorners.game`
- image base URL: `https://cdn.hiddencorners.game`
- logging: disabled
- Firebase: disabled

### 8.2 Important implication

Those URLs are product placeholders right now. They do not automatically point to the local Laravel instance at `http://localhost:18080`.

If local end-to-end integration is needed, the flavor configuration must be updated deliberately.

---

## 9. Backend Integration Status

The backend counterpart is the Hidden Corners backend/admin project.

Current reality across both projects:

- the backend currently exposes `GET /api/v1/health` and authenticated `GET /api/v1/me`
- the mobile app does not call a real backend login endpoint yet
- the mobile auth flow is still simulated locally

This means future integration work must happen on both sides:

1. add real auth and content endpoints in Laravel
2. replace stub transport logic in mobile data sources
3. update DTOs and repository implementations
4. verify environment configuration for local, staging, and production
5. adjust UI state and error handling as real responses arrive

Treat API evolution as cross-project work, not a mobile-only refactor.

---

## 10. Development Rules

- Keep widgets presentation-focused.
- Keep feature state inside the owning notifier or controller.
- Keep repositories as the boundary between feature logic and infrastructure.
- Keep DTOs in the data layer.
- Keep shared infrastructure in `app/`, `core/`, or `shared/`.
- Run code generation whenever annotated providers or serializable models change.
- Update docs when the architecture or integration contract materially changes.

---

## 11. Verification Standard

Run these before treating mobile work as done:

```bash
fvm flutter pub get
fvm dart run build_runner build
fvm flutter analyze
fvm flutter test
```

Use the appropriate flavor entry point when manually verifying runtime behavior.

---

## 12. Non-Goals

This project intentionally avoids:

- a giant global `pages/` architecture
- feature state hidden in unrelated shared providers
- DTOs leaking into UI code
- pretending the current auth stub is the final production integration
- coupling Flutter feature logic directly to Laravel implementation details

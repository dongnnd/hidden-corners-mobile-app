# Hidden Corners Mobile App Architecture

## Document Status

This file is the architecture contract for the `english-quotes-mobile-app` base project.

It is written for:
- developers joining the project later
- AI coding agents working in this repository
- reviewers who need a clear boundary for where code belongs

If there is a conflict between an implementation idea and this document, follow this document unless the team explicitly updates it.

This document is intentionally detailed. The goal is that another engineer or AI can open the repo, read this file, and continue implementation without guessing the architecture.

---

## Product Goal of the Base App

The first deliverable is not a feature-complete app.

The first deliverable is a **clean base app** that:
- already contains app bootstrap, config, environment wiring, Firebase wiring, networking, storage, theming, localization, routing, error handling, and testing conventions
- contains one fully implemented sample flow for learning and copying
- allows future contributors to focus mostly on coding screens and feature logic

The sample flow for the base app is:

```text
auth/login
```

This flow is the reference implementation for future features.

Future contributors should be able to copy the login flow structure and replace only:
- screen UI
- feature state
- repository contract methods
- data source calls
- models and DTOs related to that feature

---

## High-Level Strategy

This project is a **new app built on a new base**, not a direct continuation of `taxi_truck_app`.

We intentionally keep the good infrastructure ideas from the old project:
- centralized bootstrap
- clear environment and flavor setup
- Firebase wiring by environment
- shared `Dio` client with interceptors
- typed app config
- secure storage and local settings wrappers
- code generation for repetitive boilerplate
- abstract repositories as feature boundaries

We intentionally replace the older architectural parts:
- no new `ChangeNotifierProvider`
- no new `StateNotifierProvider`
- no `auto_route` in the new base
- no feature logic inside shared providers
- no large monolithic repositories like the old `UserRepository`
- no presentation tree organized as one giant `pages/` folder

The new base is **feature-first**, **Riverpod-first**, and **typed-route-first**.

---

## Architecture Summary

Use a lightweight MVVM-style architecture with Riverpod:

```text
UI
-> Feature Controller / Notifier
-> Repository Contract
-> Repository Implementation
-> Data Source / Client
-> External System
```

For persisted or remote data:

```text
JSON / platform / storage payload
-> DTO
-> mapper
-> domain/app model
```

This architecture is the default for all new features.

---

## Core Decisions

### 1. The app is feature-first

All product behavior lives under `features/`.

Do not build the app as:
- one giant `pages/` directory
- one giant `providers/` directory
- one giant `repository/` directory

Each feature owns its own:
- presentation
- state
- repository contract
- repository implementation
- data sources
- DTOs
- mappers
- domain models

### 2. The app is small-to-medium, so architecture stays lean

Do not add layers because enterprise templates add them.

In particular:
- no generic use-case layer by default
- no service layer per feature by default
- no extra abstraction around Riverpod just for style

Add a new layer only if the existing structure becomes painful.

### 3. UI is dumb about infrastructure

Widgets must not:
- call APIs directly
- talk to `Dio`
- parse JSON
- read raw Firebase SDKs
- coordinate local and remote sources
- own feature business rules

Widgets should:
- render state
- forward user actions
- react to side-effects

### 4. Riverpod controller is the feature state owner

Each feature has one obvious state owner.

Preferred choices:
- `Notifier` for synchronous feature state
- `AsyncNotifier` for async loading and mutations

Avoid in new code:
- `ChangeNotifier`
- `StateNotifier`

Old code copied from `taxi_truck_app` may temporarily still use older patterns during migration, but the new base must not introduce more of them.

### 5. Repository is the feature boundary

UI and controllers talk to repository contracts, not concrete clients.

Repositories:
- coordinate remote and local data
- hide infrastructure details
- convert technical errors into app errors
- return domain models, never DTOs

### 6. DTOs stay in the data layer

DTOs must not leak into:
- presentation
- application
- domain

Repository outputs are domain models.

### 7. Base infrastructure is centralized, feature logic is not

Shared technical modules belong in `app/`, `core/`, or `shared/`.

Feature behavior stays inside `features/`.

Examples of good shared infrastructure:
- `ApiClient`
- `SecureStorageService`
- `AppFlavorConfig`
- `FirebaseInitializer`
- `AppRouter`
- common widgets
- theme and design tokens

Examples of bad shared infrastructure:
- a generic `UserService` that mixes API, auth, app state, and navigation
- a global provider that becomes the home for unrelated feature state

---

## Technology Baseline

These are the baseline technologies for the first scaffold of the new base app.

As of `2026-06-22`, the scaffold should target:

- Flutter stable `3.44.x`
- Riverpod stack:
  - `flutter_riverpod: ^3.3.2`
  - `hooks_riverpod: ^3.3.2`
  - `riverpod_annotation: ^4.0.3`
  - `riverpod_generator: ^4.0.4`
  - `riverpod_lint: ^3.1.4` is desirable, but should only be enabled when it is stable-compatible with the chosen `freezed` release
- Routing:
  - `go_router: ^17.3.0`
  - `go_router_builder: ^4.3.0`
- Networking:
  - `dio: ^5.9.2`
- Model and state codegen:
  - `json_serializable: ^6.14.0`
  - `json_annotation: ^4.12.0`
- Generated assets:
  - `flutter_gen: ^5.14.1`
  - `flutter_gen_runner`
- Local storage:
  - `shared_preferences: ^2.5.5`
  - `flutter_secure_storage: ^10.3.1`
- Firebase:
  - managed with FlutterFire CLI and pinned to versions compatible with the selected Flutter stable at scaffold time

### Why this stack

- Riverpod 3 gives a modern, testable, explicit state model.
- Go Router is the preferred routing direction for most Flutter apps and handles deep links well.
- Dio remains the right choice for a configurable shared API client with interceptors.
- `json_serializable` keeps DTOs typed without adding unstable generator pressure to the scaffold.
- FlutterGen removes stringly-typed asset references.

### Compatibility note

As of `2026-06-22`, the latest `riverpod_lint` (`3.1.4`) conflicts with the latest stable `freezed` (`3.2.5`) on `analyzer` constraints. The base scaffold should prefer a stable toolchain over forcing a pre-release package into the project.

So for the first scaffold:

- keep `riverpod_generator`
- use `flutter_lints` as the active lint baseline
- use plain immutable Dart classes plus `json_serializable` for DTOs and simple models
- re-evaluate `freezed` and `riverpod_lint` later when the stable compatibility gap closes
- Secure storage and preferences are split correctly by sensitivity.

### Versioning rule

This document fixes the initial scaffold direction.

It does **not** mean versions should stay frozen forever.

When upgrading dependencies:
- keep the same architectural role unless the team agrees otherwise
- verify package compatibility with current Flutter stable
- prefer stable releases over prerelease releases

---

## What We Keep From `taxi_truck_app`

These ideas from the old project are worth preserving:

### Bootstrap pattern

Keep a centralized startup flow that:
- ensures Flutter bindings are ready
- loads environment config
- initializes Firebase
- initializes local settings and storage
- applies `ProviderScope` overrides if needed
- starts the root app

### Flavor and environment setup

Keep explicit per-environment entrypoints such as:
- `main_development.dart`
- `main_staging.dart`
- `main_production.dart`

Keep typed flavor config rather than scattering URLs and booleans across the app.

### Firebase by environment

Keep separate Firebase config per environment.

The old project already demonstrates the right operational idea:
- environment-specific app entrypoints
- environment-specific Firebase options
- environment-specific native Firebase files

This must remain in the new base.

### Shared API client

Keep one shared `Dio` setup with:
- base URL
- timeouts
- auth token attachment
- logging in development
- common headers
- standard error mapping hooks

### Abstract repositories

Keep the idea that repositories are contracts and implementations are separate.

### Code generation

Keep code generation where it meaningfully reduces boilerplate:
- state models
- DTO serialization
- generated route helpers
- generated assets

---

## What We Do Not Carry Over From `taxi_truck_app`

The new base must not copy these patterns forward:

- feature state built with `ChangeNotifierProvider`
- feature state built with `StateNotifierProvider`
- `auto_route` as the routing system
- a single giant repository containing unrelated auth, profile, notification, schedule, and booking concerns
- a flat `lib/pages/` structure for the whole app
- direct dependency from repositories or SDK wrappers to navigation logic
- legacy `SharedPreferences.getInstance()` usage as the default for new code

---

## Directory Structure

The target structure is:

```text
lib/
  app/
    bootstrap/
    config/
    firebase/
    router/
  core/
    errors/
    network/
    result/
    storage/
    utils/
  shared/
    assets/
    l10n/
    theme/
    ui/
  features/
    auth/
      login/
        application/
        data/
          data_sources/
          dtos/
          mappers/
          repositories/
        domain/
          models/
          repositories/
        presentation/
          pages/
          widgets/
```

This is the standard structure for the base app.

If a feature is tiny, reduce file count, but do not break the layer boundaries.

---

## Folder Responsibilities

## `app/`

This folder owns app-level orchestration only.

Use it for:
- startup code
- root app widget
- flavor selection
- environment config
- Firebase init
- route configuration
- app-level provider composition

Do not place feature logic here.

Suggested internal structure:

```text
app/
  bootstrap/
    app.dart
    app_bootstrap.dart
  config/
    app_flavor.dart
    app_flavor_config.dart
  firebase/
    firebase_initializer.dart
    firebase_options_development.dart
    firebase_options_staging.dart
    firebase_options_production.dart
  router/
    app_router.dart
    app_routes.dart
```

## `core/`

Use `core/` for app-wide technical primitives with no feature meaning.

Examples:
- `AppError`
- `ApiClient`
- `NetworkExceptionMapper`
- `SecureStorageService`
- `Result`
- shared validators with no feature semantics
- simple utility types

`core/` must not become a dumping ground.

If something has product meaning, it probably belongs in `features/`.

## `shared/`

Use `shared/` for reusable UI and cross-feature presentation helpers.

Examples:
- theme
- spacing
- reusable buttons and form fields
- generated assets access
- app localization wiring
- common UI extensions

Do not place feature state or business logic here.

## `features/`

All product features belong here.

Every feature follows the same boundaries:
- `presentation/`
- `application/`
- `domain/`
- `data/`

---

## Layer Rules

## `presentation/`

Contains:
- pages
- feature-owned widgets
- dialogs, sheets, and small UI helpers owned by the feature

Responsibilities:
- render controller state
- send user actions to the controller
- trigger side-effects through listeners

Allowed dependencies:
- Flutter UI
- generated localization and assets
- the feature's `application/`
- the feature's domain models when rendering

Must not:
- call `Dio`
- parse JSON
- access secure storage directly
- contain feature business rules

Default interaction:

```text
Widget -> Controller method
```

## `application/`

Contains:
- `Notifier` and `AsyncNotifier`
- state classes
- feature provider declarations

Responsibilities:
- own feature state
- coordinate user actions
- call repository contracts
- map domain outcomes into UI state
- decide when to show loading, success, empty, and error states

Must not:
- parse raw JSON
- depend on `Dio`
- know HTTP details
- know Firebase SDK details
- depend on widget lifecycle APIs

## `domain/`

Keep `domain/` intentionally light.

Contains:
- domain models used by the feature
- abstract repository contracts

Do not create deep enterprise-style domain machinery unless complexity clearly demands it.

## `data/`

Contains:
- DTOs
- mappers
- local and remote data sources
- repository implementations

Responsibilities:
- call APIs
- call storage
- call SDK wrappers
- convert payloads into domain models
- map technical failures to `AppError`

Must not:
- navigate
- own UI state
- show dialogs
- know widget concerns

---

## Naming Conventions

Use names that explain architectural role.

Good examples:
- `LoginPage`
- `LoginForm`
- `LoginController`
- `LoginState`
- `AuthRepository`
- `AuthRepositoryImpl`
- `AuthRemoteDataSource`
- `LoginRequestDto`
- `AuthSessionMapper`

Avoid vague names such as:
- `Manager`
- `Handler`
- `Helper`
- `Util` for feature code
- `CommonRepository`

For shared widgets, prefer descriptive names:
- `PrimaryButton`
- `AppTextField`
- `AppScaffold`

---

## State Management Rules

## Use Riverpod 3 by default

Use:
- `Provider` for pure dependencies
- generated `@riverpod` providers for dependencies and controllers
- `Notifier` for synchronous state
- `AsyncNotifier` for async loading and async mutations

Avoid in new code:
- `ChangeNotifierProvider`
- `StateNotifierProvider`

## Controller ownership

Each screen or feature flow should have one clear owner.

Examples:
- `LoginController`
- `QuotesFeedController`
- `FavoriteQuotesController`

Do not split one small screen into many small global providers unless the complexity truly requires it.

## State shape

State should be:
- immutable
- explicit
- serializable where useful
- easy to inspect in tests

Use plain immutable Dart classes by default for:
- UI state classes
- small domain models
- DTOs that already use `json_serializable`

Only introduce `freezed` later if the team truly needs unions or very heavy `copyWith` generation and the stable dependency graph supports it cleanly.

Use `AsyncValue` directly when the screen is simple.

Use a dedicated immutable state object when the screen has:
- form state
- validation state
- submit state
- one-time UI effects or status flags
- multiple coordinated async actions

---

## Routing Rules

The new base uses `go_router` with typed routes via `go_router_builder`.

### Why

We want:
- deep-link-friendly routing
- explicit path parameters
- query parameter support
- shell navigation support later
- compile-time route helper generation

### Routing ownership

`app/router/` is the composition root for navigation.

It owns:
- the root `GoRouter`
- redirect logic
- route tree composition
- route observers if needed

Feature pages live in `features/.../presentation/pages/`.

Typed route classes may live either:
- under `app/router/` for very small apps
- near the feature that owns the page if the route count grows

For the base app, prefer a centralized router composition so new contributors have one obvious place to register screens.

### Navigation side-effects

Navigation should be triggered from:
- page event handlers
- `ref.listen` / listener-based presentation logic
- explicit route helpers

Navigation must not happen from:
- repositories
- data sources
- shared SDK wrappers

---

## App Bootstrap Rules

The app must have one startup pipeline.

Startup should do the following in order:

1. `WidgetsFlutterBinding.ensureInitialized()`
2. load selected flavor config
3. initialize Firebase if enabled for that flavor
4. initialize secure storage and local preferences services
5. initialize package info and device info if required
6. build root provider overrides if needed
7. run the app inside `ProviderScope`

The root app should remain thin:
- create `MaterialApp.router`
- apply theme
- apply localization delegates
- apply router config

Do not move feature logic into bootstrap.

---

## Environment and Flavor Rules

Environment handling is mandatory in the base app.

### Required environments

Support these flavors from day one:
- `development`
- `staging`
- `production`

### Required structure

Use:
- `main_development.dart`
- `main_staging.dart`
- `main_production.dart`

Use a typed config object, for example:

```dart
class AppFlavorConfig {
  const AppFlavorConfig({
    required this.flavor,
    required this.appName,
    required this.apiBaseUrl,
    required this.imageBaseUrl,
    required this.enableLogging,
    required this.enableFirebase,
  });
}
```

### What belongs in flavor config

Include values such as:
- app display name
- API base URL
- image base URL
- deep link host if any
- logging enabled flag
- Firebase enabled flag
- feature flags only if they are truly environment-specific

Do not scatter these as raw strings or booleans across the app.

---

## Firebase Rules

Firebase is part of the base infrastructure and should be wired from the start.

### Initialization

Initialize Firebase in the app bootstrap layer only.

Feature code must not call `Firebase.initializeApp()` directly.

### Environment support

Firebase config must remain flavor-aware:
- environment-specific native config files
- environment-specific generated `firebase_options_*.dart`
- environment-specific entrypoints

### Ownership

Shared Firebase setup belongs in `app/firebase/`.

Feature code may consume Firebase capabilities only through:
- a feature repository
- a feature data source
- or a shared technical wrapper when appropriate

### Notifications

If push notifications are enabled later, keep the setup centralized like the old project:
- permission request strategy
- token registration
- foreground/background handling
- local notification bridge

This logic belongs to infrastructure, not to arbitrary screens.

---

## Networking Rules

The base app uses `Dio`.

### Shared API client

There must be one shared `Dio` factory or shared API client setup in `core/network/`.

This shared setup owns:
- base URL
- default headers
- timeouts
- request/response logging in development
- auth token injection
- retry or refresh integration if added later
- common error translation hooks

### Data source responsibilities

Remote data sources own:
- making requests
- request parameter mapping
- DTO parsing

They do not own:
- feature flow decisions
- navigation
- UI state

### Repository responsibilities

Repositories decide:
- whether data comes from remote, local, or both
- how DTOs become domain models
- how technical failures become app-level failures

### Logging

Keep development logging similar in spirit to the old project:
- useful request log
- useful response log
- safe enough not to leak secrets in production

Production logging must be more conservative than development logging.

---

## Storage Rules

Split storage by sensitivity.

### `flutter_secure_storage`

Use for:
- auth token
- refresh token
- secret session values
- other sensitive credentials

Never store sensitive auth data in shared preferences.

### `shared_preferences`

Use for:
- onboarding completed flag
- selected theme mode
- locale preference
- small non-sensitive UI settings

For new code, prefer:
- `SharedPreferencesAsync`
- or `SharedPreferencesWithCache`

Do not default to the legacy synchronous API for new infrastructure.

### Local database

Do not add SQLite, Drift, Isar, or similar to the base unless a real feature requires it.

The base app should stay lean.

---

## Error Handling Rules

We keep the old project's strong idea of typed app-level errors, but modernize how they are used.

### Error model

Create a shared typed error model in `core/errors/`.

Suggested categories:
- `network`
- `unauthorized`
- `forbidden`
- `validation`
- `server`
- `storage`
- `firebase`
- `cancelled`
- `unknown`

This can be implemented as:
- a sealed class
- an optional `freezed` union when the stable toolchain supports it
- or a strongly typed class hierarchy

### Layer responsibilities

Data source:
- catches raw SDK exceptions only when needed
- converts low-level exceptions into technical failures or rethrows mapped errors

Repository:
- maps technical failures into `AppError`
- ensures upper layers do not see `DioException`, `FirebaseException`, or raw platform exceptions directly

Controller:
- converts repository outcomes into UI state
- decides how errors appear in the feature state

UI:
- renders human-friendly error states
- shows snackbars, banners, dialogs, or inline form messages

### Rule

Never show raw exception strings in the UI.

---

## Result Handling Rule

The project may have a shared `Result<T>` type in `core/result/`, especially if that improves testing or command-style actions.

However, the default controller experience should still feel natural with Riverpod:
- simple async loading can use `AsyncValue.guard`
- form and submit flows can use a dedicated immutable state model

Do not create both a complicated `Result` system and a complicated state system for the same simple screen.

Choose the simpler shape that stays explicit.

---

## Localization Rules

Localization is part of the base app.

The base app should use Flutter's official localization stack:
- `flutter_localizations`
- generated localization files via `gen-l10n`

### Why this choice

For the base app, this keeps localization:
- official
- familiar to most Flutter developers
- easy for AI and humans to recognize
- dependency-light compared with older custom localization flows

### Required behavior

The root `MaterialApp.router` must wire:
- supported locales
- localization delegates
- current locale source if user selection is supported

### Ownership

Localization setup belongs in:
- `shared/l10n/`
- or `app/bootstrap/` if the setup is very small

Do not place localization bootstrapping inside feature folders.

---

## Theme and Shared UI Rules

The base app must already provide:
- app theme
- design tokens
- basic shared widgets
- generated asset access

Keep the good part of the old project:
- centralized theme and UI styling decisions

But modernize the organization:
- theme code goes in `shared/theme/`
- reusable widgets go in `shared/ui/`
- generated assets stay clearly separated

Shared UI should include only broadly reusable building blocks, such as:
- `AppScaffold`
- `PrimaryButton`
- `SecondaryButton`
- `AppTextField`
- `AppLoadingIndicator`
- `AppErrorView`

Do not move feature-specific widgets here too early.

---

## Hooks Rule

`flutter_hooks` is allowed, but not required.

Use hooks only for widget-local concerns such as:
- `TextEditingController`
- `FocusNode`
- `AnimationController`
- simple ephemeral local UI state

Do not use hooks for:
- feature business logic
- repository orchestration
- replacing controller state

Preferred widget types:
- `ConsumerWidget` when hooks are not needed
- `HookConsumerWidget` when hooks help with local widget concerns

Do not introduce `HookConsumerWidget` by default if a plain `ConsumerWidget` is enough.

---

## Code Generation Rules

Use code generation where it removes repetitive work and improves safety.

### Use codegen for

- Riverpod providers and controllers
- JSON DTO serialization
- typed route helpers
- generated assets

### Do not use codegen for

- trivial constants
- tiny helper classes
- abstractions that exist only to look "advanced"

### Build commands

The project scaffold should support:

```bash
dart run build_runner build --delete-conflicting-outputs
```

and optionally:

```bash
dart run build_runner watch --delete-conflicting-outputs
```

---

## Testing Rules

Testing is part of the base architecture, not an afterthought.

### Minimum expectations

Write:
- unit tests for controllers
- unit tests for repositories
- widget tests for sample screens

The login sample flow must include tests because it serves as the reference implementation.

### What to test

Controller tests:
- input validation
- loading transitions
- success transitions
- error transitions

Repository tests:
- mapping DTO to domain model
- local and remote coordination
- error mapping

Widget tests:
- loading rendering
- validation rendering
- submit behavior
- navigation side-effects when relevant

### Dependency strategy

Use:
- repository fakes for controller tests
- provider overrides for widget tests

This is one reason repositories must remain abstract contracts.

---

## Sample Flow Contract: `auth/login`

The base app must ship with one complete sample flow:

```text
auth/login
```

Its job is to teach the architecture.

### Important rule

The sample login flow is a **reference implementation**, not necessarily the final production auth design.

By default, the sample login flow may use a fake or mock backend implementation, but it must still use the full architecture:
- page
- controller
- repository contract
- repository implementation
- remote/local data source boundary
- error handling
- route registration
- tests

That way future contributors learn the architecture without needing a live backend.

### Login flow goals

The sample flow should demonstrate:
- form input handling
- validation
- submit loading state
- success and error state transitions
- repository call
- local token/session persistence shape
- navigation after success
- test coverage pattern

### Login flow suggested structure

```text
features/
  auth/
    login/
      application/
        login_controller.dart
        login_state.dart
      data/
        data_sources/
          auth_local_data_source.dart
          auth_remote_data_source.dart
        dtos/
          login_request_dto.dart
          login_response_dto.dart
        mappers/
          auth_session_mapper.dart
        repositories/
          auth_repository_impl.dart
      domain/
        models/
          auth_session.dart
        repositories/
          auth_repository.dart
      presentation/
        pages/
          login_page.dart
        widgets/
          login_form.dart
```

### Login behavior contract

The login controller should expose obvious methods such as:
- `updateEmail(...)`
- `updatePassword(...)`
- `submit()`

The page should:
- render the current state
- call `submit()` on tap
- listen for success/failure side-effects if needed

The repository contract should hide whether auth is currently fake or real.

When real auth arrives later, the intended replacement point is:
- remote data source
- DTOs
- repository implementation

The page and most controller behavior should remain stable.

---

## Contributor Workflow for New Screens

The whole point of this base app is that new contributors should mostly code screens and feature logic.

When adding a new feature, contributors should:

1. copy the structure style of `auth/login`
2. add a new feature folder under `features/`
3. create a domain repository contract first
4. implement data source and repository second
5. create controller and state third
6. build page and widgets last
7. register the route in `app/router/`
8. add localization strings
9. add at least controller tests

If a new feature needs only UI with no backend yet:
- still follow the same structure
- use a fake repository implementation

This consistency is more important than prematurely optimizing file count.

---

## Rules for AI Contributors

This section is intentionally explicit.

If you are an AI agent working in this codebase:

- do not invent a different architecture for a new feature
- do not place product logic in `app/`, `core/`, or `shared/`
- do not talk directly from UI to `Dio`, Firebase, or storage
- do not create DTOs in `presentation/` or `application/`
- do not create new `ChangeNotifier` or `StateNotifier` based feature state
- do not add `auto_route`
- do not add a generic service layer unless the team asks for it
- copy the `auth/login` structure when uncertain
- keep new dependencies minimal and justified

If you are unsure where code belongs:
- screen rendering -> `presentation/`
- form and state orchestration -> `application/`
- business-facing contracts and models -> `domain/`
- API/storage/DTO/mapping -> `data/`
- app-wide infra -> `app/` or `core/`
- reusable UI -> `shared/`

---

## Anti-Patterns

Strictly avoid:

- API calls in widgets
- JSON parsing in widgets
- JSON parsing in controllers
- DTOs leaking out of `data/`
- feature logic inside shared app providers
- monolithic repositories spanning unrelated features
- navigation inside repositories or data sources
- environment values hardcoded inside feature code
- storing secrets in shared preferences
- logging sensitive tokens in production
- creating abstractions with no real payoff

---

## Migration and Reuse Strategy From `taxi_truck_app`

When building the base app, reuse old project code selectively.

### Reuse with minimal change

These areas are good candidates for direct adaptation:
- flavor config structure
- Firebase entrypoint pattern
- shared `Dio` client setup
- token attachment interceptor
- secure storage wrappers
- app setting persistence concepts
- base error taxonomy and mapping ideas

### Reuse but rewrite into new architecture

These areas should keep the same purpose but be rewritten:
- app setting provider
- user/session provider
- routing setup
- localization bootstrapping
- screen state management
- large repositories split into feature repositories

### Do not migrate blindly

The old app is a reference source, not a target architecture.

If a copied piece forces the new app back into old patterns, rewrite it instead.

---

## Definition of Done for the Base App

The base app is considered ready only when all of the following are true:

- app boots correctly in development flavor
- app structure matches this document
- environment config is typed and centralized
- Firebase wiring exists and is flavor-aware
- router is set up with `go_router`
- Riverpod is the primary state and DI system
- `Dio` client and interceptors are centralized
- secure and non-secure storage are separated correctly
- shared theme and generated assets are wired
- localization is wired
- typed error handling exists
- sample `auth/login` flow is implemented end-to-end
- sample flow includes tests
- future contributors can copy the sample flow to build new screens

---

## Final Principle

This base app exists to create speed through consistency.

A future contributor should not need to ask:
- where should this file go?
- how do I make a new screen?
- where do I wire a repository?
- how do I access config?
- where do I put API calls?
- how do I handle loading and errors?

The answer to all of those questions should already be visible in the base app, and the first place they should learn from is the sample `auth/login` flow.

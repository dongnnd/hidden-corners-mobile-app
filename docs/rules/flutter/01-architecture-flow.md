# Architecture Flow

## Folder Ownership

```text
lib/
├── app/       # bootstrap, routes, flavors, Firebase, global providers
├── core/      # low-level infrastructure: network, storage, errors
├── features/  # product features by domain
├── shared/    # reusable theme and UI primitives
├── l10n/      # localization source/generated output
└── gen/       # generated assets/code
```

## Feature Structure

Every feature should default to this shape:

```text
feature_name/
├── application/   # Riverpod controllers, feature state, providers
├── data/          # DTOs, data sources, mappers, repository implementations
├── domain/        # models, enums, repository contracts, value objects
└── presentation/  # pages, widgets, view-only helpers
```

Do not create global root folders such as `providers/`, `pages/`, or `models/` for code that belongs to a specific feature.

## Default Flow

```text
Page/Widget
-> Controller/Notifier
-> Repository contract
-> Repository implementation
-> Data source
-> API/local storage/Firebase
```

```text
API/local payload
-> DTO
-> mapper
-> domain model
-> state
-> UI
```

## Dependency Direction

- `presentation` may know `application` and `domain`.
- `application` may know `domain`.
- `data` implements `domain` contracts and may know `core`.
- `domain` must not import Flutter UI, Dio, Firebase, storage, or generated DTOs.
- `shared` must not contain feature business logic.

## Adding A Feature

1. Define domain models, enums, and repository contracts.
2. Add DTOs, data sources, mappers, and repository implementations if the feature has data.
3. Add Riverpod providers, controllers, and state.
4. Build pages and widgets.
5. Add routes when needed.
6. Add l10n entries for stable user-facing text.
7. Add tests according to risk.

## Routing

- Declare routes in `lib/app/router/app_routes.dart`.
- Use typed `go_router`.
- Name routes by screen/domain: `ChapterDetailRoute`, `GameplayRoute`.
- Do not navigate with scattered raw strings in UI code.

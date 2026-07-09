# Riverpod State

## Preferred Patterns

- Use Riverpod generator.
- Use `@Riverpod(keepAlive: true)` for long-lived app state.
- Use `@riverpod` for feature controllers.
- Prefer `Notifier` for synchronous state.
- Prefer `AsyncNotifier` when the primary state is an async resource.
- Do not add new `ChangeNotifier` or `StateNotifier` patterns.

## Controller Responsibilities

Controllers may:

- read repositories and providers
- validate simple input
- turn user intents into state changes
- map errors into state
- coordinate necessary side effects

Controllers should not:

- build widgets
- contain DTOs
- format long UI strings
- call Dio, storage, or Firebase directly
- own business rules that should live in domain models

## Provider Placement

- Feature providers live in `features/<feature>/application`.
- Infrastructure providers live in `app/` or `core/`.
- UI-only local providers may live near a page if they are only used by that page.

## Watching And Reading

- Use `ref.watch` in build methods.
- Use `ref.read` in callbacks.
- Do not mutate state during build.
- Do not `watch` a large provider when only one field is needed; consider `select`.

```dart
final coinCount = ref.watch(profileControllerProvider.select((state) => state.coinCount));
```

## Async Handling

- First-load loading is different from action loading.
- Do not remove existing content when the user triggers a small action unless product behavior requires it.
- Every async action must handle success, expected errors, and unexpected errors.
- Prevent double submit with a guard: `if (state.isLoading) return;`.

## Invalidating

- Use `ref.invalidate` when a resource must reload.
- Use a clear controller method when invalidation is product behavior: `refreshDailyChallenge`.
- Do not invalidate broad providers after every action.

## Side Effects

- Navigation, snackbars, and dialogs should be triggered by UI after state changes, or by UI callbacks after actions complete.
- Controllers must not hold `BuildContext`.
- If a one-shot event is needed, create a clear event field and clear it after the UI consumes it.

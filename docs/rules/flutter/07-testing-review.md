# Testing And Review

## Test Pyramid

- Domain logic: unit tests.
- Controllers/notifiers: unit tests with fake repositories.
- Mappers/DTOs: unit tests for payload edge cases.
- Widgets: widget tests for important screen states.
- Integration/e2e: use for critical flows once the app is stable.

## What To Test

Tests are required when:

- business rules change
- controller async flow changes
- mapper/API contracts change
- auth/payment/reward/progression behavior changes
- a bug fix has a clear reproduction

Good scenarios to test:

- loading -> success
- loading -> error
- validation
- locked/unlocked state
- level complete/fail
- use hint when enough/out of hints

## Test Naming

- Test descriptions should describe behavior, not implementation.

```dart
test('completes level when all required objects are found', () async {});
testWidgets('shows locked state for unavailable chapters', (tester) async {});
```

## Fakes

- Prefer small fake repositories with clear behavior.
- Do not mock the UI framework.
- Do not call real network in unit/widget tests.

## Review Checklist

Before finishing a task:

- Is the code in the right feature folder?
- Does any widget call infrastructure directly?
- Do DTOs leak into UI?
- Are names clear and domain-aligned?
- Are required loading/error/empty states covered?
- Should user-facing text be moved to l10n?
- Do tests cover new behavior or new risk?
- Did you run format/analyze/tests?

## Commands

```bash
fvm dart format lib test
fvm flutter analyze
fvm flutter test
```

If generated code is involved:

```bash
fvm dart run build_runner build
fvm flutter gen-l10n
```

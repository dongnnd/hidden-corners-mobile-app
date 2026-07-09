# Enums And Models

## Enum Naming

- Enum types use singular `PascalCase`: `GameMode`, `LevelStatus`, `RewardType`.
- Enum values use lowerCamelCase:

```dart
enum GameMode {
  relax,
  challenge,
}

enum LevelStatus {
  locked,
  current,
  completed,
  failed,
  special,
}
```

- Do not prefix enum values with the enum type:
  - Good: `GameMode.relax`
  - Bad: `GameMode.gameModeRelax`

## Enum Extensions

Use extensions when enum behavior is useful, but keep domain logic separate from UI mapping.

```dart
extension LevelStatusX on LevelStatus {
  bool get isPlayable => this == LevelStatus.current || this == LevelStatus.completed;
}
```

- Domain extensions contain domain logic only.
- UI mappings that need `BuildContext`, colors, or icons belong in presentation/shared UI code.

## Models

- Domain models are immutable.
- Fields are `final`.
- Use named required parameters for models with two or more fields.
- Do not pass DTOs into UI.
- Do not put Flutter widgets, colors, or icons in domain models.

```dart
class Level {
  const Level({
    required this.id,
    required this.number,
    required this.title,
    required this.status,
    required this.starsEarned,
  });

  final String id;
  final int number;
  final String title;
  final LevelStatus status;
  final int starsEarned;
}
```

## IDs And Value Meaning

- Backend IDs should be `String` unless the backend guarantees stable numeric IDs.
- Counts and progress values must be explicit:
  - `foundObjectCount`
  - `totalObjectCount`
  - `completionRatio`
- Use `DateTime` for timestamps and `Duration` for durations.

## DTOs

- DTOs live only in `data/dtos`.
- DTOs are named after payloads: `LevelResponseDto`, `UseHintRequestDto`.
- DTOs are mapped into domain models.
- Do not add UI convenience getters to DTOs.

## State Classes

- State should be an immutable snapshot.
- State fields must distinguish concerns clearly:
  - loading: `isLoading`
  - action loading: `isUsingHint`
  - error: `AppError? error`
  - content: domain models
- If state has many complex phases, consider a sealed-class/freezed-style pattern when the project allows it.

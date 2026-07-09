# Data Error And API

## Repositories

- UI/application code talks only to repository contracts.
- Repository contracts live in `domain/repositories`.
- Repository implementations live in `data/repositories`.
- Repositories return domain models, not DTOs.

## Data Sources

- Remote data sources handle API transport.
- Local data sources handle storage/cache.
- Data sources may throw `AppError`, or repositories may map transport errors into `AppError`.
- Widgets/controllers must not call Dio, secure storage, shared preferences, or Firebase directly.

## DTO And Mapper

- DTOs reflect payload shape.
- Mappers convert payloads into domain models.
- Parse enums in mappers, not in widgets.
- If a payload is missing or invalid, map it into a meaningful error.

## API Naming

- Remote methods follow backend actions:
  - `fetchChapters`
  - `fetchChapterDetail`
  - `startLevel`
  - `submitFoundObject`
  - `claimDailyReward`
- Repository methods follow domain intent:
  - `getChapters`
  - `getLevel`
  - `useHint`
  - `completeLevel`

## Errors

- Use `AppError` or the existing typed error style.
- Do not throw raw strings.
- Do not show raw backend messages to users unless they are sanitized.
- User-facing errors must be friendly and localizable.
- Log/debug details belong only in dev/logging layers.

## Storage

- Sensitive data: `flutter_secure_storage`.
- Low-risk preferences: `shared_preferences`.
- Keys live in `StorageKeys`; do not hard-code them across the app.
- When changing local schema, provide a safe migration or fallback.

## Offline And Cache

- Cache only when there is a product reason.
- Cached models need timestamps/expiry when data can become stale.
- UI must distinguish "loading fresh data" from "showing cached data".

## Security

- Do not log tokens.
- Do not log PII.
- Do not hard-code production secrets/keys in the repo.
- Rewarded ads/IAP rewards must be verified server-side when the backend is ready.

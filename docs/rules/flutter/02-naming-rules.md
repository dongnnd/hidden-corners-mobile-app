# Naming Rules

## General

- Names must express domain meaning, not unnecessary implementation detail.
- Avoid vague names: `Data`, `Item`, `Manager`, `Helper`, `Utils`, `Screen1`.
- If a helper is truly needed, name it by its specific behavior: `ChapterProgressFormatter`.
- Avoid abbreviations unless they are common: `id`, `url`, `api`, `dto`.

## Files And Folders

- Files and folders use `snake_case`.
- Page: `chapter_detail_page.dart`.
- Widget: `chapter_progress_card.dart`.
- Controller: `chapter_detail_controller.dart`.
- State: `chapter_detail_state.dart`.
- Provider group: `chapter_providers.dart`.
- DTO: `chapter_response_dto.dart`, `level_request_dto.dart`.
- Mapper: `chapter_mapper.dart`.
- Repository implementation: `chapter_repository_impl.dart`.

## Classes

- Classes use `PascalCase`.
- Pages end with `Page`: `GameplayPage`.
- Widgets end with a concrete UI noun: `ObjectTray`, `MemoryCard`, `ChapterHeader`.
- Controllers end with `Controller`: `GameplayController`.
- State classes end with `State`: `GameplayState`.
- Repository contracts end with `Repository`: `ChapterRepository`.
- Repository implementations end with `RepositoryImpl`.
- Data sources end with `DataSource`: `ChapterRemoteDataSource`.
- DTOs end with `Dto`.

## Variables And Methods

- Variables and methods use `lowerCamelCase`.
- Booleans start with `is`, `has`, `can`, `should`, or `enable`:
  - `isLocked`
  - `hasEnoughHints`
  - `canStartChallenge`
  - `shouldShowTutorial`
  - `enableFirebase`
- Callbacks start with `on`: `onLevelSelected`, `onHintPressed`.
- Async methods should be verb phrases: `loadChapters`, `startLevel`, `useHint`.
- Do not name methods after UI events when the behavior is domain intent:
  - Good: `useHint()`
  - Bad: `onHintButtonClicked()`

## Providers

- Provider names use lowerCamelCase and end with the provider type when helpful:
  - `chapterRepositoryProvider`
  - `gameplayControllerProvider`
  - `dailyChallengeProvider`
- Generated notifier classes use domain name + `Controller`.
- Do not use vague provider names: `dataProvider`, `stateProvider`.

## Constants

- Top-level private constants use a leading underscore: `_maxHintsPerLevel`.
- Use `static const` inside a class only when the constant belongs to that class.
- Storage/API keys use clear namespaces:
  - `StorageKeys.authSession`
  - `StorageKeys.selectedLanguageCode`

## Private Names

- Use `_` for file/library-private implementation details.
- Private widgets are acceptable inside a page file when they only serve that page.
- If a widget is reused in two or more places, move it into its own file and make the name public.

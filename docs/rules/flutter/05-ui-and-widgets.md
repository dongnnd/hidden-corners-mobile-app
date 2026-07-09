# UI And Widgets

## Widget Structure

- A page is the composition root of a screen.
- A page reads controller/state and assembles section widgets.
- Section widgets receive data and callbacks through constructors.
- Child widgets should not read providers unless they truly need to.
- Build methods should be short and easy to scan.

## Naming

- Page: `HomePage`, `GameplayPage`.
- Section: `DailyChallengeSection`, `ChapterProgressSection`.
- Card/tile: `ChapterCard`, `MemoryItemCard`.
- Control: `ModeToggle`, `HintButton`.

## Constructors

- Use `const` constructors whenever possible.
- Use named parameters.
- Use `required` for mandatory data and callbacks.
- Callback types should be explicit:

```dart
final ValueChanged<Level> onLevelSelected;
final VoidCallback onHintPressed;
```

## Layout

- Use `SafeArea` for pages that must avoid notches and system UI.
- Use `ListView` or `CustomScrollView` for pages that can overflow.
- Do not use `SingleChildScrollView` + `Column` for long or dynamic lists.
- Use `Expanded` or `Flexible` in `Row`/`Column` when text can be long.
- Do not hard-code heights when content can localize or scale; use constraints or aspect ratios.

## Text

- Stable user-facing product text should be in l10n.
- Demo/prototype text may be temporarily hard-coded, but should be centralized in demo data.
- Do not put overly long text in cards or buttons.
- Button labels should be clear actions: `Start`, `Use Hint`, `Continue`, `Replay`.

## Theme And Styling

- Prefer `Theme.of(context)` and shared theme tokens.
- Do not scatter random colors. If a new color is reused, add a token or theme helper.
- Hidden Corners visual language: warm cream, soft beige, muted terracotta, forest green, gold, dark charcoal.
- Shadows should be light and warm; avoid heavy black shadows.
- Border radius follows the design system: large cards 24, chips/small elements 8-12, primary CTAs as pills.

## State UI

Every screen with remote data should support:

- loading
- content
- empty
- error
- retry when possible

Gameplay screens should support:

- clear HUD
- object tray with visible progress
- hint state
- pause state
- success/fail state

## Performance

- Use `const` widgets.
- Split widgets when large rebuilds are unnecessary.
- Do not create heavy objects in build when they can be created elsewhere.
- Use `ListView.builder`/`GridView.builder` for long collections.
- Images/assets need clear size and fit to avoid layout shift.

# Senior Principles

## Mindset

- Write code that another engineer can understand six months from now, not only code that works today.
- Prefer clarity over cleverness.
- Stay within the task scope. Do not refactor unrelated areas.
- If the current code and these rules disagree, read the current code, understand the local pattern, then update code or docs deliberately.
- Every change should improve product behavior, maintainability, performance, testability, or security.

## Quality Bar

- Each class or function should have one clear responsibility.
- Do not put business logic in widget build methods.
- Do not copy-paste logic. If the same logic appears three times and has the same reason to change, create a small abstraction.
- Do not create abstractions before there is a real need.
- Do not swallow errors. Errors must be mapped into meaningful state or domain errors.
- Do not hard-code domain data in many places. Demo data should live in one demo provider or data source.

## Flutter Senior Defaults

- Use `const` whenever possible.
- Use immutable models and immutable state.
- Prefer composition over inheritance.
- Prefer small, well-named widgets over very long build methods.
- Separate UI state, domain state, and transport state.
- Build responsive UI from constraints, not from magic screen sizes.

## Before Finishing

- Run `fvm dart format` on changed Dart files.
- Run `fvm flutter analyze`.
- Run relevant tests; if risk is broad, run `fvm flutter test`.
- Clearly report any command you could not run.

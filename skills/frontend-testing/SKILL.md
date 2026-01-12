---
name: frontend-testing
description: |
  Frontend testing with Vitest and Testing Library.
  Use when user wants to write component tests, unit tests, integration tests, or user event testing.
  Keywords: test, Vitest, 테스트, Testing Library, unit test, component test, 프론트엔드 테스트, mock
allowed-tools: Read, Grep, Glob, LS
---

# Testing

Vitest + Testing Library. Test behavior, not implementation.

## Principles

1. **Test behavior** — What user sees, not how code works
2. **Colocate tests** — Test file next to source file
3. **One assertion focus** — Each test verifies one behavior
4. **No implementation details** — No internal state, no private methods

## What to Test

| Test | Don't Test |
|------|------------|
| User interactions | Implementation details |
| Rendered output | Internal state |
| Error states | Third-party libraries |
| Edge cases | Styles (unless critical) |

## File Naming

```
component.tsx → component.test.tsx
use-hook.ts   → use-hook.test.ts
```

## Rules

- Use `screen.getByRole`, `getByText` — Not `getByTestId`
- Async: `await findBy*` — Not `getBy*` with waitFor
- User events: `userEvent.setup()` — Not `fireEvent`
- Mock at boundary — API calls, not internal functions

## File Placement

Tests colocate with source:
```
entities/user/ui/
├── user-card.tsx
└── user-card.test.tsx
```

## Additional resources
See [EXAMPLES.md](EXAMPLES.md) for code examples.

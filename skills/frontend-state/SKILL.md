---
name: frontend-state
description: |
  Client state management with Zustand stores.
  Use when user wants to manage global state, UI state, or separate client/server state.
  Keywords: state, Zustand, 상태관리, store, global state, client state, 전역 상태, slice
allowed-tools: Read, Grep, Glob, LS
---

# State Management

Zustand for client. TanStack Query for server. Never mix.

## Principles

1. **Server state ≠ Client state** — API data is server state, UI state is client
2. **Minimal client state** — Most "state" is actually server state
3. **Colocate when possible** — Component state before global state
4. **Single store per domain** — Not one giant store

## What Goes Where

| Data | Where |
|------|-------|
| API responses | TanStack Query |
| Form input | Component state |
| UI state (sidebar, modal) | Zustand |
| Auth/User session | Zustand |
| Cross-page (theme, locale) | Zustand |

## Rules

- No API calls in Zustand — That's Query's job
- No caching in Zustand — That's Query's job
- Derive state, don't duplicate — Compute in selectors
- Use slices pattern for large stores — Split by domain, combine with spread

## File Placement (FSD)

| What | Where |
|------|-------|
| Global UI state | `shared/model/` |
| Entity state | `entities/{entity}/model/` |
| Feature state | `features/{feature}/model/` |

## Additional resources
See [EXAMPLES.md](EXAMPLES.md) for code examples.

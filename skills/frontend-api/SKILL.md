---
name: frontend-api
description: |
  Frontend API layer with TanStack Query and type-safe HTTP client.
  Use when user wants to fetch data, integrate APIs, use React Query hooks, mutations, or caching.
  Keywords: API, fetch, TanStack Query, React Query, 데이터 fetching, mutation, query, ky, HTTP
allowed-tools: Read, Grep, Glob, LS
---

# Frontend API Patterns

Type-safe API layer. No `any`. No guessing. Every request validated.

## Principles

1. **Separation of concerns** — Client, types, queries, mutations live in different places
2. **Single source of truth** — One API client, one error class, one QueryClient
3. **Type safety everywhere** — Generic API client, Zod validation, inferred types
4. **Fail at boundaries** — Validate API responses before they spread through the app
5. **Colocation by domain** — Query factories with entities, mutations with features

## File Placement (FSD)

| What | Where | Why |
|------|-------|-----|
| API client | `shared/api/client.ts` | Used everywhere |
| Error classes | `shared/api/error.ts` | Used everywhere |
| Common types | `shared/api/types/` | Shared across entities |
| Entity schemas | `entities/{entity}/model/` | Domain-specific validation |
| Query factories | `entities/{entity}/api/` | Read operations per entity |
| Mutations | `features/{feature}/api/` | Write operations are features |
| QueryClient | `shared/api/query-client.ts` | Global config |
| QueryProvider | `app/providers/` | App-wide provider |

## Rules

- Use `ky` as HTTP client (lightweight, type-safe, better error handling than fetch)
- API client must be generic: `api<T>(path, options): Promise<T>`
- Every response goes through Zod schema validation
- Query keys use factory pattern: `{ all, lists, list, details, detail }`
- Mutations invalidate related queries on success
- Error handling is centralized, not scattered
- **If `orval` is installed**: Respect auto-generated React Query hooks and API functions. Do not duplicate or override them manually. Extend via wrapper hooks when customization is needed.

## Naming Convention

```
{entity}.queries.ts   → userQueries (query factory)
use-{action}.ts       → useCreateUser, useUpdatePost (mutations)
{entity}.schema.ts    → UserSchema (Zod)
```

## Additional resources
See [EXAMPLES.md](EXAMPLES.md) for code examples.

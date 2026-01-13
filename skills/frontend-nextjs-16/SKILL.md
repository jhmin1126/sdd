---
name: frontend-nextjs-16
description: |
  Next.js 16 breaking changes and new features guide.
  Use when working with Next.js 16+ projects to avoid outdated patterns.
  Keywords: Next.js 16, nextjs, async params, proxy, use cache, turbopack, React 19
allowed-tools: Read, Grep, Glob, LS
---

# Next.js 16 Guide

## Breaking Changes (MUST follow)

| Change | Before (v15) | After (v16) |
|--------|--------------|-------------|
| **Async APIs** | `params.slug` | `(await params).slug` |
| **Middleware** | `middleware.ts` | `proxy.ts` + `export function proxy()` |
| **Turbopack** | `--turbopack` flag | Default (use `--webpack` to opt-out) |
| **Node.js** | 18+ | **20.9+** required |

## New Features

- **`"use cache"`** — Opt-in caching for pages/components/functions (replaces implicit caching)
- **`cacheLife()` / `cacheTag()`** — Cache control (no `unstable_` prefix)
- **`updateTag()`** — Immediate cache invalidation (read-your-writes)
- **`refresh()`** — Server Action router refresh
- **React Compiler** — Auto-memoization via `reactCompiler: true`
- **View Transitions** — React 19.2 animated transitions

## Config Changes

```ts
// next.config.ts (v16)
const nextConfig: NextConfig = {
  cacheComponents: true,        // Enable "use cache"
  reactCompiler: true,          // Enable React Compiler
  turbopack: { /* options */ }, // Top-level (not experimental.turbopack)
}
```

## Rules

1. **Always `await` params/searchParams** — Sync access removed
2. **Use `proxy.ts`** — `middleware.ts` deprecated
3. **Cookies/headers outside cache** — Pass as args to cached functions
4. **No AMP** — Removed entirely
5. **No `next lint`** — Use ESLint directly

## Additional resources
See [EXAMPLES.md](EXAMPLES.md) for code examples.

# FSD Examples

## Contents
- [Decision Tree](#decision-tree)
- [Next.js App Router](#nextjs-app-router)
- [React Query](#react-query)

---

## Decision Tree

**"Where does this code belong?"** — Follow this flowchart:

```
START: What are you creating?
│
├─ Is it a FULL PAGE (route)?
│   └─ YES → src/pages/{page-name}/ui/
│            Export in src/pages/{page-name}/index.ts
│            Re-export in app/{route}/page.tsx
│
├─ Does it DO something for user? (action, interaction)
│   └─ YES → src/features/{action-name}/
│            Examples: login, add-to-cart, search, filter
│
├─ Is it a BUSINESS OBJECT? (data entity)
│   └─ YES → src/entities/{entity-name}/
│            Examples: user, product, order, comment
│
├─ Is it REUSABLE across the app? (no business logic)
│   └─ YES → src/shared/
│            ├─ ui/ → Button, Input, Modal (design system)
│            ├─ api/ → fetch client, query client
│            ├─ lib/ → utils, helpers, formatters
│            └─ config/ → constants, env
│
├─ Is it APP-LEVEL config/provider?
│   └─ YES → src/app/
│            Examples: providers, global styles, layouts
│
└─ Is it a LARGE composed block? (header, sidebar)
    └─ Ask: Can it be split into features/entities?
       └─ YES → Split it. Avoid widgets if possible.
       └─ NO (truly complex) → src/widgets/ (LAST RESORT)
```

### About Widgets — Use Sparingly

> **widgets is a LAST RESORT.** In most cases, `features` + `entities` composition is enough.

| Situation | Recommendation |
|-----------|----------------|
| Header with user menu | Compose `features/auth` + `entities/user` in `pages` |
| Product list with filters | Compose `features/filter` + `entities/product` in `pages` |
| Truly complex dashboard widget | Only then consider `widgets/` |

**Rule of thumb:** Before creating `widgets/` folder, ask "Can this be solved with features and entities?"

### Common Mistakes

| Wrong | Right | Why |
|-------|-------|-----|
| `app/dashboard/components/Chart.tsx` | `src/features/chart/` or `src/entities/chart/` | `app/` is routing only |
| `src/components/Button.tsx` | `src/shared/ui/button.tsx` | No `components/` folder in FSD |
| `src/hooks/useAuth.ts` | `src/features/auth/model/use-auth.ts` | No `hooks/` folder in FSD |
| `src/widgets/user-card/` | `src/entities/user/ui/user-card.tsx` | Simple UI belongs in entity |

### Server vs Client Components

| Type | Where | Marker |
|------|-------|--------|
| Server Component (default) | Any layer | No directive needed |
| Client Component | `ui/` segment | `'use client'` at top |

```typescript
// src/features/auth/ui/login-form.tsx
'use client'  // Required for useState, event handlers, browser APIs

import { useState } from 'react'

export function LoginForm() {
  const [email, setEmail] = useState('')
  return <input value={email} onChange={(e) => setEmail(e.target.value)} />
}
```

**Rules:**
- Keep `'use client'` as low as possible in component tree
- Server Components can import Client Components (not vice versa)
- Data fetching → Server Components; Interactivity → Client Components

---

## Next.js App Router

```
├── app                              # App folder (Next.js)
│   ├── api
│   │   └── get-example
│   │       └── route.ts
│   └── example
│       └── page.tsx
├── pages                            # Empty pages folder (Next.js). **It's required.**
│   └── README.md                    # describing why it is necessary, even though it's empty
└── src
    ├── app
    │   └── api-routes               # API routes
    ├── pages
    │   └── example
    │       ├── index.ts
    │       └── ui
    │           └── example.tsx
    ├── widgets
    ├── features
    ├── entities
    └── shared
```

### Re-exports
```typescript
// app/example/page.tsx
export { ExamplePage as default } from '@/pages/example'

// app/api/users/route.ts
export { GET } from '@/app/api-routes/users'
```

### Root Files (Next.js 16)
```
├── proxy.ts              # Was middleware.ts
├── instrumentation.ts
└── app/
```

---

## React Query

### Query Factory → `entities/{entity}/api/`
```typescript
// src/entities/post/api/post.queries.ts
export const postQueries = {
  all: () => ['posts'],
  list: (page: number) => queryOptions({
    queryKey: [...postQueries.all(), 'list', page],
    queryFn: () => getPosts(page),
  }),
  detail: (id: number) => queryOptions({
    queryKey: [...postQueries.all(), 'detail', id],
    queryFn: () => getPost(id),
  }),
}
```

### Mutations → `features/{feature}/api/`
```typescript
// src/features/update-post/api/use-update-post.ts
export const useUpdatePost = () => {
  const qc = useQueryClient()
  return useMutation({
    mutationFn: updatePost,
    onSuccess: () => qc.invalidateQueries({ queryKey: postQueries.all() }),
  })
}
```

### Provider → `app/providers/`
```typescript
// src/app/providers/query-provider.tsx
export const QueryProvider = ({ children }) => (
  <QueryClientProvider client={queryClient}>{children}</QueryClientProvider>
)
```

### QueryClient → `shared/api/`
```typescript
// src/shared/api/query-client.ts
export const queryClient = new QueryClient({
  defaultOptions: { queries: { staleTime: 5 * 60 * 1000 } },
})
```

### Placement Summary
| What | Where |
|------|-------|
| Query factories | `entities/{entity}/api/` |
| Mutations | `features/{feature}/api/` |
| QueryProvider | `app/providers/` |
| QueryClient | `shared/api/` |

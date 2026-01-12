# FSD Examples

## Contents
- [Next.js App Router](#nextjs-app-router)
- [React Query](#react-query)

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

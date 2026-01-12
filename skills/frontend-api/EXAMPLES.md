# Frontend API Examples

## API Client (ky)

```typescript
// src/shared/api/client.ts
import ky, { type Options } from 'ky'

const client = ky.create({
  prefixUrl: process.env.NEXT_PUBLIC_API_URL,
  headers: { 'Content-Type': 'application/json' },
  hooks: {
    beforeError: [
      async (error) => {
        const { response } = error
        const body = await response.text()
        return new ApiError(response.status, body)
      },
    ],
  },
})

export async function api<T>(path: string, options?: Options): Promise<T> {
  return client(path, options).json<T>()
}

// Shorthand methods
export const apiGet = <T>(path: string) => api<T>(path)
export const apiPost = <T>(path: string, json: unknown) => api<T>(path, { method: 'POST', json })
export const apiPut = <T>(path: string, json: unknown) => api<T>(path, { method: 'PUT', json })
export const apiDelete = <T>(path: string) => api<T>(path, { method: 'DELETE' })
```

## Error Handling

```typescript
// src/shared/api/error.ts
export class ApiError extends Error {
  constructor(public status: number, message: string) { super(message) }
}

export const isApiError = (e: unknown): e is ApiError => e instanceof ApiError
```

## Entity Schema

```typescript
// src/entities/user/model/user.schema.ts
import { z } from 'zod'

export const UserSchema = z.object({
  id: z.number(),
  name: z.string(),
  email: z.string().email(),
})

export type User = z.infer<typeof UserSchema>
export type CreateUserRequest = Omit<User, 'id'>
```

## Query Factory

```typescript
// src/entities/user/api/user.queries.ts
export const userQueries = {
  all: () => ['users'] as const,
  lists: () => [...userQueries.all(), 'list'],
  list: (page: number) => queryOptions({
    queryKey: [...userQueries.lists(), page],
    queryFn: () => api<User[]>(`/users?page=${page}`),
  }),
  detail: (id: number) => queryOptions({
    queryKey: [...userQueries.all(), 'detail', id],
    queryFn: () => api<User>(`/users/${id}`),
  }),
}
```

## Mutation

```typescript
// src/features/create-user/api/use-create-user.ts
export const useCreateUser = () => {
  const qc = useQueryClient()
  return useMutation({
    mutationFn: (data: CreateUserRequest) =>
      api<User>('/users', { method: 'POST', body: JSON.stringify(data) }),
    onSuccess: () => qc.invalidateQueries({ queryKey: userQueries.all() }),
  })
}
```

## QueryClient

```typescript
// src/shared/api/query-client.ts
export const queryClient = new QueryClient({
  defaultOptions: { queries: { staleTime: 5 * 60 * 1000, retry: 1 } },
})
```

## Provider

```typescript
// src/app/providers/query-provider.tsx
'use client'
import { QueryClientProvider } from '@tanstack/react-query'
import { queryClient } from '@/shared/api'

export const QueryProvider = ({ children }: { children: React.ReactNode }) => (
  <QueryClientProvider client={queryClient}>{children}</QueryClientProvider>
)
```

## Orval Generated Code

When `orval` is installed, it auto-generates hooks, API functions, and Zod schemas from OpenAPI spec.

### Installation

```bash
pnpm add -D orval
pnpm add zod @tanstack/react-query
```

### Orval Configuration (with Zod)

```typescript
// orval.config.ts
import { defineConfig } from 'orval'

export default defineConfig({
  // Main API client generation (TanStack Query)
  api: {
    input: {
      target: './openapi.yaml', // or remote URL
    },
    output: {
      mode: 'tags-split',
      target: 'src/shared/api/generated/endpoints',
      schemas: 'src/shared/api/generated/models',
      client: 'react-query',
      httpClient: 'fetch',
      baseUrl: 'process.env.NEXT_PUBLIC_API_URL',
      mock: false,
      override: {
        mutator: {
          path: 'src/shared/api/client.ts',
          name: 'customFetch',
        },
        query: {
          useQuery: true,
          useMutation: true,
          signal: true,
        },
      },
    },
  },

  // Zod schema generation (separate config)
  apiZod: {
    input: {
      target: './openapi.yaml',
    },
    output: {
      mode: 'tags-split',
      target: 'src/shared/api/generated/endpoints',
      client: 'zod',
      fileExtension: '.zod.ts', // Prevents filename conflicts
      // Do NOT include schemas here to avoid duplication
    },
  },
})
```

### Custom Fetch Mutator (for Orval)

```typescript
// src/shared/api/client.ts
import ky, { type Options } from 'ky'
import { ApiError } from './error'

const client = ky.create({
  prefixUrl: process.env.NEXT_PUBLIC_API_URL,
  headers: { 'Content-Type': 'application/json' },
  hooks: {
    beforeError: [
      async (error) => {
        const { response } = error
        const body = await response.text()
        return new ApiError(response.status, body)
      },
    ],
  },
})

// Orval mutator function
export const customFetch = async <T>(
  url: string,
  options?: RequestInit
): Promise<T> => {
  const response = await client(url, {
    method: options?.method as Options['method'],
    body: options?.body as string,
    headers: options?.headers as Record<string, string>,
    signal: options?.signal,
  })
  return response.json<T>()
}

// Shorthand methods for manual use
export const api = customFetch
export const apiGet = <T>(path: string) => api<T>(path)
export const apiPost = <T>(path: string, json: unknown) => 
  api<T>(path, { method: 'POST', body: JSON.stringify(json) })
export const apiPut = <T>(path: string, json: unknown) => 
  api<T>(path, { method: 'PUT', body: JSON.stringify(json) })
export const apiDelete = <T>(path: string) => 
  api<T>(path, { method: 'DELETE' })
```

### Package.json Scripts

```json
{
  "scripts": {
    "gen:api": "orval",
    "gen:api:watch": "orval --watch"
  }
}
```

### Generated File Structure

```
src/shared/api/generated/
├── endpoints/
│   ├── users/
│   │   ├── users.ts        # React Query hooks & API functions
│   │   └── users.zod.ts    # Zod schemas for validation
│   └── products/
│       ├── products.ts
│       └── products.zod.ts
└── models/
    ├── user.ts             # TypeScript types
    └── product.ts
```

### Using Generated Hook

```typescript
// src/features/user-list/ui/user-list.tsx
import { useGetUsers } from '@/shared/api/generated/endpoints/users/users'

export const UserList = () => {
  const { data, isLoading } = useGetUsers()

  if (isLoading) return <Spinner />
  return <ul>{data?.map((user) => <li key={user.id}>{user.name}</li>)}</ul>
}
```

### Using Generated Zod Schema (Request Validation)

```typescript
// src/features/create-user/ui/create-user-form.tsx
import { useCreateUser } from '@/shared/api/generated/endpoints/users/users'
import { createUserBody } from '@/shared/api/generated/endpoints/users/users.zod'
import { useForm } from 'react-hook-form'
import { zodResolver } from '@hookform/resolvers/zod'
import { z } from 'zod'

type CreateUserInput = z.infer<typeof createUserBody>

export const CreateUserForm = () => {
  const { mutate, isPending } = useCreateUser()
  
  const form = useForm<CreateUserInput>({
    resolver: zodResolver(createUserBody), // Use generated Zod schema
    defaultValues: { name: '', email: '' },
  })

  const onSubmit = (data: CreateUserInput) => {
    // Data is already validated by Zod
    mutate({ data })
  }

  return (
    <form onSubmit={form.handleSubmit(onSubmit)}>
      <input {...form.register('name')} />
      {form.formState.errors.name && <span>{form.formState.errors.name.message}</span>}
      <input {...form.register('email')} />
      <button type="submit" disabled={isPending}>Create</button>
    </form>
  )
}
```

### Using Generated Zod Schema (Response Validation)

```typescript
// src/entities/user/api/user.queries.ts
import { getUsers } from '@/shared/api/generated/endpoints/users/users'
import { getUsersResponse } from '@/shared/api/generated/endpoints/users/users.zod'
import { queryOptions } from '@tanstack/react-query'

export const userQueries = {
  all: () => ['users'] as const,
  list: () => queryOptions({
    queryKey: [...userQueries.all(), 'list'],
    queryFn: async () => {
      const data = await getUsers()
      return getUsersResponse.parse(data) // Runtime validation
    },
  }),
}
```

### Manual Validation Before API Call

```typescript
// src/features/create-user/api/use-create-user-safe.ts
import { useCreateUser } from '@/shared/api/generated/endpoints/users/users'
import { createUserBody } from '@/shared/api/generated/endpoints/users/users.zod'
import { useToast } from '@/shared/ui'

export const useCreateUserSafe = () => {
  const { toast } = useToast()
  const mutation = useCreateUser()

  const createUser = (input: unknown) => {
    const result = createUserBody.safeParse(input)
    
    if (!result.success) {
      toast({ 
        title: 'Validation Error', 
        description: result.error.issues[0].message,
        variant: 'destructive' 
      })
      return
    }
    
    mutation.mutate({ data: result.data })
  }

  return { ...mutation, createUser }
}
```

### Extending Generated Hook (Wrapper Pattern)

```typescript
// src/features/user-list/api/use-users-with-toast.ts
import { useGetUsers } from '@/shared/api/generated/endpoints/users/users'
import { useToast } from '@/shared/ui'

export const useUsersWithToast = () => {
  const { toast } = useToast()
  return useGetUsers({
    query: {
      onError: (err) => toast({ title: 'Failed to load users', variant: 'destructive' }),
    },
  })
}
```

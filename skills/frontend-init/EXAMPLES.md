# Frontend Init Examples

Configuration files and templates for frontend project initialization.

## vitest.config.mts

```typescript
import react from '@vitejs/plugin-react'
import tsconfigPaths from 'vite-tsconfig-paths'
import { defineConfig } from 'vitest/config'

export default defineConfig({
  plugins: [tsconfigPaths(), react()],
  test: {
    environment: 'jsdom',
    setupFiles: ['./src/test/setup.ts'],
  },
})
```

## src/test/setup.ts

```typescript
import '@testing-library/jest-dom/vitest'
```

## orval.config.ts

```typescript
import { defineConfig } from 'orval'

export default defineConfig({
  api: {
    input: {
      target: '../backend/openapi.json', // or http://localhost:8000/openapi.json
    },
    output: {
      target: './src/shared/api/generated/endpoints.ts',
      client: 'react-query',
      mode: 'tags-split',
      override: {
        mutator: {
          path: './src/shared/api/client.ts',
          name: 'customInstance',
        },
      },
    },
    hooks: {
      afterAllFilesWrite: 'biome format --write',
    },
  },
})
```

## src/shared/api/client.ts

```typescript
import ky from 'ky'

const api = ky.create({
  prefixUrl: process.env.NEXT_PUBLIC_API_URL || 'http://localhost:8000',
  headers: {
    'Content-Type': 'application/json',
  },
})

export const customInstance = async <T>(config: {
  url: string
  method: 'GET' | 'POST' | 'PUT' | 'DELETE' | 'PATCH'
  params?: Record<string, string>
  data?: unknown
}): Promise<T> => {
  const { url, method, params, data } = config

  const response = await api(url, {
    method,
    searchParams: params,
    json: data,
  })

  return response.json()
}
```

## package.json scripts

```json
{
  "scripts": {
    "dev": "next dev",
    "build": "next build",
    "start": "next start",
    "lint": "biome check .",
    "lint:fix": "biome check --write .",
    "test": "vitest",
    "test:run": "vitest run",
    "test:coverage": "vitest run --coverage",
    "api:generate": "orval"
  }
}
```

## Dockerfile

```dockerfile
FROM node:22-alpine AS base
RUN corepack enable && corepack prepare pnpm@latest --activate

FROM base AS deps
WORKDIR /app
COPY package.json pnpm-lock.yaml ./
RUN pnpm install --frozen-lockfile

FROM base AS builder
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY . .
RUN pnpm build

FROM base AS runner
WORKDIR /app
ENV NODE_ENV=production
COPY --from=builder /app/.next/standalone ./
COPY --from=builder /app/.next/static ./.next/static
COPY --from=builder /app/public ./public

EXPOSE 3000
CMD ["node", "server.js"]
```

## next.config.ts (with standalone)

```typescript
import type { NextConfig } from 'next'

const nextConfig: NextConfig = {
  output: 'standalone',
}

export default nextConfig
```

## FSD Directory Structure

```bash
# Create FSD structure
mkdir -p src/{app,pages,widgets,features,entities,shared/{api,ui,lib,config}}
mkdir -p pages  # Empty, prevent pages routing

# Create placeholder README
echo "# Empty directory to prevent Next.js pages routing" > pages/README.md

# Create barrel exports
touch src/app/index.ts
touch src/shared/api/index.ts
touch src/shared/ui/index.ts
touch src/shared/lib/index.ts
touch src/shared/config/index.ts
```

## .env.example

```env
NEXT_PUBLIC_API_URL=http://localhost:8000
```

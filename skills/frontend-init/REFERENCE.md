# Frontend Init Reference

Detailed configuration guide for frontend project initialization.

## Tech Stack

### Required

| Package | Purpose |
|---------|---------|
| Next.js 16 | React framework with App Router |
| TypeScript 5.9.x | Type safety |
| Tailwind CSS | Utility-first styling |
| shadcn/ui | Component library |
| Biome | Linting and formatting |
| Vitest | Unit testing |
| @testing-library/react | Component testing |
| ky | HTTP client |
| Orval | OpenAPI type generation |
| Zod | Schema validation |
| zustand | State management |
| @tanstack/react-query | Server state |
| @tanstack/react-form | Form management |

### Optional

| Package | Purpose |
|---------|---------|
| @tanstack/react-table | Table management |
| sonner | Toast notifications |

## FSD Structure Details

### Layer Responsibilities

| Layer | Responsibility | Can Import |
|-------|---------------|------------|
| `app/` | Next.js routing, layouts | All layers |
| `src/app/` | Providers, global styles | widgets, features, entities, shared |
| `src/widgets/` | Large composite UI blocks | features, entities, shared |
| `src/features/` | User interactions, actions | entities, shared |
| `src/entities/` | Business domain objects | shared |
| `src/shared/` | Reusable code, no business logic | Nothing (leaf layer) |

### Segments Inside Slices

```
src/features/auth/
├── ui/           # React components
├── api/          # API calls
├── model/        # State, business logic
├── lib/          # Feature-specific utilities
└── index.ts      # Public API (barrel export)
```

### Import Rules

1. **Top-down only**: Higher layers import lower layers
2. **No cross-slice**: `features/auth` cannot import `features/cart`
3. **Public API**: Always import from `index.ts`, not internal files

## tsconfig.json Path Aliases

```json
{
  "compilerOptions": {
    "baseUrl": ".",
    "paths": {
      "@/*": ["./src/*"],
      "@app/*": ["./src/app/*"],
      "@widgets/*": ["./src/widgets/*"],
      "@features/*": ["./src/features/*"],
      "@entities/*": ["./src/entities/*"],
      "@shared/*": ["./src/shared/*"]
    }
  }
}
```

## Orval Configuration

### How It Works

1. Backend exports `openapi.json`
2. Orval reads schema and generates:
   - TypeScript types for requests/responses
   - React Query hooks for each endpoint
3. Frontend imports generated code from `src/shared/api/generated/`

### Custom Instance

The `customInstance` function in `src/shared/api/client.ts`:
- Wraps `ky` HTTP client
- Adds base URL, headers
- Handles authentication tokens
- Provides consistent error handling

### Regenerating Types

```bash
# After backend API changes
pnpm api:generate
```

## Vitest Configuration

### Test File Naming

| Pattern | Location |
|---------|----------|
| `*.test.ts` | Unit tests (co-located) |
| `*.test.tsx` | Component tests (co-located) |

### Running Tests

```bash
pnpm test          # Watch mode
pnpm test:run      # Single run (CI)
pnpm test:coverage # With coverage
```

## Docker Build

### Multi-Stage Build

1. **base**: Node.js with pnpm
2. **deps**: Install dependencies
3. **builder**: Build Next.js
4. **runner**: Production runtime (standalone)

### Standalone Output

Next.js `output: 'standalone'` creates minimal production bundle:
- Only required node_modules
- Self-contained server.js
- Smaller Docker image (~100MB vs ~1GB)

## Environment Variables

### Build Time vs Runtime

| Prefix | When Available |
|--------|---------------|
| `NEXT_PUBLIC_*` | Build time + client |
| No prefix | Server only, runtime |

### Common Variables

```env
NEXT_PUBLIC_API_URL=http://localhost:8000
```

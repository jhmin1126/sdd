# FSD Reference

## Layer Details

### app
- Routing configuration
- Global providers (theme, auth, query client)
- Global styles
- No slices — segments only

### pages
- One slice per page/route
- Compose widgets, features, entities
- Handle page-level data fetching

### widgets
- Self-contained UI blocks
- Used on specific pages
- Can use features and entities

### features
- Reusable user actions
- Business value delivery
- Examples: `auth`, `add-to-cart`, `search`

### entities
- Core business objects
- Examples: `user`, `product`, `order`
- Provide UI components and model for the entity

### shared
- No business logic
- Pure utilities, UI kit, API client
- Segments: `ui`, `api`, `lib`, `config`

## Import Rules

```
✅ pages → widgets → features → entities → shared
✅ features → entities → shared
✅ entities → shared

❌ entities → features (layer violation)
❌ entities/user → entities/product (cross-slice)
❌ shared → entities (reverse import)
```

## Public API Pattern

Each slice exposes through `index.ts`:

```
entities/user/
├── ui/
│   └── user-card.tsx
├── model/
│   └── store.ts
├── api/
│   └── get-user.ts
└── index.ts          # Public API
```

```typescript
// entities/user/index.ts
export { UserCard } from './ui/user-card'
export { useUserStore } from './model/store'
export type { User } from './api/get-user'
```

```typescript
// ✅ Import from public API
import { UserCard } from '@/entities/user'

// ❌ Deep import forbidden
import { UserCard } from '@/entities/user/ui/user-card'
```

## Naming Conventions

- Slices: kebab-case, business domain names (`user-profile`, `shopping-cart`)
- Segments: lowercase (`ui`, `api`, `model`, `lib`)
- Components: PascalCase
- Files: kebab-case

## Type Definitions

| Type | Location |
|------|----------|
| Entity types | `entities/{entity}/model/types.ts` |
| API response types | `entities/{entity}/api/types.ts` |
| Feature-specific types | `features/{feature}/model/types.ts` |
| Shared/global types | `shared/types/` |

```typescript
// src/entities/user/model/types.ts
export interface User {
  id: string
  name: string
  email: string
}

// Re-export in public API
// src/entities/user/index.ts
export type { User } from './model/types'
```

## Next.js + FSD Integration

**Important distinction — two different `app/` folders:**

| Folder | Purpose | Contains |
|--------|---------|----------|
| `/app/` (root) | Next.js App Router | Routing only, re-exports |
| `/src/app/` | FSD app layer | Providers, global config |

```
├── app/                    # Next.js routing (DO NOT put business logic here)
│   └── dashboard/
│       └── page.tsx        # Only: export { DashboardPage as default } from '@/pages/dashboard'
└── src/
    └── app/                # FSD app layer (providers, layouts, global config)
        ├── providers/
        └── layouts/
```

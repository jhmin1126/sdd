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

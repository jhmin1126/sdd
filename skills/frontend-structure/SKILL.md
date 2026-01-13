---
name: frontend-structure
description: |
  Feature-Sliced Design (FSD) architecture for frontend organization.
  Use when user wants to organize code, create files/components, or decide where code belongs.
  Keywords: FSD, structure, 구조, architecture, layers, slices, 폴더 구조, organization, import rules
allowed-tools: Read, Grep, Glob, LS
---

# Project Structure: FSD

Code goes where it belongs. No exceptions.

## CRITICAL — Next.js + FSD Integration

**Next.js routing (`app/`, `pages/`) stays at ROOT. FSD layers go in `src/`.**

```
├── app/                    # Next.js App Router (routing ONLY)
│   └── dashboard/
│       └── page.tsx        # Re-export: export { DashboardPage as default } from '@/pages/dashboard'
├── pages/                  # Keep empty (required by Next.js)
└── src/                    # ALL FSD layers here
    ├── app/                # Providers, global config
    ├── pages/              # Page components
    ├── widgets/
    ├── features/
    ├── entities/
    └── shared/
```

**NEVER:**
- ❌ Put business logic in `app/` (Next.js routing folder)
- ❌ Create `components/`, `hooks/`, `utils/` folders
- ❌ Import between sibling slices (e.g., `entities/user` → `entities/product`)

**ALWAYS:**
- ✅ `app/*.tsx` only re-exports from `src/pages/`
- ✅ Every slice exports through `index.ts`
- ✅ API routes: write in `src/app/api-routes/`, re-export in `app/api/`

## Path Alias

**`@/` = `src/`** (configured in tsconfig.json)

```typescript
// ✅ Correct
import { UserCard } from '@/entities/user'  // = src/entities/user

// ❌ Wrong — don't import from Next.js app folder
import { UserCard } from '@/app/components/UserCard'
```

## Next.js Special Files (Keep in `app/`)

These files MUST stay in `app/` folder (Next.js convention):
| File | Purpose | Business logic location |
|------|---------|------------------------|
| `layout.tsx` | Layouts | Re-export from `src/app/layouts/` |
| `loading.tsx` | Loading UI | Inline or `src/shared/ui/` |
| `error.tsx` | Error boundaries | `src/shared/ui/error-boundary.tsx` |
| `not-found.tsx` | 404 pages | `src/pages/not-found/` |
| `page.tsx` | Route entry | Re-export from `src/pages/` |

## Layers (Import: Top → Bottom Only)

| Layer | Purpose | Slices? |
|-------|---------|---------|
| `app` | Routing, providers, global config | No |
| `pages` | Full pages | Yes |
| `widgets` | Large UI blocks | Yes |
| `features` | User actions (business value) | Yes |
| `entities` | Business objects (user, product) | Yes |
| `shared` | Reusable utilities, UI kit | No |

## Segments (Inside Slices)

| Segment | Contains |
|---------|----------|
| `ui` | Components, styles |
| `api` | Backend calls, types |
| `model` | Stores, business logic |
| `lib` | Slice-specific utilities |

## Rules

1. **Import down only**: `app` → `pages` → `widgets` → `features` → `entities` → `shared`
2. **No cross-slice**: Same-layer slices can't import each other
3. **Public API**: Export through `index.ts` only

## Where Does It Go?

- App-wide config/routing → `app/`
- Full page → `pages/[page]/`
- Large UI block → `widgets/[widget]/`
- User action → `features/[feature]/`
- Business entity → `entities/[entity]/`
- Used everywhere → `shared/`

---

## Additional resources
- See [REFERENCE.md](REFERENCE.md) for details.
- See [EXAMPLES.md](EXAMPLES.md) for Next.js FSD setup.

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

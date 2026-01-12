---
name: frontend-ui
description: |
  UI components with Tailwind CSS and shadcn/ui primitives.
  Use when user wants to style components, use shadcn, implement responsive design, or Tailwind utilities.
  Keywords: UI, component, 컴포넌트, Tailwind, shadcn, styling, 스타일링, CSS, responsive, dark mode
allowed-tools: Read, Grep, Glob, LS
---

# UI Components

Tailwind + shadcn. Utility-first. Composition over customization.

## Principles

1. **Tailwind-first** — No CSS files, no CSS-in-JS, utilities only
2. **Composition** — Combine shadcn primitives, don't modify internals
3. **Variants with cva** — Type-safe style variants, not conditional classes
4. **Mobile-first responsive** — `sm:` `md:` `lg:` breakpoints, smallest first
5. **Semantic HTML** — Right element for the job, styling comes second

## Rules

- No inline `style={{}}` — Tailwind handles everything
- Use `cn()` for conditional classes — Never string concatenation
- shadcn components live in `shared/ui/` — They're app-wide primitives
- Custom components follow FSD — Domain components in their layer
- Dark mode via `dark:` — No manual theme switching logic

## File Placement (FSD)

| What | Where |
|------|-------|
| shadcn components | `shared/ui/` |
| Design tokens | `shared/ui/tokens.ts` |
| `cn()` utility | `shared/lib/utils.ts` |
| Feature UI | `features/{feature}/ui/` |
| Layout components | `shared/ui/` or `widgets/` |

## Responsive Breakpoints

| Prefix | Min-width | Target |
|--------|-----------|--------|
| (none) | 0px | Mobile |
| `sm:` | 640px | Large phones |
| `md:` | 768px | Tablets |
| `lg:` | 1024px | Laptops |
| `xl:` | 1280px | Desktops |

## Additional resources
See [EXAMPLES.md](EXAMPLES.md) for code examples.

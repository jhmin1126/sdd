---
name: frontend-init
description: |
  Next.js project initialization with FSD, Tailwind, shadcn/ui, Vitest.
  Use when user wants to initialize frontend, scaffold a React/Next.js project, or set up FE structure.
  Keywords: init frontend, setup, 프론트엔드 초기화, Next.js, React, 프로젝트 생성, scaffold, 셋업
---

# Frontend Project Initialization

Next.js 16 + TypeScript 5.9.x + FSD + Tailwind + Biome + shadcn/ui + Vitest + Orval

## Prerequisites

| Tool | Version | Check |
|------|---------|-------|
| Node.js | >= 22.18.0 | `node -v` |
| pnpm | latest | `pnpm -v` |

To verify environment, run `scripts/check-env.sh`.

## Procedure

### 1. Initialize Next.js

```bash
npx create-next-app@latest frontend \
  --typescript --react-compiler --biome --tailwind --app --use-pnpm --skip-git --import-alias "@/*"
cd frontend
```

All subsequent commands run inside `frontend/`.

### 2. Apply FSD Structure

Use `frontend-structure` skill for detailed FSD patterns.

To create FSD directory structure, run `scripts/setup-fsd.sh` or manually:
- Move `src/app` to `app` (Next.js App Router)
- Create FSD layers in `src/`
- Create empty `pages/` directory with README

See [EXAMPLES.md](EXAMPLES.md) for directory structure commands.

### 3. Install shadcn/ui

```bash
pnpm dlx shadcn@latest init
```

If fails, follow manual installation: https://ui.shadcn.com/docs/installation/manual

### 4. Install Dependencies

To install all dependencies, run `scripts/install-deps.sh` or manually:

```bash
# Vitest + Testing Library
pnpm add -D vitest @vitejs/plugin-react jsdom \
  @testing-library/react @testing-library/dom \
  @testing-library/jest-dom @testing-library/user-event \
  vite-tsconfig-paths

# Core dependencies
pnpm add zustand @tanstack/react-query @tanstack/react-form zod ky

# Orval
pnpm add -D orval @orval/zod
```

### 5. Create Config Files

Create the following files from [EXAMPLES.md](EXAMPLES.md):
- `vitest.config.mts`
- `src/test/setup.ts`
- `orval.config.ts`
- `src/shared/api/client.ts`

Update `package.json` scripts. See [EXAMPLES.md](EXAMPLES.md).

### 6. Commit Setup

```bash
git add . && git commit -m "feat: init frontend with Next.js, FSD, Orval"
```

### 7. Dockerfile (Optional)

If Docker needed:
1. Create `Dockerfile` from [EXAMPLES.md](EXAMPLES.md)
2. Update `next.config.ts`: `output: 'standalone'`

```bash
git add . && git commit -m "chore: add frontend Dockerfile"
```

---

## Completion

After initialization:
- Frontend initialized at `frontend/`
- Tech stack: Next.js 16, TypeScript, Tailwind, Biome, shadcn/ui, TanStack (Query, Form), Vitest, Orval
- Next steps:
  - `cd frontend && pnpm dev`
  - When backend is ready: `pnpm api:generate`

---

## Resources

| Resource | Description |
|----------|-------------|
| [REFERENCE.md](REFERENCE.md) | Detailed configuration guide |
| [EXAMPLES.md](EXAMPLES.md) | Config files and templates |
| `scripts/check-env.sh` | Environment verification |
| `scripts/setup-fsd.sh` | FSD structure creation |
| `scripts/install-deps.sh` | Dependencies installation |

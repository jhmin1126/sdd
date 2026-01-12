---
argument-hint: [feature-name] [feature-description]
description: Spec first. Code second. Auto-detects frontend/backend context.
---

# Feature "$1"

**No spec, no code. That's the rule around here.**

---

## EXECUTION

Coordinate this feature development by following the workflow below.

**Feature Details:**
- Feature name: `$1`
- Description: `$ARGUMENTS`

Delegate to specialist agents as needed (spec-kit, dev-fe, dev-be, code-reviewer).

---

## Stage 0: Context Detection

Detect project context automatically:

```bash
# Check for frontend/backend folders or indicators
ls frontend/package.json 2>/dev/null && echo "HAS_FRONTEND=true"
ls backend/pyproject.toml 2>/dev/null && echo "HAS_BACKEND=true"
ls package.json 2>/dev/null && echo "ROOT_FE=true"
ls pyproject.toml 2>/dev/null && echo "ROOT_BE=true"
```

**Determine context:**
- If `frontend/` exists or root has `package.json` with Next.js → **Frontend context**
- If `backend/` exists or root has `pyproject.toml` with FastAPI → **Backend context**
- If both exist → **Ask user** which context to work in

Set `CONTEXT` to either `frontend` or `backend`.

---

## Reference: Tech Stacks

### Frontend Stack (when CONTEXT=frontend)

**Required:**
- Main: Next.js 16, TypeScript 5.9.x, Biome, TailwindCSS
- Style: shadcn/ui, TailwindCSS
- Testing: Vitest, @testing-library/react
- API: ky, Orval (type generation)
- Validation: Zod

**Optional:**
- Form: @tanstack/react-form
- Table: @tanstack/react-table
- Toast: sonner

**Agent:** `dev-fe`
**Skills:** `skills/frontend-*`

### Backend Stack (when CONTEXT=backend)

**Required:**
- Main: FastAPI, Python 3.12+, Pydantic v2
- ORM: SQLAlchemy 2.0 (async)
- Migration: Alembic
- Testing: pytest, pytest-asyncio
- Linting: Ruff, MyPy

**Patterns (from skills/backend):**
- `backend-api` — Endpoint patterns, dependency injection
- `backend-model` — SQLAlchemy models with Mapped types
- `backend-repository` — Data access layer
- `backend-service` — Business logic layer
- `backend-schema` — Pydantic request/response schemas

**Agent:** `dev-be`
**Skills:** `skills/backend-*`

---

## Pre-check: Constitution

**If there is no constitution, invoke `spec-kit` agent:**
```
Read and follow instructions from .claude/commands/speckit.constitution.md
```

Present default principles to user and ask for additions:

### Frontend Defaults:
1. Component-First Principle
2. Type-Safety Imperative
3. Test-First UI Development
4. Accessibility-First Design
5. Performance Budget
6. State Management Discipline
7. FSD Layer Compliance
8. Error Boundary Mandate

### Backend Defaults:
1. Repository Pattern Required
2. Type-Safety (strict MyPy)
3. Async-First Design
4. Test Coverage Minimum 80%
5. Schema Validation at Boundaries
6. Dependency Injection via FastAPI
7. Database Transaction Management
8. Security-First (OWASP awareness)

After user confirms principles, invoke `spec-kit` agent to create constitution.

```bash
git add . && git commit -m "docs: constitution"
```

---

## Stage 1: Specification

**Think through all requirements and edge cases before writing spec.** Missing requirements become bugs later.

Invoke `spec-kit` agent for each step. Agent reads `.claude/commands/speckit.{command}.md` and follows instructions.

### Spec

Invoke `spec-kit` agent:
```
Read and follow .claude/commands/speckit.specify.md
Feature: [feature name and description]
```

**Loop until approved.** Holes become bugs.

### Plan

Invoke `spec-kit` agent:
```
Read and follow .claude/commands/speckit.plan.md
Context: [CONTEXT tech stack and architecture]
```

**Loop until approved.** Holes become bugs.

### Tasks

Invoke `spec-kit` agent:
```
Read and follow .claude/commands/speckit.tasks.md
```

**Loop until approved.** Holes become bugs.

### Validate

Invoke `spec-kit` agent:
```
Read and follow .claude/commands/speckit.analyze.md
```

### Commit

```bash
git add . && git commit -m "docs: specification for $1"
```

---

## Stage 2: Implementation

**Delegate to appropriate agent based on CONTEXT:**

### If CONTEXT = frontend:
Invoke `dev-fe` agent with prompt:
```
Implement feature "$1" following the spec.

1. Read `.claude/commands/speckit.implement.md` for implementation procedure
2. Read `.specify/$1/tasks.md` for task list
3. Read `.specify/$1/plan.md` for architecture
4. Execute tasks phase-by-phase
5. Mark completed tasks as [X] in tasks.md
```

### If CONTEXT = backend:
Invoke `dev-be` agent with prompt:
```
Implement feature "$1" following the spec.

1. Read `.claude/commands/speckit.implement.md` for implementation procedure
2. Read `.specify/$1/tasks.md` for task list
3. Read `.specify/$1/plan.md` for architecture
4. Execute tasks phase-by-phase
5. Mark completed tasks as [X] in tasks.md
```

### If CONTEXT = fullstack:

Check if the feature involves **API changes** (new/modified endpoints).

#### Case A: API changes exist (new endpoints, schema changes)

**Execute sequentially: Backend → Orval → Frontend**

1. **Backend first** - Invoke `dev-be` agent:
   ```
   Implement backend for feature "$1".
   Focus on API endpoints, models, services.
   ```

2. **Generate API client** - After backend completes:
   ```bash
   cd backend && uv run python scripts/export_openapi.py
   cd ../frontend && pnpm api:generate
   git add . && git commit -m "chore: sync API types for $1"
   ```

3. **Frontend with generated types** - Invoke `dev-fe` agent:
   ```
   Implement frontend for feature "$1".
   Use generated API client from `src/shared/api/generated/`.
   Import hooks from generated endpoints.
   ```

#### Case B: No API changes (UI-only, refactoring, styling)

**Execute in parallel:**
- `dev-be` for backend tasks
- `dev-fe` for frontend tasks

**Don't implement tasks yourself. Delegate to the appropriate agent.**

---

## Stage 3: Review (Optional)

Ask user: "Proceed to code review?"

If yes, use `code-reviewer` agent:
- Review code quality and spec adherence
- Check for bugs, security issues, performance
- Verify patterns match skills documentation

---

## Stage 4: Drift Check

Use `spec-inspector` agent to verify:
- All acceptance criteria implemented?
- Structure matches plan?
- All tasks complete?
- Constitution principles honored?

---

## Stage 5: Commit & Done

```bash
git add . && git commit -m "feat($CONTEXT): $1"
```

---

## API Sync (Fullstack Only)

If both frontend and backend exist:

After backend changes:
```bash
cd backend && uv run python scripts/export_openapi.py
cd ../frontend && pnpm api:generate
git add . && git commit -m "chore: sync API types"
```

---

**Start from Stage 0. Spec first. Cross that line, there will be consequences.**

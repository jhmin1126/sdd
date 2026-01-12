---
name: sdd-router
description: |
  SDD workflow routing and proactive triggers.
  Use to route requests to appropriate agents/commands and trigger automatic reviews.
  Keywords: route, routing, delegate, 라우팅, 위임, proactive, automatic, 자동
---

# SDD Router

Route requests and trigger proactive actions.

## Commands

| Command | Use When |
|---------|----------|
| `/sdd:init` | New project setup, initialize spec-driven structure |
| `/sdd:dev` | Feature development with full SDD workflow |
| `/commit` | Create git commit |

## Request Routing

| Request Type | Action |
|--------------|--------|
| New project | `/sdd:init` |
| Feature development | `/sdd:dev` |
| Simple fix (1-2 files) | `dev-fe` or `dev-be` agent |
| Infrastructure / DevOps | `devops` agent |
| Question / Explanation | Answer directly |

## Proactive Triggers

**After code is written:**
- Invoke `code-reviewer` agent automatically

**When user says:**
- "done", "완료", "finished", "끝", "다 했어", "완성" → `code-reviewer`
- "commit", "PR", "push", "merge" → `code-reviewer` first

**Before commit/PR:**
- `code-reviewer` required

## Agent Selection

| Agent | Use When |
|-------|----------|
| `spec-kit` | `/speckit.*` commands, spec writing |
| `dev-fe` | React, TypeScript, UI (3+ files) |
| `dev-be` | Python, FastAPI, API (3+ files) |
| `devops` | Docker, CI/CD, infrastructure |
| `code-reviewer` | After implementation (auto) |

## Tech Stack

- **Frontend:** Next.js 16, TypeScript, React, TanStack, Zustand, Tailwind, shadcn/ui
- **Backend:** Python 3.12+, FastAPI, SQLAlchemy 2.0, Pydantic v2, Alembic
- **DevOps:** Docker, docker-compose, GitLab CI

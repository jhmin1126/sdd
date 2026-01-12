---
name: backend-service
description: |
  Service layer patterns for business logic encapsulation.
  Use when user wants to implement domain logic, orchestrate repositories, or write business rules.
  Keywords: service, 서비스, business logic, 비즈니스 로직, domain, use case, transaction
allowed-tools: Read, Grep, Glob, LS
---

# Service Layer

Business logic encapsulation. Repository orchestration. Transaction boundaries.

## Principles

1. **Business logic home** — All domain rules live here, not in endpoints
2. **Repository consumer** — Services call repositories, never raw DB queries
3. **Schema conversion** — Convert Pydantic schemas to dicts for repository
4. **Error handling** — Raise domain exceptions, caught by endpoints
5. **Single purpose** — One service per entity/domain

## File Placement

| What | Where |
|------|-------|
| Entity services | `src/services/{entity}.py` |
| Common utilities | `src/services/utils.py` |

## Rules

- Inject repository, don't instantiate inside methods
- Use Pydantic schema `.model_dump()` for repository calls
- Raise custom exceptions for business rule violations
- Keep endpoints thin, services thick
- One public method = one use case

## Method Patterns

```
get(id)           → Retrieve single entity
get_multi()       → List with pagination
create(schema)    → Create from Pydantic input
update(id, schema) → Partial update
remove(id)        → Delete entity
{action}_{entity} → Domain-specific operations
```

---

See [EXAMPLES.md](EXAMPLES.md) for code examples.

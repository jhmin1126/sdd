---
name: backend-repository
description: |
  Repository pattern for encapsulated database access.
  Use when user wants to implement CRUD operations, complex queries, or data access layer.
  Keywords: repository, CRUD, 레포지토리, DB 접근, query, database, data access, select, insert
allowed-tools: Read, Grep, Glob, LS
---

# Repository Pattern

Encapsulated data access. Async queries. Type-safe results.

## Principles

1. **Single responsibility** — Repository only handles DB operations
2. **Generic base** — Inherit from BaseRepository for CRUD
3. **Async queries** — Use `await db.execute()` with select statements
4. **Explicit returns** — `scalar_one_or_none()`, `scalars().all()`
5. **No business logic** — That belongs in services

## File Placement

| What | Where |
|------|-------|
| Base repository | `src/repositories/base.py` |
| Entity repos | `src/repositories/{entity}.py` |

## Rules

- Use SQLAlchemy 2.0 `select()` syntax
- Always use `AsyncSession` as parameter
- Return model instances or None, not Result objects
- Use `scalar_one_or_none()` for single results
- Use `scalars().all()` for multiple results
- Add entity-specific methods beyond CRUD

## Query Patterns

```
get(id)          → Single by PK
get_by_field()   → Single by unique field
get_multi()      → List with pagination
create()         → Insert and return
update()         → Modify and return
remove()         → Delete
exists()         → Check existence
```

---

See [EXAMPLES.md](EXAMPLES.md) for code examples.

---
name: backend-model
description: |
  SQLAlchemy 2.0 ORM models with type-annotated mapped columns.
  Use when user wants to define database tables, relationships, columns, or ORM entities.
  Keywords: model, ORM, SQLAlchemy, 모델, DB 테이블, table, entity, relationship, mapped_column
allowed-tools: Read, Grep, Glob, LS
---

# SQLAlchemy 2.0 Models

Type-annotated ORM. Mapped columns. Async sessions.

## Principles

1. **Mapped types** — Use `Mapped[T]` and `mapped_column()`, not `Column()`
2. **Type inference** — `Mapped[str]` implies `String`, `Mapped[int]` implies `Integer`
3. **Explicit nullability** — `Mapped[str]` is NOT NULL, `Mapped[str | None]` is nullable
4. **Relationships** — Use `relationship()` with `back_populates` for bidirectional
5. **Async sessions** — Always use `AsyncSession` with async engine

## File Placement

| What | Where |
|------|-------|
| Base class | `src/db/base.py` |
| Models | `src/models/{entity}.py` |
| Session factory | `src/db/session.py` |

## Rules

- Inherit from `Base` (DeclarativeBase)
- Always define `__tablename__`
- Use `mapped_column(primary_key=True)` for PKs
- Use `ForeignKey("table.column")` for FKs
- Index frequently queried columns
- Use `String(length)` for VARCHAR limits

## Column Type Mapping

```
Mapped[int]           → Integer
Mapped[str]           → String (unbounded)
Mapped[str] + String(n) → VARCHAR(n)
Mapped[bool]          → Boolean
Mapped[datetime]      → DateTime
Mapped[T | None]      → Nullable column
```

---

See [EXAMPLES.md](EXAMPLES.md) for code examples.

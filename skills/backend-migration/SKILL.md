---
name: backend-migration
description: |
  Alembic database migrations for schema version control.
  Use when user wants to create migrations, modify DB schema, or upgrade/downgrade database.
  Keywords: migration, alembic, 마이그레이션, DB 스키마, schema change, upgrade, downgrade, revision
allowed-tools: Read, Grep, Glob, Bash, LS
---

# Alembic Migrations

Version-controlled schema. Async support. Auto-generation.

## Principles

1. **Never modify production DB directly** — Always use migrations
2. **One change per migration** — Atomic, reversible changes
3. **Descriptive names** — `add_email_to_users`, not `update1`
4. **Test downgrades** — Every `upgrade()` needs working `downgrade()`
5. **Review auto-generated** — Always check generated SQL

## File Placement

| What | Where |
|------|-------|
| Alembic config | `alembic.ini` |
| Migrations dir | `src/db/migrations/` |
| env.py | `src/db/migrations/env.py` |
| Versions | `src/db/migrations/versions/` |

## Commands

```bash
# Create migration
alembic revision --autogenerate -m "add_users_table"

# Apply migrations
alembic upgrade head

# Rollback one
alembic downgrade -1

# Show current
alembic current

# Show history
alembic history
```

## Rules

- Import all models in `env.py` for autogenerate
- Use async engine in `env.py` for async projects
- Always review generated migration before applying
- Add `downgrade()` logic for rollback support
- Use batch operations for SQLite compatibility

---

See [EXAMPLES.md](EXAMPLES.md) for code examples.

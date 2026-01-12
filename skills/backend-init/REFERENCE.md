# Backend Init Reference

Detailed configuration guide for backend project initialization.

## Tech Stack

### Required

| Package | Purpose |
|---------|---------|
| FastAPI | Web framework |
| Python 3.12+ | Runtime |
| Pydantic v2 | Validation, settings |
| SQLAlchemy 2.0 | ORM (async) |
| asyncpg | PostgreSQL async driver |
| Alembic | Database migrations |
| Ruff | Linting and formatting |
| MyPy | Static type checking |
| pytest | Testing |
| pytest-asyncio | Async test support |

### Optional

| Package | Purpose |
|---------|---------|
| python-jose | JWT handling |
| passlib | Password hashing |
| httpx | HTTP client (testing) |

## Project Structure Details

### Layer Responsibilities

| Layer | Responsibility |
|-------|---------------|
| `api/` | HTTP layer, routing, request/response |
| `core/` | Configuration, security, shared utilities |
| `db/` | Database connection, base classes |
| `models/` | SQLAlchemy ORM models |
| `schemas/` | Pydantic request/response schemas |
| `repositories/` | Data access, database queries |
| `services/` | Business logic, orchestration |

### Dependency Flow

```
api → services → repositories → models
         ↓            ↓
      schemas       db/session
```

### Naming Conventions

| Type | Pattern | Example |
|------|---------|---------|
| Model | Singular, PascalCase | `User`, `Product` |
| Schema | Purpose suffix | `UserCreate`, `UserResponse` |
| Repository | `{Entity}Repository` | `UserRepository` |
| Service | `{Entity}Service` | `UserService` |
| Endpoint file | Plural, lowercase | `users.py`, `products.py` |

## Async Patterns

### Database Session

Always use async context manager:
```python
async with async_session_maker() as session:
    # Use session
    await session.commit()
```

### Repository Pattern

- One repository per entity
- All methods are `async def`
- Return models, not dicts
- Use `select()` with `await session.execute()`

### Service Pattern

- Orchestrates repositories
- Contains business logic
- Validates business rules
- Transaction boundaries

## Alembic Async Configuration

Key changes from default:
1. Import `async_engine_from_config`
2. Use `asyncio.run()` in `run_migrations_online()`
3. Set `sqlalchemy.url` from settings

## Testing Strategy

### Test Structure

```
tests/
├── api/           # Endpoint tests
├── services/      # Business logic tests
├── repositories/  # Data access tests
└── conftest.py    # Fixtures
```

### Fixtures

- `db_session`: Async database session
- `client`: TestClient with overridden dependencies
- `user`: Sample user for auth tests

## Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `PROJECT_NAME` | API title | `"API"` |
| `DATABASE_URL` | PostgreSQL connection | Required |
| `SECRET_KEY` | JWT signing key | Required |
| `CORS_ORIGINS` | Allowed origins | `["http://localhost:3000"]` |
| `ACCESS_TOKEN_EXPIRE_MINUTES` | Token lifetime | `30` |

## Docker Considerations

### uv in Docker

```dockerfile
ENV UV_SYSTEM_PYTHON=1
RUN pip install uv
```

### Production Settings

- Use `--frozen` for reproducible installs
- Don't install dev dependencies
- Run as non-root user (optional but recommended)

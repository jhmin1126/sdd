---
name: backend-api
description: |
  FastAPI endpoint patterns with dependency injection and OpenAPI.
  Use when user wants to define routes, endpoints, dependencies, response models, or error handling.
  Keywords: API, endpoint, route, FastAPI, 엔드포인트, 라우트, REST, controller, handler, HTTP
allowed-tools: Read, Grep, Glob, LS
---

# FastAPI API Patterns

Type-safe endpoints. Dependency injection. Automatic OpenAPI docs.

## Principles

1. **Dependency injection** — Use `Depends()` for db sessions, auth, shared logic
2. **Response models** — Always specify `response_model` for type safety
3. **Status codes** — Use explicit `status_code` for non-200 responses
4. **Async everywhere** — All endpoints and dependencies are `async def`
5. **Router organization** — Group by domain with `APIRouter`

## File Placement

| What | Where |
|------|-------|
| Dependencies | `src/api/deps.py` |
| Version router | `src/api/v1/router.py` |
| Domain endpoints | `src/api/v1/endpoints/{domain}.py` |
| Exception handlers | `src/core/exceptions.py` |

## Rules

- Use `APIRouter(prefix="/domain", tags=["domain"])`
- Inject `AsyncSession` via `Depends(get_db)`
- Return Pydantic schemas, not SQLAlchemy models
- Use `HTTPException` for client errors (4xx)
- Never expose internal errors to clients

## Naming Convention

```
@router.get("/")        → list_{entities}
@router.get("/{id}")    → get_{entity}
@router.post("/")       → create_{entity}
@router.put("/{id}")    → update_{entity}
@router.delete("/{id}") → delete_{entity}
```

---

See [EXAMPLES.md](EXAMPLES.md) for code examples.

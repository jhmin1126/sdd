---
name: backend-schema
description: |
  Pydantic v2 schemas for request/response validation and serialization.
  Use when user wants to define DTOs, request/response models, data validation, or serialization.
  Keywords: schema, pydantic, 스키마, DTO, validation, 검증, request, response, model, serialization
allowed-tools: Read, Grep, Glob, LS
---

# Pydantic v2 Schemas

Schema-first validation. Type inference. ORM integration.

## Principles

1. **ConfigDict, not Config** — Use `model_config = ConfigDict(...)` syntax
2. **from_attributes** — Enable for ORM model conversion
3. **Strict types** — Use `EmailStr`, `HttpUrl`, `constr()` for validation
4. **Inheritance** — Base → Create → Read → Update pattern
5. **Field constraints** — Use `Field()` for validation rules

## File Placement

| What | Where |
|------|-------|
| Entity schemas | `src/schemas/{entity}.py` |
| Common schemas | `src/schemas/common.py` |
| Token schemas | `src/schemas/token.py` |

## Rules

- Never use `class Config`, always `model_config = ConfigDict()`
- Set `from_attributes=True` for ORM conversion
- Use `model_validate()`, not deprecated `from_orm()`
- Create separate schemas: Base, Create, Read, Update
- Use `Field(...)` for required with constraints

## Naming Convention

```
{Entity}Base     → Common fields (abstract)
{Entity}Create   → Request body for POST
{Entity}Update   → Request body for PUT/PATCH
{Entity}Read     → Response model (includes id)
{Entity}InDB     → Full DB representation (internal)
```

---

See [EXAMPLES.md](EXAMPLES.md) for code examples.

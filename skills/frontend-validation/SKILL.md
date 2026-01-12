---
name: frontend-validation
description: |
  Zod schema validation and type inference patterns.
  Use when user wants to define validation schemas, validate data at boundaries, or infer types from schemas.
  Keywords: validation, Zod, 유효성 검사, schema, 검증, parse, safeParse, infer, type safety
allowed-tools: Read, Grep, Glob, LS
---

# Validation with Zod

Schema-first. Types follow. No runtime surprises.

## Principles

1. **Schema is the source of truth** — Define schema first, infer types with `z.infer<>`
2. **Validate at boundaries** — API responses, form inputs, env vars, external data
3. **Fail fast** — Use `.parse()` when invalid data is a bug, `.safeParse()` for user input
4. **Be strict** — No `z.any()`, no `z.unknown()` without refinement
5. **Coerce external data** — Use `z.coerce.date()`, `z.coerce.number()` for strings from APIs

## Rules

- Every API response must be validated against a schema
- Every form must have a Zod schema with `zodResolver`
- Never trust `as` type assertions — validate instead
- Keep schemas close to where they're used

## File Placement (FSD)

| What | Where |
|------|-------|
| Entity schemas | `entities/{entity}/model/` |
| Form schemas | `features/{feature}/model/` |
| Common schemas | `shared/lib/schemas/` |

## Naming Convention

```
{Entity}Schema        → UserSchema
Create{Entity}Request → CreateUserRequest  
Update{Entity}Request → UpdateUserRequest
{Entity}Preview       → UserPreview (subset)
```

## Additional resources
See [EXAMPLES.md](EXAMPLES.md) for code examples.

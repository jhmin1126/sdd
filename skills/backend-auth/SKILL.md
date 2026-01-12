---
name: backend-auth
description: |
  JWT authentication, password hashing, and security patterns.
  Use when user wants to implement login, token validation, password hashing, authorization, or protected routes.
  Keywords: auth, JWT, 인증, 로그인, login, token, password, security, 보안, OAuth, bearer
allowed-tools: Read, Grep, Glob, LS
---

# Authentication & Security

JWT tokens. Password hashing. OAuth2 flow. Protected routes.

## Principles

1. **JWT for stateless auth** — Access tokens with expiration
2. **Bcrypt for passwords** — Never store plain text passwords
3. **OAuth2PasswordBearer** — Standard token extraction
4. **Dependency injection** — Auth as FastAPI dependency
5. **Secure defaults** — Fail closed, not open

## File Placement

| What | Where |
|------|-------|
| Security utils | `src/core/security.py` |
| Auth endpoints | `src/api/v1/endpoints/auth.py` |
| Dependencies | `src/api/deps.py` |
| Token schemas | `src/schemas/token.py` |
| Config | `src/core/config.py` |

## Rules

- Store JWT secret in environment variables
- Set reasonable token expiration (15-60 min for access)
- Use `Depends(get_current_user)` for protected routes
- Hash passwords with bcrypt (passlib)
- Never log tokens or passwords
- Validate token on every protected request

## Flow

```
1. POST /auth/login → Validate credentials → Return JWT
2. Request with Authorization: Bearer {token}
3. Depends(get_current_user) → Decode JWT → Fetch user
4. Endpoint receives authenticated user
```

---

See [EXAMPLES.md](EXAMPLES.md) for code examples.

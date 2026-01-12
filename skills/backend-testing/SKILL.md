---
name: backend-testing
description: |
  Backend testing patterns with pytest and pytest-asyncio.
  Use when user wants to write unit tests, integration tests, API tests, or test fixtures.
  Keywords: test, pytest, 테스트, 단위 테스트, unit test, integration, fixture, mock, 백엔드 테스트
allowed-tools: Read, Grep, Glob, LS
---

# Testing with pytest

Async testing. Fixtures. HTTPX client. Isolated database.

## Principles

1. **Async tests** — Use `@pytest.mark.asyncio` for async test functions
2. **Fixtures** — Provide db sessions, test client, and test data
3. **Isolation** — Each test gets fresh database state
4. **HTTPX client** — Use `AsyncClient` with `ASGITransport`
5. **Test behavior** — Focus on API contracts, not implementation

## File Placement

| What | Where |
|------|-------|
| Conftest | `tests/conftest.py` |
| API tests | `tests/api/test_{entity}.py` |
| Service tests | `tests/services/test_{entity}.py` |
| Factories | `tests/factories/{entity}.py` |

## Rules

- Always use `pytest.mark.asyncio` for async tests
- Use `ASGITransport(app=app)` for test client
- Create fixtures for reusable test data
- Test happy path and error cases
- Use factories for test data generation
- Override `get_db` dependency for test database

## Naming Convention

```
test_{action}_{entity}           → test_create_user
test_{action}_{entity}_{case}    → test_create_user_duplicate_email
test_{entity}_{state}            → test_user_inactive
```

---

See [EXAMPLES.md](EXAMPLES.md) for code examples.

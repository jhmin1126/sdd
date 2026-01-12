# Testing Examples

## Conftest Setup

```python
# tests/conftest.py
import pytest
from httpx import ASGITransport, AsyncClient
from sqlalchemy.ext.asyncio import create_async_engine, async_sessionmaker
from src.main import app
from src.api.deps import get_db
from src.db.base import Base

TEST_DB_URL = "sqlite+aiosqlite:///./test.db"
engine = create_async_engine(TEST_DB_URL, echo=False)
TestSession = async_sessionmaker(engine, expire_on_commit=False)


@pytest.fixture
async def db():
    async with engine.begin() as conn:
        await conn.run_sync(Base.metadata.create_all)
    async with TestSession() as session:
        yield session
    async with engine.begin() as conn:
        await conn.run_sync(Base.metadata.drop_all)


@pytest.fixture
async def client(db):
    app.dependency_overrides[get_db] = lambda: db
    transport = ASGITransport(app=app)
    async with AsyncClient(transport=transport, base_url="http://test") as ac:
        yield ac
    app.dependency_overrides.clear()
```

## API Tests

```python
# tests/api/test_users.py
import pytest

@pytest.mark.asyncio
async def test_create_user(client: AsyncClient):
    response = await client.post(
        "/api/v1/users/",
        json={"email": "test@example.com", "password": "testpass123"},
    )
    assert response.status_code == 201
    assert response.json()["email"] == "test@example.com"


@pytest.mark.asyncio
async def test_create_user_duplicate(client: AsyncClient):
    data = {"email": "dup@example.com", "password": "pass123"}
    await client.post("/api/v1/users/", json=data)
    response = await client.post("/api/v1/users/", json=data)
    assert response.status_code == 400
```

## Service Tests

```python
# tests/services/test_user.py
@pytest.mark.asyncio
async def test_create_user_service(db):
    user_in = UserCreate(email="svc@test.com", password="secret123")
    user = await UserService.create(db, obj_in=user_in)
    assert user.email == "svc@test.com"
    assert user.hashed_password != "secret123"
```

## Test Data Fixture

```python
@pytest.fixture
async def test_user(db):
    user_in = UserCreate(email="fixture@test.com", password="pass123")
    return await UserService.create(db, obj_in=user_in)


@pytest.mark.asyncio
async def test_update_user(client: AsyncClient, test_user):
    response = await client.put(
        f"/api/v1/users/{test_user.id}", json={"full_name": "Updated"},
    )
    assert response.json()["full_name"] == "Updated"
```

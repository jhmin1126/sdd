# FastAPI API Examples

## Router Setup

```python
# src/api/v1/endpoints/users.py
from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.ext.asyncio import AsyncSession
from src.api.deps import get_db
from src.schemas.user import UserCreate, UserRead

router = APIRouter(prefix="/users", tags=["users"])
```

## CRUD Endpoints

```python
@router.get("/", response_model=list[UserRead])
async def list_users(skip: int = 0, limit: int = 100, db: AsyncSession = Depends(get_db)):
    return await UserService.get_multi(db, skip=skip, limit=limit)


@router.get("/{user_id}", response_model=UserRead)
async def get_user(user_id: int, db: AsyncSession = Depends(get_db)):
    user = await UserService.get(db, id=user_id)
    if not user:
        raise HTTPException(status_code=404, detail="User not found")
    return user


@router.post("/", response_model=UserRead, status_code=status.HTTP_201_CREATED)
async def create_user(user_in: UserCreate, db: AsyncSession = Depends(get_db)):
    return await UserService.create(db, obj_in=user_in)


@router.delete("/{user_id}", status_code=status.HTTP_204_NO_CONTENT)
async def delete_user(user_id: int, db: AsyncSession = Depends(get_db)):
    await UserService.remove(db, id=user_id)
```

## Dependencies

```python
# src/api/deps.py
from typing import AsyncGenerator
from fastapi import Depends, HTTPException
from fastapi.security import OAuth2PasswordBearer
from sqlalchemy.ext.asyncio import AsyncSession
from src.db.session import async_session_maker

oauth2_scheme = OAuth2PasswordBearer(tokenUrl="/api/v1/auth/login")


async def get_db() -> AsyncGenerator[AsyncSession, None]:
    async with async_session_maker() as session:
        try:
            yield session
            await session.commit()
        except Exception:
            await session.rollback()
            raise


async def get_current_user(
    token: str = Depends(oauth2_scheme), db: AsyncSession = Depends(get_db)
) -> User:
    payload = decode_token(token)
    if not payload:
        raise HTTPException(status_code=401, detail="Invalid token")
    return await UserService.get(db, id=payload.get("sub"))
```

## Router Registration

```python
# src/api/v1/router.py
from fastapi import APIRouter
from src.api.v1.endpoints import users, auth

api_router = APIRouter()
api_router.include_router(auth.router)
api_router.include_router(users.router)

# src/main.py
app = FastAPI()
app.include_router(api_router, prefix="/api/v1")
```

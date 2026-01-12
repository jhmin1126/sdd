# Repository Pattern Examples

## Base Repository

```python
# src/repositories/base.py
from typing import Generic, TypeVar, Type
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession
from src.db.base import Base

ModelType = TypeVar("ModelType", bound=Base)


class BaseRepository(Generic[ModelType]):
    def __init__(self, model: Type[ModelType]):
        self.model = model

    async def get(self, db: AsyncSession, id: int) -> ModelType | None:
        result = await db.execute(select(self.model).where(self.model.id == id))
        return result.scalar_one_or_none()

    async def get_multi(self, db: AsyncSession, *, skip: int = 0, limit: int = 100) -> list[ModelType]:
        result = await db.execute(select(self.model).offset(skip).limit(limit))
        return list(result.scalars().all())

    async def create(self, db: AsyncSession, *, obj_in: dict) -> ModelType:
        db_obj = self.model(**obj_in)
        db.add(db_obj)
        await db.flush()
        await db.refresh(db_obj)
        return db_obj

    async def update(self, db: AsyncSession, *, db_obj: ModelType, obj_in: dict) -> ModelType:
        for field, value in obj_in.items():
            if value is not None:
                setattr(db_obj, field, value)
        await db.flush()
        await db.refresh(db_obj)
        return db_obj

    async def remove(self, db: AsyncSession, *, id: int) -> None:
        obj = await self.get(db, id)
        if obj:
            await db.delete(obj)
            await db.flush()
```

## Entity Repository

```python
# src/repositories/user.py
from src.models.user import User
from src.repositories.base import BaseRepository


class UserRepository(BaseRepository[User]):
    def __init__(self):
        super().__init__(User)

    async def get_by_email(self, db: AsyncSession, email: str) -> User | None:
        result = await db.execute(select(User).where(User.email == email))
        return result.scalar_one_or_none()

    async def get_active_users(self, db: AsyncSession, *, skip: int = 0, limit: int = 100) -> list[User]:
        stmt = select(User).where(User.is_active == True).offset(skip).limit(limit)
        result = await db.execute(stmt)
        return list(result.scalars().all())


user_repository = UserRepository()
```

## Complex Queries

```python
from sqlalchemy.orm import selectinload

async def get_posts_with_author(self, db: AsyncSession, author_id: int) -> list[Post]:
    stmt = (
        select(Post).options(selectinload(Post.author))
        .where(Post.author_id == author_id).order_by(Post.created_at.desc())
    )
    result = await db.execute(stmt)
    return list(result.scalars().all())
```

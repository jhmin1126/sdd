# Alembic Migration Examples

## Async env.py Setup

```python
# src/db/migrations/env.py
import asyncio
from sqlalchemy import pool
from sqlalchemy.ext.asyncio import async_engine_from_config
from alembic import context
from src.core.config import settings
from src.db.base import Base
from src.models.user import User  # Import all models

config = context.config
config.set_main_option("sqlalchemy.url", settings.DATABASE_URL)
target_metadata = Base.metadata


def do_run_migrations(connection):
    context.configure(connection=connection, target_metadata=target_metadata)
    with context.begin_transaction():
        context.run_migrations()


async def run_async_migrations() -> None:
    connectable = async_engine_from_config(
        config.get_section(config.config_ini_section, {}),
        prefix="sqlalchemy.", poolclass=pool.NullPool,
    )
    async with connectable.connect() as connection:
        await connection.run_sync(do_run_migrations)
    await connectable.dispose()


def run_migrations_online() -> None:
    asyncio.run(run_async_migrations())

if not context.is_offline_mode():
    run_migrations_online()
```

## Create Table Migration

```python
# src/db/migrations/versions/001_add_users_table.py
from alembic import op
import sqlalchemy as sa

revision = "001"
down_revision = None


def upgrade() -> None:
    op.create_table(
        "users",
        sa.Column("id", sa.Integer(), nullable=False),
        sa.Column("email", sa.String(255), nullable=False),
        sa.Column("hashed_password", sa.String(255), nullable=False),
        sa.PrimaryKeyConstraint("id"),
    )
    op.create_index("ix_users_email", "users", ["email"], unique=True)


def downgrade() -> None:
    op.drop_index("ix_users_email", table_name="users")
    op.drop_table("users")
```

## Add Column Migration

```python
revision = "002"
down_revision = "001"

def upgrade() -> None:
    op.add_column("users", sa.Column("full_name", sa.String(100), nullable=True))

def downgrade() -> None:
    op.drop_column("users", "full_name")
```

## Data Migration

```python
def upgrade() -> None:
    op.add_column("users", sa.Column("username", sa.String(50), nullable=True))
    op.execute("UPDATE users SET username = LOWER(SPLIT_PART(email, '@', 1))")
    op.alter_column("users", "username", nullable=False)

def downgrade() -> None:
    op.drop_column("users", "username")
```

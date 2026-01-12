---
name: backend-init
description: |
  FastAPI project initialization with SQLAlchemy, Alembic, Pydantic.
  Use when user wants to initialize backend, scaffold a new API project, or set up Python backend structure.
  Keywords: init backend, setup, 백엔드 초기화, FastAPI, 프로젝트 생성, scaffold, boilerplate, 셋업
---

# Backend Project Initialization

FastAPI + Python 3.12+ + SQLAlchemy 2.0 + Alembic + Pydantic v2

Use `dev-be` agent and `skills/backend` for implementation patterns.

## Prerequisites

| Tool | Version | Check |
|------|---------|-------|
| Python | >= 3.12 | `python3 --version` |
| uv | latest | `uv --version` |

To verify environment, run `scripts/check-env.sh`.

If uv missing, the script will install it automatically.

## Procedure

### 1. Initialize with uv

```bash
mkdir -p backend && cd backend
uv init --python 3.12
```

All subsequent commands run inside `backend/`.

### 2. Install Dependencies

To install all dependencies, run `scripts/install-deps.sh` or manually:

```bash
# Core
uv add fastapi uvicorn[standard] pydantic pydantic-settings \
  sqlalchemy[asyncio] asyncpg alembic \
  python-jose[cryptography] passlib[bcrypt] httpx

# Dev
uv add --dev pytest pytest-asyncio pytest-cov ruff mypy
```

### 3. Create Project Structure

To create project structure, run `scripts/setup-structure.sh` or manually:

```bash
mkdir -p src/{api/v1/endpoints,core,db,models,repositories,schemas,services}
mkdir -p tests/{api,services,repositories}
mkdir -p scripts

find src -type d -exec touch {}/__init__.py \;
touch tests/__init__.py
```

Structure follows `skills/backend` patterns. See [REFERENCE.md](REFERENCE.md).

### 4. Create Base Files

Create the following files from [EXAMPLES.md](EXAMPLES.md):
- `src/main.py`
- `src/core/config.py`
- `src/db/base.py`
- `src/db/session.py`
- `src/api/deps.py`
- `src/api/v1/router.py`
- `.env.example`

### 5. Setup Alembic

```bash
uv run alembic init alembic
```

Update `alembic/env.py` for async support. See [EXAMPLES.md](EXAMPLES.md).

### 6. Configure Tools

Add to `pyproject.toml`:
- `[project.scripts]` for export-openapi
- `[tool.ruff]` for linting
- `[tool.mypy]` for type checking
- `[tool.pytest.ini_options]` for testing

See [EXAMPLES.md](EXAMPLES.md) for complete configuration.

### 7. Create OpenAPI Export Script

Create `scripts/export_openapi.py` from [EXAMPLES.md](EXAMPLES.md).

```bash
uv run python scripts/export_openapi.py
```

### 8. Commit Setup

```bash
git add . && git commit -m "feat: init backend with FastAPI, SQLAlchemy, Alembic"
```

### 9. Dockerfile (Optional)

If Docker needed:
1. Create `Dockerfile` from [EXAMPLES.md](EXAMPLES.md)

```bash
git add . && git commit -m "chore: add backend Dockerfile"
```

---

## Completion

After initialization:
- Backend initialized at `backend/`
- Tech stack: FastAPI, SQLAlchemy 2.0, Alembic, Pydantic v2
- Structure follows `skills/backend` patterns
- Next steps:
  - `cd backend`
  - `cp .env.example .env` and configure
  - `uv run uvicorn src.main:app --reload`
  - Create first model and migration

---

## Resources

| Resource | Description |
|----------|-------------|
| [REFERENCE.md](REFERENCE.md) | Detailed patterns and architecture |
| [EXAMPLES.md](EXAMPLES.md) | Config files and templates |
| `scripts/check-env.sh` | Environment verification |
| `scripts/setup-structure.sh` | Project structure creation |
| `scripts/install-deps.sh` | Dependencies installation |

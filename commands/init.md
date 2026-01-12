---
argument-hint: [project-name] [project-description]
description: Initialize a spec-driven project (frontend/backend/fullstack)
---

# Initialize SDD Project: "$1"

Project description: $2

---

## Stage 0: Determine Project Type

Ask the user which type of project they want to initialize:

1. **Frontend only** — Next.js + React (frontend/ folder)
2. **Backend only** — FastAPI + SQLAlchemy (backend/ folder)
3. **Fullstack** — Both frontend and backend

Wait for user response before proceeding.

---

## Stage 1: Environment Check

- JS Runtime: nodejs >= 22.18.0 (if frontend)
- Python: python >= 3.12 (if backend)
- Package Manager: pnpm (frontend), uv (backend)
- SDD tool: spec-kit

```bash
# Check spec-kit
specify version 2>/dev/null || echo "WARN: spec-kit not installed"
```

If spec-kit missing:
```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
uv tool install specify-cli --force --from git+https://github.com/github/spec-kit.git
```

---

## Stage 2: Root Structure Setup

### Step 1: Initialize spec-kit at root

```bash
specify init --here --ai claude --force
```

This creates the `.specify/` directory with `memory/constitution.md` for spec-kit workflow.

### Step 2: Update .claude/settings if needed

Ensure CLAUDE.md references spec-kit workflow.

### Step 3: Create root README.md

Generate a README.md with:
- Project name and description
- Tech stack overview (with verified latest versions)
- Getting started instructions
- Project structure explanation

### Step 4: Commit root setup

```bash
git add . && git commit -m "chore: init spec-kit and project structure"
```

---

## Stage 3: Execute Based on Selection

### If Frontend only:

Use `frontend-init` skill to initialize the frontend project.

The skill will guide through:
1. Next.js 16 + TypeScript + Tailwind setup
2. FSD structure application
3. shadcn/ui installation
4. Vitest + Testing Library setup
5. Orval for API type generation
6. Optional Dockerfile creation

### If Backend only:

Use `backend-init` skill to initialize the backend project.

The skill will guide through:
1. uv + Python 3.12 project setup
2. FastAPI + SQLAlchemy + Pydantic installation
3. Project structure creation
4. Alembic migration setup
5. Ruff + MyPy configuration
6. OpenAPI export script
7. Optional Dockerfile creation

### If Fullstack:

**Run both initializations in parallel using Task tool:**

1. Invoke `dev-be` agent with `backend-init` skill (backend/)
2. Invoke `dev-fe` agent with `frontend-init` skill (frontend/)

Both agents can run simultaneously since there are no dependencies at init stage.

3. After both complete, create docker-compose.yml (development environment):

```yaml
# Development environment
services:
  frontend:
    build:
      context: ./frontend
      dockerfile: Dockerfile
      target: dev
    ports:
      - "3000:3000"
    environment:
      - NODE_ENV=development
      - API_URL=http://backend:8000
    volumes:
      - ./frontend:/app
      - /app/node_modules
    depends_on:
      - backend

  backend:
    build:
      context: ./backend
      dockerfile: Dockerfile
      target: dev
    ports:
      - "8000:8000"
    environment:
      - ENV=development
      - DEBUG=true
      - DATABASE_URL=postgresql+asyncpg://postgres:postgres@db:5432/app_dev
    volumes:
      - ./backend:/app
    depends_on:
      - db

  db:
    image: postgres:17-alpine
    ports:
      - "5432:5432"
    environment:
      - POSTGRES_USER=postgres
      - POSTGRES_PASSWORD=postgres
      - POSTGRES_DB=app_dev
    volumes:
      - postgres_data_dev:/var/lib/postgresql/data

volumes:
  postgres_data_dev:
```

4. Create docker-compose.prod.yml (production environment):

```yaml
# Production environment
services:
  frontend:
    build:
      context: ./frontend
      dockerfile: Dockerfile
      target: prod
    ports:
      - "3000:3000"
    environment:
      - NODE_ENV=production
      - API_URL=http://backend:8000
    depends_on:
      - backend
    restart: unless-stopped

  backend:
    build:
      context: ./backend
      dockerfile: Dockerfile
      target: prod
    ports:
      - "8000:8000"
    environment:
      - ENV=production
      - DEBUG=false
      - DATABASE_URL=postgresql+asyncpg://${DB_USER}:${DB_PASSWORD}@db:5432/${DB_NAME}
    depends_on:
      - db
    restart: unless-stopped

  db:
    image: postgres:17-alpine
    environment:
      - POSTGRES_USER=${DB_USER}
      - POSTGRES_PASSWORD=${DB_PASSWORD}
      - POSTGRES_DB=${DB_NAME}
    volumes:
      - postgres_data_prod:/var/lib/postgresql/data
    restart: unless-stopped

volumes:
  postgres_data_prod:
```

5. Create .env.example for production:

```bash
# Production environment variables
DB_USER=postgres
DB_PASSWORD=changeme_secure_password
DB_NAME=app_prod
```

6. Commit fullstack setup:
```bash
git add . && git commit -m "chore: add docker-compose (dev/prod) and workspace config"
```

---

## Stage 4: Completion

Report to the user:
- Project structure overview
- Tell the user to begin development with `/sdd:dev [feature-name] [description]`.

---

**Start from Stage 0.**

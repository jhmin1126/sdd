#!/bin/bash
# Install backend dependencies

set -e

echo "=== Installing Backend Dependencies ==="

# Check if we're in backend directory
if [ ! -f "pyproject.toml" ]; then
    echo "✗ pyproject.toml not found. Run this script from backend directory."
    exit 1
fi

# Install core dependencies
echo ""
echo "Installing core dependencies..."
uv add fastapi uvicorn[standard] pydantic pydantic-settings \
  sqlalchemy[asyncio] asyncpg alembic \
  python-jose[cryptography] passlib[bcrypt] httpx

# Install dev dependencies
echo ""
echo "Installing dev dependencies..."
uv add --dev pytest pytest-asyncio pytest-cov ruff mypy

echo ""
echo "=== Dependencies Installed ==="
echo ""
echo "Installed packages:"
echo ""
echo "Core:"
echo "- FastAPI (web framework)"
echo "- Uvicorn (ASGI server)"
echo "- Pydantic + pydantic-settings (validation)"
echo "- SQLAlchemy[asyncio] + asyncpg (async ORM)"
echo "- Alembic (migrations)"
echo "- python-jose + passlib (auth)"
echo "- httpx (HTTP client)"
echo ""
echo "Dev:"
echo "- pytest + pytest-asyncio (testing)"
echo "- pytest-cov (coverage)"
echo "- ruff (linting)"
echo "- mypy (type checking)"

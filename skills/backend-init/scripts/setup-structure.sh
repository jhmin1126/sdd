#!/bin/bash
# Setup backend project structure

set -e

echo "=== Setting up Backend Structure ==="

# Check if we're in backend directory
if [ ! -f "pyproject.toml" ]; then
    echo "✗ pyproject.toml not found. Run this script from backend directory."
    exit 1
fi

# Create project structure
echo "Creating project directories..."

mkdir -p src/api/v1/endpoints
mkdir -p src/core
mkdir -p src/db
mkdir -p src/models
mkdir -p src/repositories
mkdir -p src/schemas
mkdir -p src/services

mkdir -p tests/api
mkdir -p tests/services
mkdir -p tests/repositories

mkdir -p scripts

# Create __init__.py files
echo "Creating __init__.py files..."
find src -type d -exec touch {}/__init__.py \;
touch tests/__init__.py

echo ""
echo "=== Backend Structure Created ==="
echo ""
echo "Directory structure:"
echo "src/"
echo "├── __init__.py"
echo "├── main.py              # FastAPI app entry"
echo "├── api/"
echo "│   ├── deps.py          # Dependency injection"
echo "│   └── v1/"
echo "│       ├── router.py    # Version router"
echo "│       └── endpoints/   # Domain endpoints"
echo "├── core/"
echo "│   ├── config.py        # Settings"
echo "│   ├── security.py      # Auth utilities"
echo "│   └── exceptions.py    # Custom exceptions"
echo "├── db/"
echo "│   ├── base.py          # SQLAlchemy Base"
echo "│   └── session.py       # Async session"
echo "├── models/              # SQLAlchemy models"
echo "├── repositories/        # Data access layer"
echo "├── schemas/             # Pydantic schemas"
echo "└── services/            # Business logic"
echo ""
echo "tests/"
echo "├── api/"
echo "├── services/"
echo "└── repositories/"

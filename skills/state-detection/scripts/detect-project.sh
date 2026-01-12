#!/bin/bash
# Project Type Detection - Detect frontend/backend structure
# Usage: bash detect-project.sh [--json]

set -e

HAS_FRONTEND=false
FRONTEND_PATH=""
HAS_BACKEND=false
BACKEND_PATH=""

# Frontend detection (Next.js)
if [ -f "frontend/package.json" ]; then
  HAS_FRONTEND=true
  FRONTEND_PATH="frontend"
elif [ -f "packages/web/package.json" ]; then
  HAS_FRONTEND=true
  FRONTEND_PATH="packages/web"
elif [ -f "package.json" ] && grep -q '"next"' package.json 2>/dev/null; then
  HAS_FRONTEND=true
  FRONTEND_PATH="."
fi

# Backend detection (FastAPI)
if [ -f "backend/pyproject.toml" ]; then
  HAS_BACKEND=true
  BACKEND_PATH="backend"
elif [ -f "services/api/pyproject.toml" ]; then
  HAS_BACKEND=true
  BACKEND_PATH="services/api"
elif [ -f "pyproject.toml" ] && grep -q "fastapi" pyproject.toml 2>/dev/null; then
  HAS_BACKEND=true
  BACKEND_PATH="."
fi

# Determine project type
if [ "$HAS_FRONTEND" = true ] && [ "$HAS_BACKEND" = true ]; then
  PROJECT_TYPE="fullstack"
elif [ "$HAS_FRONTEND" = true ]; then
  PROJECT_TYPE="frontend"
elif [ "$HAS_BACKEND" = true ]; then
  PROJECT_TYPE="backend"
else
  PROJECT_TYPE="unknown"
fi

# Output
if [ "$1" = "--json" ]; then
  cat <<EOF
{
  "project_type": "$PROJECT_TYPE",
  "has_frontend": $HAS_FRONTEND,
  "frontend_path": "$FRONTEND_PATH",
  "has_backend": $HAS_BACKEND,
  "backend_path": "$BACKEND_PATH"
}
EOF
else
  echo "PROJECT_TYPE=$PROJECT_TYPE"
  echo "HAS_FRONTEND=$HAS_FRONTEND"
  echo "FRONTEND_PATH=$FRONTEND_PATH"
  echo "HAS_BACKEND=$HAS_BACKEND"
  echo "BACKEND_PATH=$BACKEND_PATH"
fi

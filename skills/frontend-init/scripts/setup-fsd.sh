#!/bin/bash
# Setup Feature-Sliced Design structure for Next.js

set -e

echo "=== Setting up FSD Structure ==="

# Check if we're in frontend directory
if [ ! -f "package.json" ]; then
    echo "✗ package.json not found. Run this script from frontend directory."
    exit 1
fi

# Move src/app to app (Next.js App Router)
if [ -d "src/app" ] && [ ! -d "app" ]; then
    echo "Moving src/app to app..."
    mv src/app app
fi

# Create FSD directory structure
echo "Creating FSD directories..."

mkdir -p src/app          # FSD app layer (providers, styles)
mkdir -p src/pages        # Empty (Next.js uses /app)
mkdir -p src/widgets      # Large UI blocks
mkdir -p src/features     # User interactions
mkdir -p src/entities     # Business entities
mkdir -p src/shared/{api,ui,lib,config}  # Shared utilities

# Create pages directory at root to prevent Next.js pages routing
mkdir -p pages
echo "# Empty directory to prevent Next.js pages routing" > pages/README.md

# Create barrel exports
echo "Creating barrel exports..."
touch src/app/index.ts
touch src/shared/api/index.ts
touch src/shared/ui/index.ts
touch src/shared/lib/index.ts
touch src/shared/config/index.ts

echo ""
echo "=== FSD Structure Created ==="
echo ""
echo "Directory structure:"
echo "app/              # Next.js App Router"
echo "pages/            # Empty (prevent pages routing)"
echo "src/"
echo "├── app/          # FSD app layer (providers, styles)"
echo "├── pages/        # Empty"
echo "├── widgets/      # Large UI blocks"
echo "├── features/     # User interactions"
echo "├── entities/     # Business entities"
echo "└── shared/       # Reusable utilities"
echo "    ├── api/      # API client, generated types"
echo "    ├── ui/       # Shared components"
echo "    ├── lib/      # Utilities"
echo "    └── config/   # Constants, env"

#!/bin/bash
# Install frontend dependencies

set -e

echo "=== Installing Frontend Dependencies ==="

# Check if we're in frontend directory
if [ ! -f "package.json" ]; then
    echo "✗ package.json not found. Run this script from frontend directory."
    exit 1
fi

# Install Vitest and testing libraries
echo ""
echo "Installing Vitest and testing libraries..."
pnpm add -D vitest @vitejs/plugin-react jsdom \
  @testing-library/react @testing-library/dom \
  @testing-library/jest-dom @testing-library/user-event \
  vite-tsconfig-paths

# Install core dependencies
echo ""
echo "Installing core dependencies..."
pnpm add zustand @tanstack/react-query @tanstack/react-form zod ky

# Install Orval for API type generation
echo ""
echo "Installing Orval..."
pnpm add -D orval @orval/zod

echo ""
echo "=== Dependencies Installed ==="
echo ""
echo "Installed packages:"
echo "- Vitest + Testing Library (testing)"
echo "- Zustand (state management)"
echo "- TanStack Query (server state)"
echo "- TanStack Form (form management)"
echo "- Zod (validation)"
echo "- ky (HTTP client)"
echo "- Orval (API type generation)"

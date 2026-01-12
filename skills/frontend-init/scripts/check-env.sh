#!/bin/bash
# Frontend environment check script

set -e

echo "=== Frontend Environment Check ==="

# Check Node.js
if command -v node &> /dev/null; then
    NODE_VERSION=$(node -v)
    echo "✓ Node.js: $NODE_VERSION"
    
    # Check if version >= 22.18.0
    REQUIRED_VERSION="22.18.0"
    CURRENT_VERSION=$(echo "$NODE_VERSION" | sed 's/v//')
    if [ "$(printf '%s\n' "$REQUIRED_VERSION" "$CURRENT_VERSION" | sort -V | head -n1)" != "$REQUIRED_VERSION" ]; then
        echo "✗ Node.js version must be >= $REQUIRED_VERSION"
        exit 1
    fi
else
    echo "✗ Node.js not found. Please install Node.js >= 22.18.0"
    exit 1
fi

# Check pnpm
if command -v pnpm &> /dev/null; then
    PNPM_VERSION=$(pnpm -v)
    echo "✓ pnpm: $PNPM_VERSION"
else
    echo "✗ pnpm not found. Installing..."
    corepack enable
    corepack prepare pnpm@latest --activate
    echo "✓ pnpm installed"
fi

echo ""
echo "=== Environment OK ==="

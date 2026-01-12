#!/bin/bash
# Backend environment check script

set -e

echo "=== Backend Environment Check ==="

# Check Python
if command -v python3 &> /dev/null; then
    PYTHON_VERSION=$(python3 --version | cut -d' ' -f2)
    echo "✓ Python: $PYTHON_VERSION"
    
    # Check if version >= 3.12
    MAJOR=$(echo "$PYTHON_VERSION" | cut -d'.' -f1)
    MINOR=$(echo "$PYTHON_VERSION" | cut -d'.' -f2)
    if [ "$MAJOR" -lt 3 ] || ([ "$MAJOR" -eq 3 ] && [ "$MINOR" -lt 12 ]); then
        echo "✗ Python version must be >= 3.12"
        exit 1
    fi
else
    echo "✗ Python not found. Please install Python >= 3.12"
    exit 1
fi

# Check uv
if command -v uv &> /dev/null; then
    UV_VERSION=$(uv --version)
    echo "✓ uv: $UV_VERSION"
else
    echo "✗ uv not found. Installing..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
    echo "✓ uv installed"
    echo ""
    echo "Please restart your shell or run: source ~/.bashrc"
fi

echo ""
echo "=== Environment OK ==="

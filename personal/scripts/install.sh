#!/bin/bash
# Basic Memory Installation Script
# Installs Basic Memory using uv tool

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}=== Basic Memory Installation ===${NC}"

# Check if uv is installed
if ! command -v uv &> /dev/null; then
    echo -e "${YELLOW}uv is not installed. Installing uv...${NC}"
    curl -LsSf https://astral.sh/uv/install.sh | sh
    echo -e "${GREEN}uv installed successfully.${NC}"
else
    echo -e "${GREEN}uv is already installed: $(uv --version)${NC}"
fi

# Install Basic Memory
echo -e "${YELLOW}Installing Basic Memory...${NC}"
uv tool install basic-memory

# Verify installation
if command -v basic-memory &> /dev/null; then
    echo -e "${GREEN}Basic Memory installed successfully!${NC}"
    basic-memory --version
else
    echo -e "${RED}Failed to install Basic Memory.${NC}"
    exit 1
fi

# Create alias for convenience (optional)
echo ""
echo -e "${GREEN}Installation complete!${NC}"
echo -e "You can now run Basic Memory with:"
echo -e "  ${YELLOW}basic-memory${NC} or ${YELLOW}bm${NC}"
echo ""
echo -e "Next steps:"
echo -e "  1. Run ${YELLOW}./scripts/setup.sh${NC} to configure Basic Memory"
echo -e "  2. Set your ${YELLOW}OPENAI_API_KEY${NC} environment variable for semantic search"
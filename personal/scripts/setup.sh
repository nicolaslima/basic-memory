#!/bin/bash
# Basic Memory Setup Script
# Configures Basic Memory directories and environment variables

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${GREEN}=== Basic Memory Setup ===${NC}"

# Default directories
BASIC_MEMORY_HOME="${BASIC_MEMORY_HOME:-$HOME/basic-memory}"
BASIC_MEMORY_CONFIG="${BASIC_MEMORY_CONFIG:-$HOME/.basic-memory}"

echo -e "${BLUE}Configuration:${NC}"
echo -e "  Knowledge base: ${BASIC_MEMORY_HOME}"
echo -e "  Config directory: ${BASIC_MEMORY_CONFIG}"
echo ""

# Create knowledge base directory
echo -e "${YELLOW}Creating knowledge base directory...${NC}"
mkdir -p "$BASIC_MEMORY_HOME"
echo -e "${GREEN}Created: ${BASIC_MEMORY_HOME}${NC}"

# Create config directory with restricted permissions
echo -e "${YELLOW}Creating config directory...${NC}"
mkdir -p "$BASIC_MEMORY_CONFIG"
chmod 700 "$BASIC_MEMORY_CONFIG"
echo -e "${GREEN}Created: ${BASIC_MEMORY_CONFIG} (permissions: 700)${NC}"

# Check for OPENAI_API_KEY
echo ""
echo -e "${BLUE}Checking OpenAI API key...${NC}"
if [ -z "$OPENAI_API_KEY" ]; then
    echo -e "${YELLOW}WARNING: OPENAI_API_KEY is not set.${NC}"
    echo -e "  Semantic search will fall back to FastEmbed (local)."
    echo -e "  To enable OpenAI embeddings, set your API key:"
    echo -e "    ${YELLOW}export OPENAI_API_KEY='sk-...'${NC}"
    echo ""
    echo -e "  Add to your shell profile (~/.bashrc or ~/.zshrc):"
    echo -e "    ${YELLOW}echo 'export OPENAI_API_KEY=\"sk-...\"' >> ~/.zshrc${NC}"
    USE_OPENAI="false"
else
    echo -e "${GREEN}OPENAI_API_KEY is set.${NC}"
    USE_OPENAI="true"
fi

# Create initial config if it doesn't exist
CONFIG_FILE="$BASIC_MEMORY_CONFIG/config.json"
if [ ! -f "$CONFIG_FILE" ]; then
    echo -e "${YELLOW}Creating initial configuration...${NC}"
    cat > "$CONFIG_FILE" << EOF
{
  "projects": {
    "main": {
      "path": "${BASIC_MEMORY_HOME}"
    }
  },
  "default_project": "main"
}
EOF
    echo -e "${GREEN}Created: ${CONFIG_FILE}${NC}"
else
    echo -e "${GREEN}Configuration already exists: ${CONFIG_FILE}${NC}"
fi

# Sync initial content
echo ""
echo -e "${YELLOW}Running initial sync...${NC}"
if basic-memory sync 2>/dev/null; then
    echo -e "${GREEN}Initial sync complete.${NC}"
else
    echo -e "${YELLOW}Initial sync will complete on first MCP connection.${NC}"
fi

# Summary
echo ""
echo -e "${GREEN}=== Setup Complete ===${NC}"
echo ""
echo -e "Environment variables:"
echo -e "  ${BLUE}BASIC_MEMORY_HOME${NC}=${BASIC_MEMORY_HOME}"
echo -e "  ${BLUE}BASIC_MEMORY_CONFIG${NC}=${BASIC_MEMORY_CONFIG}"
if [ "$USE_OPENAI" = "true" ]; then
    echo -e "  ${BLUE}OPENAI_API_KEY${NC}=<set>"
fi
echo ""
echo -e "Next steps:"
echo -e "  1. Run ${YELLOW}./scripts/configure-mcp.sh${NC} to configure Claude Code"
echo -e "  2. Open ${YELLOW}${BASIC_MEMORY_HOME}${NC} in Obsidian (optional)"
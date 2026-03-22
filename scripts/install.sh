#!/bin/bash
# Basic Memory Personal Setup - Remote Installer
# Run with: curl -fsSL https://raw.githubusercontent.com/nicolaslima/basic-memory/main/scripts/install.sh | bash

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Repository info
REPO_OWNER="nicolaslima"
REPO_NAME="basic-memory"

echo -e "${GREEN}=== Basic Memory Personal Setup ===${NC}"
echo ""
echo -e "${BLUE}This script will:${NC}"
echo "  1. Install Basic Memory via uv"
echo "  2. Create knowledge base directory"
echo "  3. Configure environment variables"
echo "  4. Set up MCP for Claude Code"
echo ""

# Check for OpenAI API Key
if [ -z "$OPENAI_API_KEY" ]; then
    echo -e "${YELLOW}NOTE: OPENAI_API_KEY is not set.${NC}"
    echo -e "  Semantic search will use FastEmbed (local, free)."
    echo ""
    echo -e "  To use OpenAI embeddings, set your key:"
    echo -e "  ${BLUE}export OPENAI_API_KEY='sk-your-key-here'${NC}"
    echo ""
    read -p "Continue with FastEmbed? (Y/n) " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Nn]$ ]]; then
        echo "Please set OPENAI_API_KEY and run again."
        exit 1
    fi
    USE_OPENAI="false"
else
    echo -e "${GREEN}✓ OPENAI_API_KEY is set.${NC}"
    USE_OPENAI="true"
fi

# Step 1: Install uv if needed
echo ""
echo -e "${BLUE}Step 1: Installing uv...${NC}"
if command -v uv &> /dev/null; then
    echo -e "${GREEN}✓ uv already installed: $(uv --version)${NC}"
else
    curl -LsSf https://astral.sh/uv/install.sh | sh
    echo -e "${GREEN}✓ uv installed${NC}"
fi

# Step 2: Install Basic Memory
echo ""
echo -e "${BLUE}Step 2: Installing Basic Memory...${NC}"
if command -v basic-memory &> /dev/null; then
    echo -e "${GREEN}✓ Basic Memory already installed: $(basic-memory --version)${NC}"
else
    uv tool install basic-memory
    echo -e "${GREEN}✓ Basic Memory installed${NC}"
fi

# Step 3: Create directories
echo ""
echo -e "${BLUE}Step 3: Creating directories...${NC}"
BASIC_MEMORY_HOME="${BASIC_MEMORY_HOME:-$HOME/basic-memory}"
BASIC_MEMORY_CONFIG="${BASIC_MEMORY_CONFIG:-$HOME/.basic-memory}"

mkdir -p "$BASIC_MEMORY_HOME"
mkdir -p "$BASIC_MEMORY_CONFIG"
chmod 700 "$BASIC_MEMORY_CONFIG"
echo -e "${GREEN}✓ Created: $BASIC_MEMORY_HOME${NC}"
echo -e "${GREEN}✓ Created: $BASIC_MEMORY_CONFIG${NC}"

# Step 4: Create initial config
echo ""
echo -e "${BLUE}Step 4: Creating configuration...${NC}"
CONFIG_FILE="$BASIC_MEMORY_CONFIG/config.json"
if [ ! -f "$CONFIG_FILE" ]; then
    cat > "$CONFIG_FILE" << EOF
{
  "projects": {
    "main": {
      "path": "$BASIC_MEMORY_HOME"
    }
  },
  "default_project": "main",
  "semantic_search_enabled": true,
  "semantic_embedding_provider": "$([ "$USE_OPENAI" = "true" ] && echo "openai" || echo "fastembed")"
}
EOF
    echo -e "${GREEN}✓ Created: $CONFIG_FILE${NC}"
else
    echo -e "${GREEN}✓ Config exists: $CONFIG_FILE${NC}"
fi

# Step 5: Configure shell profile
echo ""
echo -e "${BLUE}Step 5: Configuring shell profile...${NC}"
SHELL_PROFILE=""
if [ -f "$HOME/.zshrc" ]; then
    SHELL_PROFILE="$HOME/.zshrc"
elif [ -f "$HOME/.bashrc" ]; then
    SHELL_PROFILE="$HOME/.bashrc"
fi

if [ -n "$SHELL_PROFILE" ]; then
    # Check if already configured
    if ! grep -q "BASIC_MEMORY_HOME" "$SHELL_PROFILE" 2>/dev/null; then
        echo "" >> "$SHELL_PROFILE"
        echo "# Basic Memory Configuration" >> "$SHELL_PROFILE"
        echo "export BASIC_MEMORY_HOME=\"$BASIC_MEMORY_HOME\"" >> "$SHELL_PROFILE"
        echo "export BASIC_MEMORY_SEMANTIC_SEARCH_ENABLED=true" >> "$SHELL_PROFILE"
        if [ "$USE_OPENAI" = "true" ]; then
            echo "export BASIC_MEMORY_SEMANTIC_EMBEDDING_PROVIDER=openai" >> "$SHELL_PROFILE"
        else
            echo "export BASIC_MEMORY_SEMANTIC_EMBEDDING_PROVIDER=fastembed" >> "$SHELL_PROFILE"
        fi
        echo -e "${GREEN}✓ Added to $SHELL_PROFILE${NC}"
    else
        echo -e "${GREEN}✓ Already configured in $SHELL_PROFILE${NC}"
    fi
fi

# Step 6: Configure MCP for Claude Code
echo ""
echo -e "${BLUE}Step 6: Configuring MCP for Claude Code...${NC}"
CLAUDE_DIR="$HOME/.claude"
CLAUDE_SETTINGS="$CLAUDE_DIR/settings.json"

mkdir -p "$CLAUDE_DIR"

if [ -f "$CLAUDE_SETTINGS" ]; then
    # Backup existing settings
    cp "$CLAUDE_SETTINGS" "$CLAUDE_SETTINGS.backup.$(date +%Y%m%d%H%M%S)"
    echo -e "${GREEN}✓ Backed up existing settings${NC}"
fi

# Use Python to merge JSON properly
if command -v python3 &> /dev/null; then
    python3 << 'PYEOF'
import json
import os

settings_path = os.path.expanduser("~/.claude/settings.json")

# Read existing settings
try:
    with open(settings_path, 'r') as f:
        settings = json.load(f)
except (FileNotFoundError, json.JSONDecodeError):
    settings = {}

# Ensure mcpServers exists
if "mcpServers" not in settings:
    settings["mcpServers"] = {}

# Add basic-memory MCP server
settings["mcpServers"]["basic-memory"] = {
    "command": "uvx",
    "args": ["basic-memory", "mcp"]
}

# Write back
with open(settings_path, 'w') as f:
    json.dump(settings, f, indent=2)

print("✓ MCP configured for Claude Code")
PYEOF
else
    echo -e "${YELLOW}Python 3 not found. Please configure MCP manually:${NC}"
    echo -e "  Add to ~/.claude/settings.json:"
    echo '  {"mcpServers": {"basic-memory": {"command": "uvx", "args": ["basic-memory", "mcp"]}}}'
fi

# Step 7: Run initial sync
echo ""
echo -e "${BLUE}Step 7: Running initial sync...${NC}"
basic-memory doctor 2>&1 || echo -e "${YELLOW}Doctor check completed${NC}"

# Summary
echo ""
echo -e "${GREEN}=== Installation Complete! ===${NC}"
echo ""
echo -e "${BLUE}Environment:${NC}"
echo "  BASIC_MEMORY_HOME: $BASIC_MEMORY_HOME"
echo "  BASIC_MEMORY_CONFIG: $BASIC_MEMORY_CONFIG"
if [ "$USE_OPENAI" = "true" ]; then
    echo "  EMBEDDING_PROVIDER: openai"
else
    echo "  EMBEDDING_PROVIDER: fastembed (local)"
fi
echo ""
echo -e "${BLUE}Next steps:${NC}"
echo "  1. Restart your shell or run: source $SHELL_PROFILE"
echo "  2. Restart Claude Code to load the MCP server"
echo "  3. Test by asking Claude: 'Create a note about my first memory'"
echo ""
echo -e "${BLUE}Optional:${NC}"
echo "  - Open $BASIC_MEMORY_HOME in Obsidian as a vault"
echo "  - View docs: https://github.com/$REPO_OWNER/$REPO_NAME/tree/main/personal/docs"
echo ""
echo -e "${GREEN}Done! Basic Memory is ready to use.${NC}"
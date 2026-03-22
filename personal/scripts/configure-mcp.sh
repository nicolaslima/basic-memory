#!/bin/bash
# Basic Memory MCP Configuration Script
# Configures Claude Code to use Basic Memory via MCP

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${GREEN}=== Basic Memory MCP Configuration ===${NC}"
echo ""

# Claude Code settings directory
CLAUDE_DIR="$HOME/.claude"
CLAUDE_SETTINGS="$CLAUDE_DIR/settings.json"

# Create Claude directory if it doesn't exist
mkdir -p "$CLAUDE_DIR"

# Check if settings.json exists
if [ -f "$CLAUDE_SETTINGS" ]; then
    echo -e "${BLUE}Found existing Claude Code settings.${NC}"

    # Check if basic-memory is already configured
    if grep -q "basic-memory" "$CLAUDE_SETTINGS" 2>/dev/null; then
        echo -e "${GREEN}Basic Memory is already configured in Claude Code.${NC}"
        echo -e "${YELLOW}To reconfigure, remove the 'basic-memory' entry from:${NC}"
        echo -e "  $CLAUDE_SETTINGS"
        exit 0
    fi

    # Backup existing settings
    cp "$CLAUDE_SETTINGS" "$CLAUDE_SETTINGS.backup"
    echo -e "${YELLOW}Backup created: $CLAUDE_SETTINGS.backup${NC}"
fi

# Create or update settings.json with Basic Memory MCP
echo -e "${YELLOW}Configuring Basic Memory MCP...${NC}"

# Check if we need to merge with existing settings
if [ -f "$CLAUDE_SETTINGS" ]; then
    # Use Python to merge JSON properly
    if command -v python3 &> /dev/null; then
        python3 << 'EOF'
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
    "args": ["basic-memory", "mcp"],
    "env": {}
}

# Write back
with open(settings_path, 'w') as f:
    json.dump(settings, f, indent=2)

print("Basic Memory MCP server added to Claude Code settings.")
EOF
    else
        echo -e "${RED}Python 3 is required to merge JSON settings.${NC}"
        echo -e "${YELLOW}Please manually add the following to $CLAUDE_SETTINGS:${NC}"
        echo ""
        cat << 'JSONEOF'
{
  "mcpServers": {
    "basic-memory": {
      "command": "uvx",
      "args": ["basic-memory", "mcp"]
    }
  }
}
JSONEOF
        exit 1
    fi
else
    # Create new settings file
    cat > "$CLAUDE_SETTINGS" << 'EOF'
{
  "mcpServers": {
    "basic-memory": {
      "command": "uvx",
      "args": ["basic-memory", "mcp"]
    }
  }
}
EOF
fi

echo -e "${GREEN}Configuration complete!${NC}"
echo ""
echo -e "${BLUE}Claude Code settings:${NC}"
echo -e "  $CLAUDE_SETTINGS"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo -e "  1. Restart Claude Code to load the MCP server"
echo -e "  2. Verify with: basic-memory doctor"
echo -e "  3. Test by asking Claude to 'create a note about test'"
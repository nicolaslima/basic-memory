#!/bin/bash
# Basic Memory Validation Script
# Validates that Basic Memory is correctly installed and configured

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

PASS=0
FAIL=0

check_pass() {
    echo -e "${GREEN}✓${NC} $1"
    ((PASS++))
}

check_fail() {
    echo -e "${RED}✗${NC} $1"
    ((FAIL++))
}

check_warn() {
    echo -e "${YELLOW}!${NC} $1"
}

echo -e "${BLUE}=== Basic Memory Validation ===${NC}"
echo ""

# Check 1: Basic Memory is installed
echo -e "${BLUE}Checking installation...${NC}"
if command -v basic-memory &> /dev/null; then
    check_pass "Basic Memory is installed: $(basic-memory --version)"
else
    check_fail "Basic Memory is not installed"
    echo -e "  ${YELLOW}Run: uv tool install basic-memory${NC}"
fi

# Check 2: uv is installed
if command -v uv &> /dev/null; then
    check_pass "uv is installed: $(uv --version)"
else
    check_fail "uv is not installed"
    echo -e "  ${YELLOW}Run: curl -LsSf https://astral.sh/uv/install.sh | sh${NC}"
fi

echo ""

# Check 3: Config directory exists
echo -e "${BLUE}Checking configuration...${NC}"
BASIC_MEMORY_CONFIG="${BASIC_MEMORY_CONFIG:-$HOME/.basic-memory}"
if [ -d "$BASIC_MEMORY_CONFIG" ]; then
    check_pass "Config directory exists: $BASIC_MEMORY_CONFIG"
    # Check permissions
    if [ "$(stat -f %a "$BASIC_MEMORY_CONFIG" 2>/dev/null || stat -c %a "$BASIC_MEMORY_CONFIG")" = "700" ]; then
        check_pass "Config directory permissions: 700"
    else
        check_warn "Config directory should have permissions 700"
    fi
else
    check_fail "Config directory missing: $BASIC_MEMORY_CONFIG"
fi

# Check 4: Knowledge base directory exists
BASIC_MEMORY_HOME="${BASIC_MEMORY_HOME:-$HOME/basic-memory}"
if [ -d "$BASIC_MEMORY_HOME" ]; then
    check_pass "Knowledge base directory exists: $BASIC_MEMORY_HOME"
else
    check_fail "Knowledge base directory missing: $BASIC_MEMORY_HOME"
fi

# Check 5: Config file exists
CONFIG_FILE="$BASIC_MEMORY_CONFIG/config.json"
if [ -f "$CONFIG_FILE" ]; then
    check_pass "Config file exists: $CONFIG_FILE"
else
    check_warn "Config file missing (will be created on first run)"
fi

echo ""

# Check 6: OpenAI API key for semantic search
echo -e "${BLUE}Checking semantic search...${NC}"
if [ -n "$OPENAI_API_KEY" ]; then
    check_pass "OPENAI_API_KEY is set (semantic search enabled)"
else
    check_warn "OPENAI_API_KEY not set"
    echo -e "  ${YELLOW}Semantic search will use FastEmbed (local)${NC}"
    echo -e "  ${YELLOW}To enable OpenAI embeddings: export OPENAI_API_KEY='sk-...'${NC}"
fi

# Check 7: Database exists (after first sync)
DB_FILE="$BASIC_MEMORY_CONFIG/basic-memory.db"
if [ -f "$DB_FILE" ]; then
    check_pass "Database exists: $DB_FILE"
else
    check_warn "Database not yet created (run basic-memory sync)"
fi

echo ""

# Check 8: MCP configuration for Claude Code
echo -e "${BLUE}Checking MCP configuration...${NC}"
CLAUDE_SETTINGS="$HOME/.claude/settings.json"
if [ -f "$CLAUDE_SETTINGS" ]; then
    if grep -q "basic-memory" "$CLAUDE_SETTINGS" 2>/dev/null; then
        check_pass "Claude Code MCP configured"
    else
        check_warn "Claude Code MCP not configured"
        echo -e "  ${YELLOW}Run: ./scripts/configure-mcp.sh${NC}"
    fi
else
    check_warn "Claude Code settings not found"
    echo -e "  ${YELLOW}Run: ./scripts/configure-mcp.sh${NC}"
fi

# Check 9: Obsidian integration (optional)
echo ""
echo -e "${BLUE}Checking Obsidian integration...${NC}"
if [ -d "$BASIC_MEMORY_HOME" ]; then
    check_pass "Knowledge base ready for Obsidian"
    echo -e "  ${BLUE}To use with Obsidian:${NC}"
    echo -e "  1. Open Obsidian"
    echo -e "  2. Open folder as vault: $BASIC_MEMORY_HOME"
else
    check_warn "Knowledge base directory not found"
fi

# Summary
echo ""
echo -e "${BLUE}=== Validation Summary ===${NC}"
echo -e "Passed: ${GREEN}${PASS}${NC}"
echo -e "Failed: ${RED}${FAIL}${NC}"
echo ""

if [ $FAIL -eq 0 ]; then
    echo -e "${GREEN}All critical checks passed!${NC}"
    echo ""
    echo -e "To test Basic Memory:"
    echo -e "  ${YELLOW}basic-memory sync${NC}"
    echo -e "  ${YELLOW}basic-memory status${NC}"
    exit 0
else
    echo -e "${RED}Some checks failed. Please fix the issues above.${NC}"
    exit 1
fi
# Basic Memory - Personal Setup

Quick setup guide for running Basic Memory locally on your machine.

## Prerequisites

- **Python 3.12+** (handled by uv)
- **uv** - Fast Python package installer
- **OpenAI API Key** (optional, for semantic search)

## Quick Start

### 1. Install Basic Memory

```bash
# Install uv (if not already installed)
curl -LsSf https://astral.sh/uv/install.sh | sh

# Install Basic Memory
uv tool install basic-memory
```

### 2. Run Setup

```bash
cd personal

# Install Basic Memory
./scripts/install.sh

# Configure directories and environment
./scripts/setup.sh

# Configure MCP for Claude Code
./scripts/configure-mcp.sh

# Validate installation
./scripts/validate.sh
```

### 3. Set Environment Variables (Optional)

For OpenAI embeddings (recommended for semantic search):

```bash
# Add to your shell profile (~/.bashrc or ~/.zshrc)
export OPENAI_API_KEY='sk-your-api-key-here'
export BASIC_MEMORY_SEMANTIC_EMBEDDING_PROVIDER='openai'
```

Without `OPENAI_API_KEY`, Basic Memory uses FastEmbed (local embeddings).

### 4. Restart Claude Code

Restart Claude Code to load the MCP server:

```bash
# In Claude Code, restart the session
# or close and reopen Claude Code
```

## Directory Structure

```
personal/
├── scripts/
│   ├── install.sh        # Install Basic Memory
│   ├── setup.sh          # Configure directories
│   ├── configure-mcp.sh  # Configure Claude Code
│   └── validate.sh       # Validate installation
├── config/
│   ├── config.toml       # Configuration template
│   └── claude-settings.json  # MCP settings template
└── docs/
    ├── how-to/
    │   ├── configure-mcp.md
    │   └── integrate-obsidian.md
    ├── tutorials/
    │   └── getting-started.md
    ├── reference/
    │   ├── configuration.md
    │   └── environment.md
    └── explanation/
        └── architecture.md
```

## Knowledge Base

Your notes are stored in `~/basic-memory/` by default:

```
~/basic-memory/
├── index.md              # Knowledge index
├── people/               # People notes
├── projects/             # Project notes
├── concepts/             # Concept notes
└── conversations/        # Conversation logs
```

## Using with Obsidian

1. Open Obsidian
2. Click "Open folder as vault"
3. Select `~/basic-memory/`

See [Integrate with Obsidian](docs/how-to/integrate-obsidian.md) for details.

## Troubleshooting

### Basic Memory Not Found

```bash
# Verify installation
basic-memory --version

# Reinstall if needed
uv tool install basic-memory --force
```

### MCP Not Working in Claude Code

```bash
# Check Claude Code settings
cat ~/.claude/settings.json

# Re-run configuration
./scripts/configure-mcp.sh

# Restart Claude Code
```

### Semantic Search Not Working

```bash
# Check if OpenAI API key is set
echo $OPENAI_API_KEY

# Set the key
export OPENAI_API_KEY='sk-your-api-key-here'

# Or use local embeddings (fallback)
# No configuration needed - FastEmbed is auto-installed
```

## Next Steps

- Read [Getting Started](docs/tutorials/getting-started.md)
- Learn about [Configuration Options](docs/reference/configuration.md)
- Understand [Environment Variables](docs/reference/environment.md)
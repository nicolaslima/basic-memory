# Configuring MCP for AI Assistants

This guide explains how to configure Basic Memory with various AI assistants that support the Model Context Protocol (MCP).

## Claude Code

### Automatic Configuration

Run the included configuration script:

```bash
cd personal
./scripts/configure-mcp.sh
```

### Manual Configuration

Add the following to `~/.claude/settings.json`:

```json
{
  "mcpServers": {
    "basic-memory": {
      "command": "uvx",
      "args": ["basic-memory", "mcp"],
      "env": {
        "BASIC_MEMORY_HOME": "~/basic-memory",
        "BASIC_MEMORY_SEMANTIC_SEARCH_ENABLED": "true",
        "BASIC_MEMORY_SEMANTIC_EMBEDDING_PROVIDER": "openai"
      }
    }
  }
}
```

### Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `BASIC_MEMORY_HOME` | Knowledge base directory | `~/basic-memory` |
| `BASIC_MEMORY_SEMANTIC_SEARCH_ENABLED` | Enable semantic search | `true` |
| `BASIC_MEMORY_SEMANTIC_EMBEDDING_PROVIDER` | Embedding provider (`openai` or `fastembed`) | `openai` if `OPENAI_API_KEY` is set, otherwise `fastembed` |

## Codex CLI (OpenAI)

### Configuration

Add the following to your Codex CLI configuration:

```json
{
  "mcpServers": {
    "basic-memory": {
      "command": "uvx",
      "args": ["basic-memory", "mcp"]
    }
  }
}
```

The configuration file location varies by platform:
- macOS: `~/.config/codex/config.json`
- Linux: `~/.config/codex/config.json`
- Windows: `%APPDATA%\codex\config.json`

## Verifying the Configuration

After configuring your AI assistant:

1. Restart the assistant application
2. Verify Basic Memory is recognized:
   ```bash
   basic-memory doctor
   ```
3. Test by asking your assistant to create a note:
   > "Create a note about testing the Basic Memory setup"

## Troubleshooting

### MCP Server Not Found

If your assistant can't find the MCP server:

1. Ensure `uv` is installed: `uv --version`
2. Install Basic Memory: `uv tool install basic-memory`
3. Verify installation: `basic-memory --version`

### Semantic Search Not Working

If semantic search returns errors:

1. Check `OPENAI_API_KEY` is set for OpenAI embeddings
2. For local embeddings, ensure FastEmbed is available (auto-installed)
3. Check logs: `~/.basic-memory/logs/basic-memory.log`

### Permission Denied

If you get permission errors:

1. Check config directory permissions: `chmod 700 ~/.basic-memory`
2. Ensure knowledge base directory is writable: `ls -la ~/basic-memory`
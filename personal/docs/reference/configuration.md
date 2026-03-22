# Configuration Reference

Complete reference for Basic Memory configuration options.

## Configuration File

Basic Memory uses a JSON configuration file located at:

- `~/.basic-memory/config.json` (primary)
- `BASIC_MEMORY_CONFIG` environment variable (override)

## Configuration Structure

```json
{
  "projects": {
    "main": {
      "path": "/Users/username/basic-memory"
    }
  },
  "default_project": "main"
}
```

### Project Configuration

| Option | Type | Description | Default |
|--------|------|-------------|---------|
| `projects` | object | Map of project names to paths | `{}` |
| `default_project` | string | Default project name | `"main"` |

## Environment Variables

### Core Settings

| Variable | Description | Default |
|----------|-------------|---------|
| `BASIC_MEMORY_HOME` | Knowledge base directory | `~/basic-memory` |
| `BASIC_MEMORY_CONFIG` | Config directory | `~/.basic-memory` |

### Database Settings

| Variable | Description | Default |
|----------|-------------|---------|
| `BASIC_MEMORY_DB_PATH` | Database file path | `~/.basic-memory/basic-memory.db` |
| `BASIC_MEMORY_DB_TYPE` | Database type (`sqlite`) | `sqlite` |

### Semantic Search Settings

| Variable | Description | Default |
|----------|-------------|---------|
| `BASIC_MEMORY_SEMANTIC_SEARCH_ENABLED` | Enable semantic search | `true` |
| `BASIC_MEMORY_SEMANTIC_EMBEDDING_PROVIDER` | Embedding provider (`openai` or `fastembed`) | Auto-detected |
| `OPENAI_API_KEY` | OpenAI API key for embeddings | - |

### Logging Settings

| Variable | Description | Default |
|----------|-------------|---------|
| `BASIC_MEMORY_LOG_LEVEL` | Log level (`debug`, `info`, `warning`, `error`) | `info` |
| `BASIC_MEMORY_LOG_FILE` | Log file path | `~/.basic-memory/logs/basic-memory.log` |

## Semantic Search Configuration

### OpenAI Embeddings

```bash
export BASIC_MEMORY_SEMANTIC_EMBEDDING_PROVIDER=openai
export OPENAI_API_KEY=sk-your-key-here
```

- Model: `text-embedding-3-small`
- Dimensions: 1536
- Cost: ~$0.02 per 1M tokens

### FastEmbed (Local)

```bash
export BASIC_MEMORY_SEMANTIC_EMBEDDING_PROVIDER=fastembed
# No API key required
```

- Model: `BAAI/bge-small-en-v1.5`
- Dimensions: 384
- Cost: Free (runs locally)

## Project Management

### List Projects

```bash
basic-memory project list
```

### Add Project

```bash
basic-memory project add "work" ~/work-notes
```

### Set Default Project

```bash
basic-memory project default work
```

### Project Info

```bash
basic-memory project info
```

## Sync Configuration

### File Watching

Basic Memory watches for file changes by default:

```bash
# Enable file watching (default)
export BASIC_MEMORY_SYNC_WATCH=true

# Disable file watching
export BASIC_MEMORY_SYNC_WATCH=false
```

### Sync Commands

```bash
# Full sync
basic-memory sync

# Check status
basic-memory status

# Doctor (health check)
basic-memory doctor
```

## MCP Server Configuration

### Claude Code Settings

`~/.claude/settings.json`:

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

### Environment Variables in MCP

Pass environment variables through the `env` object:

```json
{
  "env": {
    "OPENAI_API_KEY": "sk-your-key-here",
    "BASIC_MEMORY_LOG_LEVEL": "debug"
  }
}
```

## Database Location

### SQLite (Default)

```bash
# Default location
~/.basic-memory/basic-memory.db

# Custom location
export BASIC_MEMORY_DB_PATH=/custom/path/basic-memory.db
```

## Logging

### Log Levels

- `debug`: Detailed debugging information
- `info`: General information (default)
- `warning`: Warning messages
- `error`: Error messages only

### Log Location

```bash
# Default
~/.basic-memory/logs/basic-memory.log

# Custom
export BASIC_MEMORY_LOG_FILE=/custom/path/basic-memory.log
```
# Environment Variables Reference

Complete reference for all Basic Memory environment variables.

## Core Variables

### BASIC_MEMORY_HOME

Knowledge base directory where notes are stored.

| Property | Value |
|----------|-------|
| Default | `~/basic-memory` |
| Type | Path |
| Required | No |

```bash
export BASIC_MEMORY_HOME=~/my-knowledge-base
```

### BASIC_MEMORY_CONFIG

Configuration directory where settings are stored.

| Property | Value |
|----------|-------|
| Default | `~/.basic-memory` |
| Type | Path |
| Required | No |

```bash
export BASIC_MEMORY_CONFIG=~/.config/basic-memory
```

## Database Variables

### BASIC_MEMORY_DB_PATH

Path to the SQLite database file.

| Property | Value |
|----------|-------|
| Default | `~/.basic-memory/basic-memory.db` |
| Type | Path |
| Required | No |

```bash
export BASIC_MEMORY_DB_PATH=/custom/path/basic-memory.db
```

### BASIC_MEMORY_DB_TYPE

Database type (currently only SQLite supported).

| Property | Value |
|----------|-------|
| Default | `sqlite` |
| Type | String |
| Options | `sqlite` |
| Required | No |

```bash
export BASIC_MEMORY_DB_TYPE=sqlite
```

## Semantic Search Variables

### BASIC_MEMORY_SEMANTIC_SEARCH_ENABLED

Enable or disable semantic search.

| Property | Value |
|----------|-------|
| Default | `true` |
| Type | Boolean |
| Options | `true`, `false` |
| Required | No |

```bash
export BASIC_MEMORY_SEMANTIC_SEARCH_ENABLED=true
```

### BASIC_MEMORY_SEMANTIC_EMBEDDING_PROVIDER

Embedding provider for semantic search.

| Property | Value |
|----------|-------|
| Default | `openai` if `OPENAI_API_KEY` set, else `fastembed` |
| Type | String |
| Options | `openai`, `fastembed` |
| Required | No |

```bash
# Use OpenAI embeddings (requires API key)
export BASIC_MEMORY_SEMANTIC_EMBEDDING_PROVIDER=openai
export OPENAI_API_KEY=sk-your-key-here

# Use local FastEmbed (no API key required)
export BASIC_MEMORY_SEMANTIC_EMBEDDING_PROVIDER=fastembed
```

### OPENAI_API_KEY

OpenAI API key for embeddings. Required if using `openai` provider.

| Property | Value |
|----------|-------|
| Default | None |
| Type | String |
| Format | `sk-...` |
| Required | Only if using OpenAI embeddings |

```bash
export OPENAI_API_KEY=sk-proj-your-key-here
```

### BASIC_MEMORY_OPENAI_MODEL

OpenAI embedding model to use.

| Property | Value |
|----------|-------|
| Default | `text-embedding-3-small` |
| Type | String |
| Options | `text-embedding-3-small`, `text-embedding-3-large` |
| Required | No |

```bash
export BASIC_MEMORY_OPENAI_MODEL=text-embedding-3-large
```

## Logging Variables

### BASIC_MEMORY_LOG_LEVEL

Logging verbosity level.

| Property | Value |
|----------|-------|
| Default | `info` |
| Type | String |
| Options | `debug`, `info`, `warning`, `error` |
| Required | No |

```bash
# Enable debug logging
export BASIC_MEMORY_LOG_LEVEL=debug
```

### BASIC_MEMORY_LOG_FILE

Path to the log file.

| Property | Value |
|----------|-------|
| Default | `~/.basic-memory/logs/basic-memory.log` |
| Type | Path |
| Required | No |

```bash
export BASIC_MEMORY_LOG_FILE=/var/log/basic-memory.log
```

## Sync Variables

### BASIC_MEMORY_SYNC_WATCH

Enable file system watching for automatic sync.

| Property | Value |
|----------|-------|
| Default | `true` |
| Type | Boolean |
| Options | `true`, `false` |
| Required | No |

```bash
# Disable file watching
export BASIC_MEMORY_SYNC_WATCH=false
```

### BASIC_MEMORY_SYNC_DEBOUNCE_MS

Debounce time for file changes in milliseconds.

| Property | Value |
|----------|-------|
| Default | `500` |
| Type | Integer |
| Required | No |

```bash
# Increase debounce for slower file systems
export BASIC_MEMORY_SYNC_DEBOUNCE_MS=1000
```

## Testing Variables

### BASIC_MEMORY_FORCE_LOCAL

Force local routing even in cloud mode (for development).

| Property | Value |
|----------|-------|
| Default | `false` |
| Type | Boolean |
| Required | No |

```bash
export BASIC_MEMORY_FORCE_LOCAL=true
```

### BASIC_MEMORY_TEST_POSTGRES

Use PostgreSQL for testing (requires Docker).

| Property | Value |
|----------|-------|
| Default | `false` |
| Type | Boolean |
| Required | No |

```bash
export BASIC_MEMORY_TEST_POSTGRES=true
```

## Quick Reference

| Variable | Default | Description |
|----------|---------|-------------|
| `BASIC_MEMORY_HOME` | `~/basic-memory` | Knowledge base directory |
| `BASIC_MEMORY_CONFIG` | `~/.basic-memory` | Config directory |
| `BASIC_MEMORY_DB_PATH` | `~/.basic-memory/basic-memory.db` | Database file |
| `BASIC_MEMORY_SEMANTIC_SEARCH_ENABLED` | `true` | Enable semantic search |
| `BASIC_MEMORY_SEMANTIC_EMBEDDING_PROVIDER` | Auto | Embedding provider |
| `OPENAI_API_KEY` | - | OpenAI API key |
| `BASIC_MEMORY_LOG_LEVEL` | `info` | Log level |
| `BASIC_MEMORY_SYNC_WATCH` | `true` | File watching |

## Shell Configuration

Add to your shell profile:

**~/.bashrc** or **~/.zshrc:**

```bash
# Basic Memory Configuration
export BASIC_MEMORY_HOME=~/basic-memory
export BASIC_MEMORY_SEMANTIC_SEARCH_ENABLED=true
export BASIC_MEMORY_SEMANTIC_EMBEDDING_PROVIDER=openai
export OPENAI_API_KEY=sk-your-key-here
```
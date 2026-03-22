# Getting Started with Basic Memory

This tutorial will help you set up and start using Basic Memory for persistent knowledge management with AI assistants.

## What You'll Learn

- Install and configure Basic Memory
- Create and organize notes
- Use semantic search
- Integrate with Claude Code and Obsidian

## Prerequisites

- macOS, Linux, or Windows with WSL
- A terminal application
- An OpenAI API key (optional, for semantic search)

## Step 1: Install Basic Memory

### Install uv

uv is a fast Python package installer. Install it first:

**macOS/Linux:**
```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

**Windows (PowerShell):**
```powershell
irm https://astral.sh/uv/install.ps1 | iex
```

### Install Basic Memory

```bash
uv tool install basic-memory
```

Verify the installation:

```bash
basic-memory --version
```

## Step 2: Configure Basic Memory

### Create the Knowledge Base

Basic Memory stores notes in a directory on your computer:

```bash
# Create the default knowledge base directory
mkdir -p ~/basic-memory

# Create the config directory
mkdir -p ~/.basic-memory
chmod 700 ~/.basic-memory
```

### Set Environment Variables

For semantic search with OpenAI embeddings, set your API key:

```bash
# Add to ~/.bashrc or ~/.zshrc
export OPENAI_API_KEY='sk-your-api-key-here'
export BASIC_MEMORY_SEMANTIC_SEARCH_ENABLED='true'
export BASIC_MEMORY_SEMANTIC_EMBEDDING_PROVIDER='openai'
```

Then reload your shell:

```bash
source ~/.zshrc  # or ~/.bashrc
```

### Verify Configuration

```bash
basic-memory doctor
```

This checks:
- Installation integrity
- Configuration files
- Database status
- MCP configuration

## Step 3: Configure Claude Code

### Add MCP Server

Edit `~/.claude/settings.json`:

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

### Restart Claude Code

Close and reopen Claude Code to load the MCP server.

## Step 4: Create Your First Note

### Via Claude Code

Ask Claude to create a note:

> "Create a note about machine learning basics. Include observations about supervised learning, unsupervised learning, and reinforcement learning."

Claude will:
1. Create `~/basic-memory/machine-learning-basics.md`
2. Index the content for semantic search
3. Add relations to related concepts

### Via Command Line

```bash
# Sync files to database
basic-memory sync

# Check status
basic-memory status
```

### Via Obsidian

1. Open Obsidian
2. Open folder as vault: `~/basic-memory`
3. Create a new note
4. Basic Memory auto-syncs changes

## Step 5: Search Your Knowledge

### Semantic Search

Ask Claude:

> "What do I know about machine learning?"

Claude searches your knowledge base semantically, finding related concepts even without exact keyword matches.

### Keyword Search

```bash
# Via CLI
basic-memory search "machine learning"
```

## Step 6: Organize Your Knowledge

### Directory Structure

Organize notes into directories:

```
~/basic-memory/
├── people/           # Notes about people
│   └── john-doe.md
├── projects/         # Project notes
│   └── my-app/
│       ├── overview.md
│       └── tasks.md
├── concepts/         # Concept definitions
│   └── api-design.md
└── meetings/         # Meeting notes
    └── 2024-01-15-standup.md
```

### Use WikiLinks

Link notes together:

```markdown
# Project Overview

Related to [[john-doe]] and [[api-design]].

## Tasks
- See [[tasks]]
```

## Step 7: Use with Obsidian (Optional)

### Open as Vault

1. Open Obsidian
2. Click "Open folder as vault"
3. Select `~/basic-memory`

### Features

- Graph view shows connections
- Local search (basic keyword matching)
- Edit notes in a beautiful interface

## What's Next?

- Read about [Configuration Options](../reference/configuration.md)
- Learn about [Environment Variables](../reference/environment.md)
- Understand [Architecture](../explanation/architecture.md)
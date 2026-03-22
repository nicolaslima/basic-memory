# Basic Memory Architecture

Understanding how Basic Memory works under the hood.

## Overview

Basic Memory is a local-first knowledge management system built on the Model Context Protocol (MCP). It enables AI assistants to read and write to a local knowledge base stored as Markdown files.

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                              Basic Memory Architecture                      │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│    ┌──────────────┐     ┌──────────────┐     ┌──────────────┐             │
│    │  Claude Code │     │   Codex CLI  │     │   Obsidian   │             │
│    │   (AI App)   │     │  (AI App)    │     │  (Editor)    │             │
│    └──────┬───────┘     └──────┬───────┘     └──────┬───────┘             │
│           │                    │                    │                      │
│           │     MCP Protocol   │                    │                      │
│           └────────────────────┼────────────────────┘                      │
│                                │                                           │
│                                ▼                                           │
│                    ┌───────────────────────┐                               │
│                    │    MCP Server         │                               │
│                    │  (basic-memory mcp)   │                               │
│                    └───────────┬───────────┘                               │
│                                │                                           │
│                                ▼                                           │
│    ┌───────────────────────────────────────────────────────────────┐       │
│    │                      Core Services                             │       │
│    │  ┌─────────────┐  ┌─────────────┐  ┌─────────────────────┐   │       │
│    │  │   Sync      │  │   Search    │  │  Semantic Search    │   │       │
│    │  │  Service    │  │  Service    │  │  (OpenAI/FastEmbed) │   │       │
│    │  └─────────────┘  └─────────────┘  └─────────────────────┘   │       │
│    └───────────────────────────────────────────────────────────────┘       │
│                                │                                           │
│                                ▼                                           │
│    ┌───────────────────────────────────────────────────────────────┐       │
│    │                      Storage Layer                             │       │
│    │  ┌─────────────┐  ┌─────────────┐  ┌─────────────────────┐   │       │
│    │  │  Markdown   │  │   SQLite    │  │  Vector Store       │   │       │
│    │  │   Files     │  │  Database   │  │  (sqlite-vec)       │   │       │
│    │  └─────────────┘  └─────────────┘  └─────────────────────┘   │       │
│    └───────────────────────────────────────────────────────────────┘       │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

## Components

### 1. MCP Server

The MCP server exposes Basic Memory tools to AI assistants:

- **write_note**: Create or update notes
- **read_note**: Read note content
- **search_notes**: Search by keywords or semantics
- **build_context**: Navigate knowledge graph
- **list_directory**: Browse directories
- **delete_note**: Remove notes

### 2. Sync Service

Monitors file changes and keeps the database in sync:

- **File Watcher**: Watches `BASIC_MEMORY_HOME` for changes
- **File Parser**: Parses Markdown into entities, observations, relations
- **Database Sync**: Updates SQLite with parsed content
- **Vector Index**: Generates embeddings for semantic search

### 3. Search Service

Provides multiple search modes:

- **Full-text Search**: SQLite FTS5 for keyword matching
- **Semantic Search**: Vector similarity with embeddings
- **Hybrid Search**: Combines both modes for best results

### 4. Storage Layer

Three-tier storage system:

| Layer | Technology | Purpose |
|-------|------------|---------|
| Markdown | Files on disk | Source of truth |
| SQLite | sqlite + sqlite-vec | Indexing and search |
| Vectors | 384/1536 dimensions | Semantic embeddings |

## Knowledge Structure

Basic Memory represents knowledge in a structured format:

### Entity

A markdown file representing a concept, person, or topic:

```markdown
---
title: Machine Learning
permalink: machine-learning
created: 2024-01-15
modified: 2024-01-15
tags:
  - ai
  - technology
---

# Machine Learning

- [definition] A subset of AI that enables systems to learn from data
- [category] Artificial Intelligence
- [importance] High

## Relations

- subset_of [[Artificial Intelligence]]
- includes [[Deep Learning]]
- applied_in [[Computer Vision]]
- applied_in [[Natural Language Processing]]
```

### Observation

A categorized fact about an entity:

```markdown
- [category] content here
```

Categories help organize information:
- `definition`: What something is
- `example`: An example of the concept
- `note`: General information
- `todo`: Action items
- `question`: Open questions

### Relation

A link between entities:

```markdown
- relation_type [[Target Entity]]
```

Common relation types:
- `subset_of`: Hierarchical relationship
- `related_to`: General connection
- `depends_on`: Dependency
- `created_by`: Attribution

## Semantic Search

### How It Works

1. **Embedding Generation**: Content is converted to vectors
2. **Vector Storage**: Stored in sqlite-vec extension
3. **Query Processing**: Query is embedded
4. **Similarity Search**: Finds closest vectors
5. **Result Ranking**: Combines with full-text search

### Provider Comparison

| Provider | Model | Dimensions | Cost | Quality |
|----------|-------|------------|------|---------|
| OpenAI | text-embedding-3-small | 1536 | ~$0.02/1M tokens | High |
| FastEmbed | bge-small-en-v1.5 | 384 | Free | Medium |

### Choosing a Provider

**Use OpenAI when:**
- Quality is critical
- API budget available
- Best semantic understanding needed

**Use FastEmbed when:**
- No internet access
- Privacy concerns
- Cost-free operation needed

## Data Flow

### Writing a Note

```
AI Assistant
    │
    ▼
MCP Tool: write_note
    │
    ▼
Sync Service
    │
    ├──▶ Write Markdown File
    │
    ├──▶ Update SQLite Index
    │
    └──▶ Generate Embeddings
            │
            ▼
        Vector Store
```

### Searching

```
AI Assistant
    │
    ▼
MCP Tool: search_notes
    │
    ▼
Search Service
    │
    ├──▶ Embed Query (if semantic)
    │
    ├──▶ Full-text Search
    │
    └──▶ Vector Similarity
            │
            ▼
        Combine & Rank
            │
            ▼
        Return Results
```

## File Organization

Recommended directory structure:

```
basic-memory/
├── index.md              # Knowledge index
├── people/               # People notes
│   ├── john-doe.md
│   └── jane-smith.md
├── projects/             # Project notes
│   ├── project-a/
│   │   ├── overview.md
│   │   └── tasks.md
│   └── project-b/
├── concepts/             # Concept definitions
│   ├── api-design.md
│   └── microservices.md
├── meetings/             # Meeting notes
│   └── 2024-01-15-standup.md
└── conversations/        # Conversation logs
    └── 2024-01-15-topic.md
```

## Security Considerations

### Local Storage

All data is stored locally:
- No cloud sync (by default)
- No external API calls (with FastEmbed)
- Full control over your data

### API Keys

When using OpenAI embeddings:
- API key is stored in environment variable
- Never written to disk permanently
- Can be rotated at any time

### File Permissions

Config directory should have restricted permissions:

```bash
chmod 700 ~/.basic-memory
```
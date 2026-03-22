## ADDED Requirements

### Requirement: Basic Memory Installation

The system SHALL install Basic Memory using `uv tool install basic-memory` on the local machine.

#### Scenario: Fresh installation
- **WHEN** user runs the setup script
- **THEN** Basic Memory is installed via uv tool
- **AND** the installation is verified with `basic-memory --version`

#### Scenario: Upgrade existing installation
- **WHEN** user runs the setup script with existing Basic Memory
- **THEN** Basic Memory is upgraded to the latest version
- **AND** existing configuration is preserved

### Requirement: Configuration Directory

The system SHALL create the Basic Memory configuration directory at `~/.basic-memory/` with proper permissions.

#### Scenario: Create config directory
- **WHEN** setup script is executed
- **THEN** directory `~/.basic-memory/` is created
- **AND** permissions are set to 700 (user only)

### Requirement: Knowledge Base Directory

The system SHALL create the knowledge base directory at `~/basic-memory/` for storing markdown notes.

#### Scenario: Create knowledge directory
- **WHEN** setup script is executed
- **THEN** directory `~/basic-memory/` is created
- **AND** Basic Memory syncs this directory on first run

### Requirement: OpenAI Embeddings Configuration

The system SHALL configure Basic Memory to use OpenAI embeddings for semantic search.

#### Scenario: Configure OpenAI embeddings
- **WHEN** `BASIC_MEMORY_SEMANTIC_EMBEDDING_PROVIDER=openai` is set
- **THEN** Basic Memory uses OpenAI `text-embedding-3-small` model
- **AND** embeddings have 1536 dimensions

#### Scenario: Missing API key
- **WHEN** `OPENAI_API_KEY` is not set
- **THEN** setup script displays warning message
- **AND** semantic search falls back to FastEmbed (local)

### Requirement: Claude Code MCP Integration

The system SHALL configure Claude Code to connect to Basic Memory via MCP.

#### Scenario: Configure Claude Code settings
- **WHEN** setup script is executed
- **THEN** `~/.claude/settings.json` is updated with Basic Memory MCP server
- **AND** Claude Code can use Basic Memory tools after restart

### Requirement: Obsidian Integration

The system SHALL enable Obsidian to use the same knowledge base directory as Basic Memory.

#### Scenario: Open vault in Obsidian
- **WHEN** user opens `~/basic-memory/` as Obsidian vault
- **THEN** all Basic Memory notes are visible in Obsidian
- **AND** edits in Obsidian sync to Basic Memory automatically

### Requirement: Initial Sync

The system SHALL perform an initial sync to index existing knowledge.

#### Scenario: First sync
- **WHEN** setup script runs `basic-memory sync`
- **THEN** all markdown files are indexed
- **AND** semantic embeddings are generated for all notes

### Requirement: Environment Variables

The system SHALL document required environment variables for configuration.

#### Scenario: Export environment variables
- **WHEN** user sources the environment configuration
- **THEN** `BASIC_MEMORY_HOME` is set
- **AND** `BASIC_MEMORY_SEMANTIC_SEARCH_ENABLED` is set
- **AND** `BASIC_MEMORY_SEMANTIC_EMBEDDING_PROVIDER` is set
- **AND** `OPENAI_API_KEY` is set (if provided)
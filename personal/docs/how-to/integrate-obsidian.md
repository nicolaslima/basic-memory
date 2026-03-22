# Integrating Basic Memory with Obsidian

Basic Memory stores all notes as Markdown files, making it compatible with Obsidian. This guide explains how to use Obsidian as a visual interface for your Basic Memory knowledge base.

## Opening Basic Memory as an Obsidian Vault

### Step 1: Open the Knowledge Base

1. Open Obsidian
2. Click "Open folder as vault"
3. Navigate to your knowledge base directory:
   - Default: `~/basic-memory` (macOS/Linux)
   - Default: `%USERPROFILE%\basic-memory` (Windows)
4. Click "Open"

### Step 2: Configure Obsidian (Optional)

Recommended settings for Basic Memory:

1. Go to Settings → Editor
   - Enable "Spell check" (optional)
   - Set "Default location for new notes" to "Same folder as current file"

2. Go to Settings → Files & Links
   - Set "Attachment folder" to `attachments`
   - Enable "Automatically update internal links"

3. Go to Settings → Community Plugins (optional)
   - Enable "Templates" for note templates
   - Consider "Calendar" for date-based navigation

## Sync Behavior

### How Sync Works

Basic Memory automatically syncs changes:

1. **File changes**: When you edit a file in Obsidian, Basic Memory indexes the changes
2. **AI writes**: When your AI assistant creates/edits notes, changes appear in Obsidian
3. **Two-way sync**: Changes from both sources are merged automatically

### Best Practices

**File Naming:**
- Use lowercase with hyphens: `my-note-title.md`
- Avoid special characters: `:`, `/`, `?`, `#`, etc.
- Keep titles under 200 characters

**Organization:**
- Use directories for organization: `projects/my-project/`
- Basic Memory indexes all directories automatically

**Links:**
- Use WikiLinks: `[[note-title]]`
- Basic Memory follows and indexes links

## Directory Structure

Basic Memory organizes notes as:

```
basic-memory/
├── index.md              # Knowledge index
├── people/               # People notes
│   └── john-doe.md
├── projects/             # Project notes
│   └── my-project/
│       ├── overview.md
│       └── tasks.md
├── concepts/             # Concept notes
│   └── machine-learning.md
└── conversations/        # Conversation logs
    └── 2024-01-15-topic.md
```

## Using Obsidian Features

### Graph View

Obsidian's graph view works with Basic Memory:

1. Open Graph View (Ctrl/Cmd + G)
2. See connections between notes
3. Basic Memory relations appear as links

### Search

Obsidian search finds notes, but for semantic search:

1. Use your AI assistant with Basic Memory MCP
2. Ask: "Search for notes about machine learning"
3. Results include semantic matches, not just keyword matches

### Tags

Add tags in Obsidian:

```markdown
---
tags:
  - project
  - important
---

# My Note Title
```

Basic Memory indexes tags for search.

## Troubleshooting

### Notes Not Appearing

If new notes don't appear in Obsidian:

1. Check the file exists: `ls ~/basic-memory/`
2. Run sync: `basic-memory sync`
3. Refresh Obsidian: Press Ctrl/Cmd + R

### Conflicts

If you see conflicting changes:

1. Basic Memory preserves both versions
2. Resolve manually in Obsidian
3. Run sync to update the index

### Performance

For large knowledge bases:

1. Disable heavy Obsidian plugins
2. Use "Fast search" in Obsidian settings
3. Consider splitting into multiple vaults
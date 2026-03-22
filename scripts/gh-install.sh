#!/bin/bash
# Basic Memory - GitHub CLI Installer
# Run: gh repo clone nicolaslima/basic-memory && cd basic-memory && ./scripts/install.sh
# Or: gh api repos/nicolaslima/basic-memory/contents/scripts/install.sh --jq '.content' | base64 -d | bash

set -e

REPO_OWNER="nicolaslima"
REPO_NAME="basic-memory"

echo "=== Basic Memory Quick Install (via gh-cli) ==="
echo ""

# Check for gh CLI
if ! command -v gh &> /dev/null; then
    echo "Error: GitHub CLI (gh) is required."
    echo "Install from: https://cli.github.com/"
    exit 1
fi

# Check authentication
if ! gh auth status &> /dev/null; then
    echo "Please authenticate with GitHub CLI first:"
    echo "  gh auth login"
    exit 1
fi

# Download and run the installer
echo "Downloading installer from GitHub..."
gh api "repos/${REPO_OWNER}/${REPO_NAME}/contents/scripts/install.sh" \
    --jq '.content' | base64 -d | bash
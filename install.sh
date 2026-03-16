#!/bin/bash
# Install /unsub — copy the skill to your Claude Code commands directory

set -e

COMMANDS_DIR="$HOME/.claude/commands"

mkdir -p "$COMMANDS_DIR"
cp "$(dirname "$0")/unsub.md" "$COMMANDS_DIR/unsub.md"

echo "Installed!"
echo ""
echo "To run:"
echo "  1. Make sure Claude in Chrome extension is installed and running"
echo "  2. Launch Claude Code with: claude --chrome"
echo "  3. Run: /unsub"
echo ""
echo "Optional: brew install poppler (macOS) or apt install poppler-utils (Linux) for PDF statement parsing"

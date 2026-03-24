#!/bin/bash

# OpenCode Documentation Extraction Tool
# This script extracts slash commands, Ctrl+P commands, and tool definitions from OpenCode source.

set -e

# Default paths
OPENCODE_REPO_PATH=${1:-"/tmp/opencode-repo"}
OUTPUT_DIR="commands/all-commands"
CACHE_DIR="${HOME}/.cache/opencode/node_modules"

echo "Using OpenCode Repo: $OPENCODE_REPO_PATH"
echo "Output Directory: $OUTPUT_DIR"

# Check if repo exists, if not, offer to clone
if [ ! -d "$OPENCODE_REPO_PATH" ]; then
    echo "Warning: $OPENCODE_REPO_PATH does not exist."
    echo "You can clone it with: git clone https://github.com/opencode-ai/opencode.git $OPENCODE_REPO_PATH"
    read -p "Do you want to clone it now? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git clone https://github.com/opencode-ai/opencode.git "$OPENCODE_REPO_PATH"
    else
        echo "Continuing without repo (only SDK and oh-my-opencode info will be extracted)..."
    fi
fi

# 1. Extract Slash Commands (TUI)
if [ -d "$OPENCODE_REPO_PATH" ]; then
    echo "Extracting Slash Commands from TUI package..."
    grep -r "slash: {" "$OPENCODE_REPO_PATH/packages/opencode/src/cli/cmd/tui" --include="*.tsx" | grep "name:" > "$OUTPUT_DIR/SLASH_RAW.txt" || true
fi

# 2. Extract Ctrl+P Commands
if [ -d "$OPENCODE_REPO_PATH" ]; then
    echo "Extracting Ctrl+P Commands..."
    grep -E "^\s+title:" "$OPENCODE_REPO_PATH/packages/opencode/src/cli/cmd/tui/routes/session/index.tsx" > "$OUTPUT_DIR/CTRLP_SESSION_RAW.txt" || true
    grep -E "^\s+title:" "$OPENCODE_REPO_PATH/packages/opencode/src/cli/cmd/tui/app.tsx" >> "$OUTPUT_DIR/CTRLP_APP_RAW.txt" || true
    grep -E "^\s+title:" "$OPENCODE_REPO_PATH/packages/opencode/src/cli/cmd/tui/component/prompt/index.tsx" >> "$OUTPUT_DIR/CTRLP_PROMPT_RAW.txt" || true
fi

# 3. Extract SDK Tools
SDK_PATH="$CACHE_DIR/@opencode-ai/sdk/dist"
if [ -d "$SDK_PATH" ]; then
    echo "Extracting SDK Tools..."
    grep -r "export.*Tool" "$SDK_PATH" --include="*.d.ts" > "$OUTPUT_DIR/SDK_TOOLS_RAW.txt" || true
fi

# 4. Extract oh-my-opencode Tools
OMO_PATH="$CACHE_DIR/oh-my-opencode/dist"
if [ -d "$OMO_PATH" ]; then
    echo "Extracting oh-my-opencode Builtin Tools..."
    grep -r "builtinTools" "$OMO_PATH/index.js" > "$OUTPUT_DIR/OMO_TOOLS_RAW.txt" || true
fi

# Cleanup and Summary
echo "Done. Raw extraction results are in $OUTPUT_DIR."
echo "Please review and merge into the documentation files."

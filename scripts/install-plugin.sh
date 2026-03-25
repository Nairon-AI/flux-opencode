#!/bin/bash
# Flux OpenCode - Plugin Installer
# Installs OpenCode plugins by adding them to opencode.json
#
# OpenCode plugins are loaded from the "plugin" array in opencode.json:
#   "plugin": ["@opencode/plugin-git", "./local-plugin.ts"]
#
# Plugins can be:
#   - npm packages: "@my-org/custom-plugin"
#   - Local files: "./local-plugin.ts"
#   - GitHub repos (via npm): "opencode-helicone-session"

set -e

NAME="$1"
SOURCE="$2"  # npm package name, local path, or GitHub repo

if [ -z "$NAME" ]; then
    echo "Usage: install-plugin.sh <name> [source]"
    echo ""
    echo "Source types:"
    echo "  npm package:  install-plugin.sh my-plugin @my-org/my-plugin"
    echo "  Local file:   install-plugin.sh my-plugin ./plugins/my-plugin.ts"
    echo "  GitHub repo:  install-plugin.sh my-plugin user/repo"
    echo ""
    echo "If no source provided, shows installation instructions."
    exit 1
fi

ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
OPENCODE_CONFIG="$ROOT/.opencode/opencode.json"
BACKUP_DIR="${HOME}/.flux/snapshots/$(date +%Y%m%d-%H%M%S)"

# Verify opencode.json exists
if [ ! -f "$OPENCODE_CONFIG" ]; then
    echo "Error: OpenCode config not found at $OPENCODE_CONFIG"
    echo "Run install.sh first to set up the project."
    exit 1
fi

# Check if jq is available
if ! command -v jq &> /dev/null; then
    echo "Error: jq not found. Install: brew install jq"
    exit 1
fi

# Create backup
mkdir -p "$BACKUP_DIR"
cp "$OPENCODE_CONFIG" "$BACKUP_DIR/opencode.json"

echo "Installing plugin: $NAME"
echo ""

# Determine the plugin identifier to add to opencode.json
PLUGIN_ID="${SOURCE:-$NAME}"

# If it's an npm package, install it first
if [[ "$PLUGIN_ID" == @* ]] || [[ "$PLUGIN_ID" =~ ^[a-z0-9@][a-z0-9._-]*$ ]]; then
    echo "Installing npm package: $PLUGIN_ID"
    if command -v npm &> /dev/null; then
        npm install "$PLUGIN_ID" 2>&1 || echo "Warning: npm install may have failed"
    elif command -v pnpm &> /dev/null; then
        pnpm add "$PLUGIN_ID" 2>&1 || echo "Warning: pnpm add may have failed"
    else
        echo "Warning: No package manager found. Install $PLUGIN_ID manually."
    fi
fi

# Add to opencode.json plugin array
EXISTING=$(cat "$OPENCODE_CONFIG")

# Check if plugin is already in the list
if echo "$EXISTING" | jq -e ".plugin // [] | index(\"$PLUGIN_ID\")" > /dev/null 2>&1; then
    echo "Plugin '$PLUGIN_ID' is already in opencode.json"
else
    NEW_CONFIG=$(echo "$EXISTING" | jq --arg plugin "$PLUGIN_ID" \
        'if .plugin == null then .plugin = [$plugin] else .plugin += [$plugin] end')
    echo "$NEW_CONFIG" | jq . > "$OPENCODE_CONFIG"
    echo "OK: Added '$PLUGIN_ID' to opencode.json plugin list"
fi

echo ""
echo "Config: $OPENCODE_CONFIG"
echo "Backup: $BACKUP_DIR/opencode.json"
echo ""
echo "Note: Restart OpenCode for the plugin to take effect"

cat <<EOF
{
  "success": true,
  "name": "$NAME",
  "plugin_id": "$PLUGIN_ID",
  "config_file": "$OPENCODE_CONFIG",
  "backup_dir": "$BACKUP_DIR"
}
EOF

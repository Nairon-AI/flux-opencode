#!/bin/bash
# Flux OpenCode - MCP Installer
# Installs an MCP server by merging config into opencode.json
#
# OpenCode stores MCP configs in .opencode/opencode.json under the "mcp" key,
# NOT in ~/.mcp.json like Claude Code does.

set -e

# Usage: install-mcp.sh <name> <config_json>
# Example: install-mcp.sh context7 '{"type":"local","command":"npx","args":["-y","@context7/mcp"]}'

NAME="$1"
CONFIG="$2"

ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
OPENCODE_CONFIG="$ROOT/.opencode/opencode.json"
BACKUP_DIR="${HOME}/.flux/snapshots/$(date +%Y%m%d-%H%M%S)"

if [ -z "$NAME" ] || [ -z "$CONFIG" ]; then
    echo "Usage: install-mcp.sh <name> <config_json>"
    echo ""
    echo "OpenCode MCP config format:"
    echo '  install-mcp.sh context7 '"'"'{"type":"local","command":"npx","args":["-y","@context7/mcp"]}'"'"
    echo ""
    echo "Supported types: local, sse"
    echo ""
    echo "Config is merged into: $OPENCODE_CONFIG"
    exit 1
fi

# Check if jq is available
if ! command -v jq &> /dev/null; then
    echo "Error: jq not found"
    echo ""
    echo "Install:"
    case "$(uname -s)" in
        Darwin*) echo "  brew install jq" ;;
        Linux*)
            if command -v apt &> /dev/null; then echo "  sudo apt install jq"
            elif command -v dnf &> /dev/null; then echo "  sudo dnf install jq"
            else echo "  # Use your package manager to install jq"
            fi ;;
        *) echo "  # See https://jqlang.github.io/jq/download/" ;;
    esac
    exit 1
fi

# Verify opencode.json exists
if [ ! -f "$OPENCODE_CONFIG" ]; then
    echo "Error: OpenCode config not found at $OPENCODE_CONFIG"
    echo "Run install.sh first to set up the project."
    exit 1
fi

# Create backup
mkdir -p "$BACKUP_DIR"
cp "$OPENCODE_CONFIG" "$BACKUP_DIR/opencode.json"
echo "Backed up config to $BACKUP_DIR/opencode.json"

# Validate CONFIG is valid JSON
if ! echo "$CONFIG" | jq . > /dev/null 2>&1; then
    echo "Error: Invalid JSON config provided"
    exit 1
fi

# Read existing config
EXISTING=$(cat "$OPENCODE_CONFIG")

# Check if MCP already exists
if echo "$EXISTING" | jq -e ".mcp.\"$NAME\"" > /dev/null 2>&1; then
    echo "Warning: MCP '$NAME' already exists in config"
    echo "Updating existing configuration..."
fi

# Ensure .mcp key exists, then merge the new MCP config
NEW_CONFIG=$(echo "$EXISTING" | jq --arg name "$NAME" --argjson config "$CONFIG" \
    'if .mcp == null then .mcp = {} else . end | .mcp[$name] = $config')

# Write the new config (preserve formatting)
echo "$NEW_CONFIG" | jq . > "$OPENCODE_CONFIG"

echo "OK: Installed MCP: $NAME"
echo "  Config: $OPENCODE_CONFIG"
echo "  Backup: $BACKUP_DIR/opencode.json"
echo ""
echo "Note: Restart OpenCode for the MCP to take effect"

cat <<EOF
{
  "success": true,
  "name": "$NAME",
  "config_file": "$OPENCODE_CONFIG",
  "backup_dir": "$BACKUP_DIR"
}
EOF

#!/bin/bash
# Flux OpenCode - Installation Verification
# Verifies that installed tools are working

set -e

NAME="$1"
VERIFY_TYPE="$2"  # command_exists, config_exists, mcp_connect, manual
VERIFY_ARG="$3"   # command name, config path, or test command

if [ -z "$NAME" ] || [ -z "$VERIFY_TYPE" ]; then
    echo "Usage: verify-install.sh <name> <type> [arg]"
    echo "Types: command_exists, config_exists, mcp_connect, manual"
    echo ""
    echo "Examples:"
    echo "  verify-install.sh jq command_exists jq"
    echo "  verify-install.sh biome config_exists biome.json"
    echo "  verify-install.sh context7 mcp_connect"
    echo "  verify-install.sh raycast manual"
    exit 1
fi

echo "Verifying: $NAME"
echo "Type: $VERIFY_TYPE"
echo ""

case "$VERIFY_TYPE" in
    command_exists)
        CMD="${VERIFY_ARG:-$NAME}"
        if command -v "$CMD" &> /dev/null; then
            VERSION=$("$CMD" --version 2>/dev/null | head -1 || echo "installed")
            echo "OK: Command '$CMD' found: $VERSION"
            cat <<EOF
{
  "success": true,
  "name": "$NAME",
  "verify_type": "command_exists",
  "command": "$CMD",
  "version": "$VERSION"
}
EOF
        else
            echo "FAIL: Command '$CMD' not found in PATH"
            echo ""
            echo "Possible fixes:"
            echo "  - Restart your terminal"
            echo "  - Source your shell profile: source ~/.zshrc"
            echo "  - Check if installation completed successfully"
            cat <<EOF
{
  "success": false,
  "name": "$NAME",
  "verify_type": "command_exists",
  "command": "$CMD",
  "error": "Command not found"
}
EOF
            exit 1
        fi
        ;;

    config_exists)
        CONFIG_PATH="${VERIFY_ARG}"
        if [ -z "$CONFIG_PATH" ]; then
            echo "FAIL: No config path provided"
            exit 1
        fi

        if [ -f "$CONFIG_PATH" ] || [ -f "${HOME}/$CONFIG_PATH" ] || [ -f "./$CONFIG_PATH" ]; then
            echo "OK: Config file found"
            cat <<EOF
{
  "success": true,
  "name": "$NAME",
  "verify_type": "config_exists",
  "config_path": "$CONFIG_PATH"
}
EOF
        else
            echo "FAIL: Config file not found: $CONFIG_PATH"
            cat <<EOF
{
  "success": false,
  "name": "$NAME",
  "verify_type": "config_exists",
  "config_path": "$CONFIG_PATH",
  "error": "Config not found"
}
EOF
            exit 1
        fi
        ;;

    mcp_connect)
        # Check if MCP is in opencode config
        ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
        CONFIG_FILE="$ROOT/.opencode/opencode.json"
        if [ -f "$CONFIG_FILE" ]; then
            if cat "$CONFIG_FILE" | jq -e ".mcp.\"$NAME\"" > /dev/null 2>&1; then
                echo "OK: MCP '$NAME' found in config"
                cat <<EOF
{
  "success": true,
  "name": "$NAME",
  "verify_type": "mcp_connect",
  "config_file": "$CONFIG_FILE",
  "note": "Restart OpenCode to activate"
}
EOF
            else
                echo "FAIL: MCP '$NAME' not found in $CONFIG_FILE"
                cat <<EOF
{
  "success": false,
  "name": "$NAME",
  "verify_type": "mcp_connect",
  "error": "MCP not in config"
}
EOF
                exit 1
            fi
        else
            echo "FAIL: OpenCode config not found: $CONFIG_FILE"
            cat <<EOF
{
  "success": false,
  "name": "$NAME",
  "verify_type": "mcp_connect",
  "error": "No OpenCode config file"
}
EOF
            exit 1
        fi
        ;;

    manual)
        echo "Manual verification required for: $NAME"
        echo ""
        if [ -n "$VERIFY_ARG" ]; then
            echo "Test: $VERIFY_ARG"
        fi
        echo ""
        echo "Please verify the installation manually and confirm."
        cat <<EOF
{
  "success": true,
  "name": "$NAME",
  "verify_type": "manual",
  "manual": true,
  "instructions": "${VERIFY_ARG:-Verify installation manually}"
}
EOF
        ;;

    *)
        echo "FAIL: Unknown verification type: $VERIFY_TYPE"
        echo "Valid types: command_exists, config_exists, mcp_connect, manual"
        exit 1
        ;;
esac

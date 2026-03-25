#!/bin/bash
# Flux OpenCode - CLI Tool Installer
# Installs CLI tools via brew, npm, or direct commands

set -e

NAME="$1"
INSTALL_CMD="$2"
INSTALL_TYPE="${3:-manual}"  # brew, npm, cargo, or manual

if [ -z "$NAME" ] || [ -z "$INSTALL_CMD" ]; then
    echo "Usage: install-cli.sh <name> <install_command> [type]"
    echo "Example: install-cli.sh jq 'brew install jq' brew"
    exit 1
fi

BACKUP_DIR="${HOME}/.flux/snapshots/$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP_DIR"

echo "Installing CLI tool: $NAME"
echo "Command: $INSTALL_CMD"
echo "Type: $INSTALL_TYPE"
echo ""

case "$INSTALL_TYPE" in
    brew)
        if ! command -v brew &> /dev/null; then
            echo "Error: Homebrew not found"
            echo "Install: /bin/bash -c \"\$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)\""
            exit 1
        fi
        ;;
    npm)
        if ! command -v npm &> /dev/null; then
            echo "Error: npm not found. Install Node.js first."
            exit 1
        fi
        ;;
    cargo)
        if ! command -v cargo &> /dev/null; then
            echo "Error: Cargo/Rust not found"
            echo "Install: curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh"
            exit 1
        fi
        ;;
esac

if command -v "$NAME" &> /dev/null; then
    EXISTING_VERSION=$("$NAME" --version 2>/dev/null | head -1 || echo "unknown")
    echo "Note: $NAME is already installed (version: $EXISTING_VERSION)"
    echo ""
fi

echo "Running installation..."
echo "$ $INSTALL_CMD"
echo ""

if bash -c "$INSTALL_CMD"; then
    echo ""
    echo "OK: Installation completed"

    if command -v "$NAME" &> /dev/null; then
        NEW_VERSION=$("$NAME" --version 2>/dev/null | head -1 || echo "installed")
        echo "OK: Verified: $NAME is now available ($NEW_VERSION)"
        SUCCESS=true
    else
        echo "WARNING: $NAME not found in PATH after installation"
        echo "  You may need to restart your terminal"
        SUCCESS=true
    fi
else
    echo ""
    echo "FAIL: Installation failed"
    SUCCESS=false
fi

cat <<EOF
{
  "success": $SUCCESS,
  "name": "$NAME",
  "install_type": "$INSTALL_TYPE",
  "backup_dir": "$BACKUP_DIR"
}
EOF

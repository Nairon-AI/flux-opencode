#!/bin/bash
# auto-index-brain.sh - PostToolUse hook
# Regenerates .flux/brain/index.md when brain/ files are added or removed.
# Emits bare wikilinks - no LLM-generated descriptions.
# Adapted from brainmaxxing (https://github.com/poteto/brainmaxxing)
#
# Usage: Run after any write to .flux/brain/ files.
# For OpenCode: integrate via plugin system or run manually.

# Consume hook input if piped
[ -t 0 ] || cat > /dev/null

set -euo pipefail

# Find brain directory
ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"

if [ -d "$ROOT/.flux/brain" ]; then
  BRAIN_DIR="$ROOT/.flux/brain"
elif [ -d "brain" ]; then
  BRAIN_DIR="brain"
else
  exit 0
fi

INDEX="${BRAIN_DIR}/index.md"

[ -d "$BRAIN_DIR" ] || exit 0
[ -f "$INDEX" ] || exit 0

# All .md files except index.md - relative paths without .md extension
disk=$(find "$BRAIN_DIR" -name "*.md" ! -name "index.md" -type f \
    | sed "s|^${BRAIN_DIR}/||; s|\.md$||" \
    | sort)

# Wikilinks in current index
indexed=$(sed -n 's/.*\[\[\([^]]*\)\]\].*/\1/p' "$INDEX" | sort)

# Exit fast if nothing changed (no new/removed files)
[ "$disk" = "$indexed" ] && exit 0

# --- Drift detected, rebuild ---

# Emit a list of bare wikilinks
emit_files() {
    while IFS= read -r f; do
        [ -z "$f" ] && continue
        echo "- [[$f]]"
    done
}

# Collect all top-level directories
dirs=$(echo "$disk" | grep '/' | sed 's|/.*||' | sort -u)

# Rebuild index
{
    echo "# Brain"
    for section in $dirs; do
        files=$(echo "$disk" | grep "^${section}\(/\|$\)" || true)
        [ -z "$files" ] && continue
        # Capitalize first letter for header
        header="$(echo "$section" | sed 's/./\U&/')"
        printf '\n## %s\n' "$header"
        echo "$files" | emit_files
    done

    # Standalone files (not in any subdirectory)
    standalone=$(echo "$disk" | grep -v '/' || true)
    if [ -n "$standalone" ]; then
        printf '\n## Other\n'
        echo "$standalone" | emit_files
    fi
    echo ""
} > "$INDEX"

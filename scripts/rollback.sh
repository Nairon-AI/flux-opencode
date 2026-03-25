#!/bin/bash
# Flux OpenCode - Rollback Installation
# Restores from a snapshot created during installation

set -e

SNAPSHOT_ID="$1"
SNAPSHOTS_DIR="${HOME}/.flux/snapshots"

if [ -z "$SNAPSHOT_ID" ]; then
    echo "Usage: rollback.sh <snapshot_id>"
    echo ""
    echo "Available snapshots:"
    if [ -d "$SNAPSHOTS_DIR" ]; then
        ls -1t "$SNAPSHOTS_DIR" | head -10
    else
        echo "  No snapshots found"
    fi
    exit 1
fi

SNAPSHOT_DIR="$SNAPSHOTS_DIR/$SNAPSHOT_ID"

if [ ! -d "$SNAPSHOT_DIR" ]; then
    echo "FAIL: Snapshot not found: $SNAPSHOT_ID"
    echo ""
    echo "Available snapshots:"
    ls -1t "$SNAPSHOTS_DIR" | head -10
    exit 1
fi

echo "Rolling back from snapshot: $SNAPSHOT_ID"
echo "Snapshot contents:"
ls -la "$SNAPSHOT_DIR"
echo ""

RESTORED=()

# Restore OpenCode config
if [ -f "$SNAPSHOT_DIR/opencode.json" ]; then
    ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
    cp "$SNAPSHOT_DIR/opencode.json" "$ROOT/.opencode/opencode.json"
    echo "OK: Restored opencode.json"
    RESTORED+=("opencode.json")
fi

# Restore package.json
if [ -f "$SNAPSHOT_DIR/package.json" ]; then
    if [ -f "package.json" ]; then
        cp "$SNAPSHOT_DIR/package.json" "./package.json"
        echo "OK: Restored ./package.json"
        RESTORED+=("package.json")
    fi
fi

# Restore skills
for skill_dir in "$SNAPSHOT_DIR"/*/; do
    if [ -d "$skill_dir" ]; then
        skill_name=$(basename "$skill_dir")
        if [[ "$skill_name" != "." && "$skill_name" != ".." ]]; then
            ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
            SKILL_DEST="$ROOT/.opencode/skill/$skill_name"
            cp -r "$skill_dir" "$SKILL_DEST"
            echo "OK: Restored skill: $skill_name"
            RESTORED+=("skill:$skill_name")
        fi
    fi
done

echo ""
if [ ${#RESTORED[@]} -eq 0 ]; then
    echo "No files to restore from this snapshot"
else
    echo "Rollback complete. Restored ${#RESTORED[@]} item(s)."
    echo ""
    echo "Note: You may need to restart OpenCode for changes to take effect."
fi

cat <<EOF
{
  "success": true,
  "snapshot_id": "$SNAPSHOT_ID",
  "restored": $(printf '%s\n' "${RESTORED[@]}" | jq -R . | jq -s .)
}
EOF

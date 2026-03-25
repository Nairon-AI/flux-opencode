#!/bin/bash
# Inject brain index at session start so the agent knows what knowledge is available.
# Adapted from brainmaxxing (https://github.com/poteto/brainmaxxing)
#
# Usage: Run at session start. Outputs brain vault index and Flux workflow state.
# For OpenCode: integrate via plugin system or run manually.

# Find the brain directory - check project root first
ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"

if [ -f "$ROOT/.flux/brain/index.md" ]; then
  BRAIN_INDEX="$ROOT/.flux/brain/index.md"
elif [ -f "brain/index.md" ]; then
  BRAIN_INDEX="brain/index.md"
else
  # No brain vault found - silent exit
  exit 0
fi

echo "Brain vault index - read relevant files before acting:"
echo ""
cat "$BRAIN_INDEX"

# Also surface current Flux workflow state when available
OPENCODE_DIR="$ROOT/.opencode"
NBENCHCTL="$OPENCODE_DIR/bin/fluxctl"

if [ -x "$NBENCHCTL" ] && [ -d "$ROOT/.flux" ]; then
  echo ""
  echo "Flux workflow status:"
  echo ""
  echo "Before acting on new work-like requests, realign with Flux state first."
  echo ""
  "$NBENCHCTL" session-state 2>/dev/null || true
  echo ""
  "$NBENCHCTL" prime-status 2>/dev/null || true
  echo ""
  "$NBENCHCTL" scope-status 2>/dev/null || true
fi

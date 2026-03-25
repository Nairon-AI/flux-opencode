#!/bin/bash
# recommendation-pulse.sh - SessionStart hook
# Lightweight health check for new tool recommendations and brain vault maintenance needs.
# Adapted from Flux recommendation system.
#
# Usage: Run at session start for workflow health checks.
# For OpenCode: integrate via plugin system or run manually.

set -euo pipefail

ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
OPENCODE_DIR="$ROOT/.opencode"
NBENCHCTL="$OPENCODE_DIR/bin/fluxctl"

# Check if fluxctl is available
[ -x "$NBENCHCTL" ] || exit 0

# Check brain vault health
if [ -d "$ROOT/.flux/brain" ]; then
  PITFALL_COUNT=$(find "$ROOT/.flux/brain/pitfalls" -name "*.md" 2>/dev/null | wc -l | xargs)
  if [ "$PITFALL_COUNT" -ge 20 ] 2>/dev/null; then
    echo "Brain vault has $PITFALL_COUNT pitfalls. Consider running /flux:meditate to prune and promote."
  fi
fi

# Check if meditate is overdue (>14 days)
if [ -f "$HOME/.flux/last_meditate" ]; then
  LAST_MEDITATE=$(cat "$HOME/.flux/last_meditate" 2>/dev/null)
  if [ -n "$LAST_MEDITATE" ]; then
    LAST_TS=$(date -j -f "%Y-%m-%dT%H:%M:%SZ" "$LAST_MEDITATE" +%s 2>/dev/null || date -d "$LAST_MEDITATE" +%s 2>/dev/null || echo 0)
    NOW_TS=$(date +%s)
    DAYS_SINCE=$(( (NOW_TS - LAST_TS) / 86400 ))
    if [ "$DAYS_SINCE" -ge 14 ] 2>/dev/null; then
      echo "Brain vault hasn't been audited in $DAYS_SINCE days. Consider running /flux:meditate."
    fi
  fi
fi

# Check for incomplete tasks
if [ -d "$ROOT/.flux" ]; then
  IN_PROGRESS=$("$NBENCHCTL" tasks --status in_progress --count 2>/dev/null || echo "0")
  if [ "$IN_PROGRESS" != "0" ] && [ -n "$IN_PROGRESS" ]; then
    echo "You have $IN_PROGRESS task(s) in progress. Run /flux:status to see details."
  fi
fi

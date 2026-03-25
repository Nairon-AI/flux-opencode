---
description: Show Flux workflow status, active tasks, and session state
---

# Flux Status

Show the current Flux workflow status.

```bash
ROOT="$(git rev-parse --show-toplevel)"
NBENCHCTL="$ROOT/.opencode/bin/fluxctl"
$NBENCHCTL session-state 2>/dev/null || echo "No active session"
echo ""
$NBENCHCTL epics 2>/dev/null || echo "No epics"
echo ""
$NBENCHCTL tasks 2>/dev/null || echo "No tasks"
```

Present a summary of:
- Current session phase
- Active epics and their status
- In-progress and ready tasks
- Any blockers

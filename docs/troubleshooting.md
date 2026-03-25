# Flux OpenCode Troubleshooting

Common issues and solutions.

---

## Installation Issues

### Plugin not found after install

1. Verify files exist: `ls .opencode/skill/`
2. Restart OpenCode
3. Try running `install.sh` again

### Prerequisites missing

Flux OpenCode requires Python 3.9+, jq, and git. Install:

```bash
# macOS
brew install python jq git

# Ubuntu/Debian
sudo apt install python3 jq git

# Fedora
sudo dnf install python3 jq git
```

---

## `/flux:improve` Issues

### Shows no recommendations

Possible reasons:
- No meaningful friction detected in recent sessions
- Session analysis was skipped
- Relevant recommendations were dismissed
- Your current setup already covers detected gaps

### Session analysis says no sessions found

Flux analyzes sessions for the current project. If your project has no session history yet, start coding and run again later.

### Recommendation clone/update failed (offline)

Flux uses `~/.flux/recommendations` as cache.

- If cache already exists, Flux continues with cached recommendations
- If cache does not exist, connect to network once and run `/flux:improve` again

---

## `/flux:score` Issues

### Score shows all zeros

Session data not found or not parsed correctly. Verify:
- OpenCode sessions exist
- Date range includes sessions

### Score seems inaccurate

Run with `--format json` to see raw metrics and verify data sources.

---

## `/flux:profile` Issues

### Import skipped many items

This is expected when:
- Items are already installed (default behavior is skip)
- Items are OS-incompatible
- Items are manual-only

Use `/flux:profile view <url>` first to inspect the snapshot contents.

---

## Brain Vault Issues

### Brain index out of sync

Run the auto-index script manually:

```bash
.opencode/hooks/auto-index-brain.sh
```

### Brain vault not injected at session start

Verify the brain vault exists:

```bash
ls .flux/brain/index.md
```

If it exists but isn't being injected, run:

```bash
.opencode/hooks/inject-brain.sh
```

---

## General Issues

### Undo a failed install

Flux snapshots config before changes in `~/.flux/snapshots/`.

```bash
scripts/rollback.sh <snapshot-id>
```

### fluxctl not found

fluxctl is bundled, not globally installed. Always use:

```bash
ROOT="$(git rev-parse --show-toplevel)"
"$ROOT/.opencode/bin/fluxctl" <command>
```

### Windows support

Flux OpenCode is best-effort on Windows. Use WSL for full compatibility:

```bash
wsl --install
# Then install Flux inside WSL
```

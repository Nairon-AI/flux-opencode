---
name: flux-opencode-release
description: Use when cutting a new flux-opencode release. Bump all manifest versions in sync, tag the release, create GitHub release notes. Triggers on /flux:release.
---

# Release flux-opencode

Bumps version across all manifest files, commits, and creates a GitHub release.

## Arguments

`$ARGUMENTS` format: `<version> [--title "Release title"]`

Examples:
- `/flux:release v0.3.0`
- `/flux:release v0.3.0 --title "Security Suite"`

## Version Files (ALL must be updated)

1. **`package.json`** → `"version": "X.Y.Z"`
2. **`.opencode/version`** → `X.Y.Z`
3. **`README.md`** → version badge
4. **`CHANGELOG.md`** → move `[Unreleased]` entries under new heading

## Workflow

### Step 1: Parse Arguments

Extract version from `$ARGUMENTS`. Strip leading `v` for manifest files.

### Step 2: Validate

- Must be on main or release branch
- Version must be valid semver
- Tag must not already exist

### Step 3: Bump Version in All Files

Update all files with the new version.

### Step 4: Commit

```bash
git add package.json .opencode/version README.md CHANGELOG.md
git commit -m "release: v$VERSION"
git push origin "$BRANCH"
```

### Step 5: Create GitHub Release

Build release notes explaining **why** each change matters. Do NOT use `--generate-notes`.

Get merged PRs since last release, extract descriptions, write narrative-style notes.

### Step 6: Verify

Confirm tag exists and all manifest files match.

## Gotchas

- All manifest files must match the tag. A single stale file recreates the upgrade bug this skill exists to prevent.
- Do not release from an unverified or dirty branch.
- Generated release notes still need sanity checking.

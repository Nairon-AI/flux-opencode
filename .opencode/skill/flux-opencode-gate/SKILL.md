---
name: flux-opencode-gate
description: Validate a staging deployment after merge and promote to production. Runs browser QA or manual review against the staging URL, then creates a promotion PR (staging → production). Triggers on /flux:gate.
---

# Staging Gate — Validate & Promote

Validates that a staging deployment is healthy after a PR merge, then creates a promotion PR to production.

## Session Phase Tracking

On entry:
```bash
ROOT="$(git rev-parse --show-toplevel)"
NBENCHCTL="$ROOT/.opencode/bin/fluxctl"
$NBENCHCTL session-phase set gate
```
On completion: `$NBENCHCTL session-phase set idle`

## Prerequisites

- `environments.staging` must be configured in `.flux/config.json` (set up via `/flux:setup`)
- A PR must have been recently merged to the staging branch

## Workflow

### Step 1: Read environment config

```bash
ROOT="$(git rev-parse --show-toplevel)"
NBENCHCTL="$ROOT/.opencode/bin/fluxctl"
STAGING_BRANCH=$($NBENCHCTL config get environments.staging.branch --json 2>/dev/null | jq -r '.value // empty')
STAGING_URL=$($NBENCHCTL config get environments.staging.url --json 2>/dev/null | jq -r '.value // empty')
PROD_BRANCH=$($NBENCHCTL config get environments.production.branch --json 2>/dev/null | jq -r '.value // empty')
```

If `STAGING_BRANCH` or `STAGING_URL` is empty, tell the user to run `/flux:setup` and stop.

### Step 2: Verify staging deployment is live

Check deployment status. Poll up to 5 minutes if not ready. Report failure if still not live.

### Step 3: Choose testing method

Ask the user:
1. **Automated browser QA** against the staging URL
2. **Manual review** — show checklist, user tests and reports back

### Step 4a: Automated QA (if chosen)

Run acceptance criteria from the most recently completed epic against the staging URL using browser automation. Report results.

### Step 4b: Manual Review (if chosen)

Present QA checklist and wait for user feedback.

### Step 5: Run e2e tests (if available)

Check for e2e test scripts and run them against the staging URL.

### Step 6: Create promotion PR

If validation passes:
```bash
git fetch origin "$STAGING_BRANCH" "$PROD_BRANCH"
gh pr create --base "$PROD_BRANCH" --head "$STAGING_BRANCH" --title "promote: staging → production" --body "..."
```

## Gotchas

- Never treat staging as implicitly approved. Promotion requires an explicit green validation result.
- Do not guess environment mapping, base branches, or deploy URLs. Confirm them before creating the promotion PR.
- This skill prepares the promotion, but it does not self-authorize production rollout. Human merge intent is part of the guardrail.

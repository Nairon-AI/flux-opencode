---
name: flux-opencode-improve-agents-md
description: >-
  Restructure AGENTS.md for better agent adherence by adding <important if> conditional blocks.
  Separates foundational content (always relevant) from task-specific instructions (wrapped in
  conditional tags). Preserves <!-- BEGIN FLUX --> markers. Triggers: /flux:improve-agents-md.
---

# Improve AGENTS.md

Restructure an AGENTS.md file so the agent actually follows the instructions. Applies the `<important if="condition">` pattern to task-specific sections while keeping foundational content unwrapped.

**Why**: Long flat instruction files cause agents to treat individual sections as optional. Conditional blocks give a clearer signal about when to apply specific instructions.

## Input

Full request: $ARGUMENTS

Accepts:
- No arguments (restructures AGENTS.md in current directory)
- Path to a specific AGENTS.md file

## Session Phase Tracking

On entry:
```bash
ROOT="$(git rev-parse --show-toplevel)"
NBENCHCTL="$ROOT/.opencode/bin/fluxctl"
$NBENCHCTL session-phase set improve-agents-md
```
On completion: `$NBENCHCTL session-phase set idle`

## Workflow

### Step 1: Read and analyze

1. Find AGENTS.md (check `AGENTS.md`, then `.opencode/AGENTS.md`)
2. If not found, tell the user and exit
3. Read the file and count lines
4. If under 50 lines, tell the user it's already concise enough. Exit.

### Step 2: Classify sections

**Foundational (never wrap):**
- Project identity, description, purpose
- Tech stack and directory structure
- Package manager rules
- Core constraints that apply to every task
- Build, test, and dev commands
- `<!-- BEGIN FLUX -->` ... `<!-- END FLUX -->` block (preserve as-is)

**Task-specific (candidates for wrapping):**
- Testing setup → `<important if="you are writing or modifying tests">`
- API patterns → `<important if="you are writing API routes, endpoints, or server actions">`
- Database/migration rules → `<important if="you are modifying database schemas, queries, or migrations">`
- Deployment procedures → `<important if="you are deploying, configuring CI/CD, or managing infrastructure">`
- Security rules → `<important if="you are handling authentication, authorization, or secrets">`
- Styling conventions → `<important if="you are writing CSS, styling components, or working on UI">`
- Performance rules → `<important if="you are optimizing performance or configuring caching">`
- Documentation rules → `<important if="you are writing or updating documentation">`

### Step 3: Generate rewrite

Produce a rewritten version that:
1. Keeps foundational content at the top, unwrapped
2. Groups task-specific rules under `<important if="condition">` blocks
3. Uses specific, narrow conditions
4. Preserves `<!-- BEGIN FLUX -->` markers exactly
5. Preserves all existing content — just restructures it
6. Aims for 3-8 conditional blocks

### Step 4: Preview and confirm

Show a diff-style preview. Ask the user to confirm.

### Step 5: Apply

If approved, write the restructured file and show summary.

## Rules

- Never delete content — only restructure
- Never wrap the `<!-- BEGIN FLUX -->` block contents
- Never wrap foundational content that applies to every task
- Keep conditions specific and narrow
- Merge related rules into one block
- If existing `<important if>` blocks are present, preserve and potentially expand them

## Gotchas

- Not every section needs wrapping. Short files (under 50 lines) don't benefit from conditional blocks.
- Keep conditions tight — `<important if="you are writing code">` is too broad to be useful.
- Linter rules and style guide references that belong in a linter config should be flagged but not removed.

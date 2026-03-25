# Autonomous Skill-Building Pipeline

Detailed execution pipeline for `flux-opencode-skill-builder`. Execute all 4 phases sequentially without human gates.

---

## Phase 1: Research (~2-3 min)

### Step 1.1: Parse Intent

Extract from the user's input:
- **Core capability**: What should the skill enable?
- **Target domain**: What area does this touch?
- **Implicit quality bar**: Quick helper or production workflow?

### Step 1.2: Scan for Existing Skills

```bash
ROOT="$(git rev-parse --show-toplevel)"
ls "$ROOT/.opencode/skill/" 2>/dev/null
```

If a skill with overlapping purpose exists, ask if they want to extend or create separate.

### Step 1.3: Research the Problem Space

| Question | How to Answer |
|----------|--------------|
| What does Claude get wrong today? | Try the task mentally. Scan brain vault for related corrections. |
| What are 2-3 concrete use cases? | Infer from the description + codebase structure. |
| What tools/dependencies are needed? | Scan the repo for relevant configs, packages, scripts. |
| What are the edge cases? | Empty inputs, large inputs, missing dependencies, permissions. |
| What does success look like? | Infer from the domain. |

### Step 1.4: Classify Category

| # | Category | Signal |
|---|----------|--------|
| 1 | Library & API Reference | Teaches correct usage of a library/CLI/SDK |
| 2 | Product Verification | Tests or verifies code |
| 3 | Data Fetching & Analysis | Connects to data stacks, runs queries |
| 4 | Business Process & Automation | Automates a repetitive workflow |
| 5 | Code Scaffolding & Templates | Generates boilerplate |
| 6 | Code Quality & Review | Enforces quality or reviews code |
| 7 | CI/CD & Deployment | Handles PR/deploy/release flows |
| 8 | Runbooks | Investigates symptoms, produces reports |
| 9 | Infrastructure Operations | Handles routine ops with guardrails |

### Step 1.5: Identify Failure Modes

Analyze how Claude fails at this task today. Check brain vault, git history, and think adversarially.

---

## Phase 2: Draft (~3-5 min)

### Step 2.1: Design File Structure

**Simple skill** (< 200 lines): `SKILL.md` only
**Medium skill** (200-400 lines): `SKILL.md` + `workflow.md`
**Complex skill** (400+ lines): `SKILL.md` + `workflow.md` + `examples.md` + `references/`

### Step 2.2: Write the Frontmatter

```yaml
---
name: <kebab-case-name>
description: >
  <WHAT it does — 1 sentence>.
  <WHEN to use it — "Use when..." with 3+ specific trigger phrases>.
  <Negative triggers — "Do NOT use for...">.
---
```

### Step 2.3: Write the Body

Standard structure: heading, purpose, session phase tracking, input, workflow, gotchas.

### Step 2.4: Write Supporting Files

Keep each focused on one concern with a header explaining what it covers.

---

## Phase 3: Validate (~1 min)

### Step 3.1: Self-Review Checklist

**Description:**
- [ ] Includes WHAT, WHEN, and key capabilities
- [ ] Has 3+ specific trigger phrases
- [ ] Has negative triggers for adjacent skills
- [ ] Under 1024 characters

**Body:**
- [ ] Instructions are specific and actionable
- [ ] The WHY is explained, not just the WHAT
- [ ] Error handling for each major step
- [ ] Progressive disclosure used (SKILL.md under 350 lines)
- [ ] Gotchas section has substantive entries

**Anti-patterns:**
- [ ] No obvious information Claude already knows
- [ ] No over-rigid instructions
- [ ] No vague language
- [ ] No missing edge case handling

---

## Phase 4: Deliver (~1 min)

### Step 4.1: Install

```bash
ROOT="$(git rev-parse --show-toplevel)"
mkdir -p "$ROOT/.opencode/skill/<name>/"
# Write all skill files
```

### Step 4.2: Generate Trigger Report

```
## Skill Created: <name>

**Category**: <category>
**Location**: .opencode/skill/<name>/
**Files**: <list>

### Trigger phrases (should activate)
- "<phrase 1>"
- "<phrase 2>"

### Anti-triggers (should NOT activate)
- "<near-miss phrase 1>"

### Failure modes captured
- <gotcha 1>
- <gotcha 2>
```

### Step 4.3: Offer Next Steps

- Test it: try saying one of the trigger phrases
- Edit it: the skill is source code — modify freely

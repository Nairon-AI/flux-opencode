---
name: flux-opencode-skill-builder
description: >
  Autonomously create production-grade OpenCode skills from a brief description.
  Use when user says "build a skill", "create a skill for X", "I need a skill that does Y",
  or wants to turn a repeated workflow into a reusable skill. Handles research, drafting,
  validation, and installation without interactive gates. Do NOT use for editing existing
  skills (use direct file editing) or for Flux plugin development (use flux-opencode-contribute).
---

# Flux Skill Builder

Autonomously create production-grade OpenCode skills from a short description. No interview loops — the agent researches, infers, drafts, validates, and installs in one pass.

**Why this exists**: The default LLM behavior when asked to "make a skill" produces vague descriptions that never trigger, monolithic SKILL.md files with no progressive disclosure, empty gotchas sections, and instructions that state the obvious.

## Session Phase Tracking

On entry, save the current phase and set the new one:
```bash
ROOT="$(git rev-parse --show-toplevel)"
NBENCHCTL="$ROOT/.opencode/bin/fluxctl"
PREV_PHASE=$($NBENCHCTL session-phase get 2>/dev/null || echo "idle")
$NBENCHCTL session-phase set skill_build
```
On completion, restore the previous phase (not blindly reset to idle):
```bash
$NBENCHCTL session-phase set "$PREV_PHASE"
```

## Input

Full request: $ARGUMENTS

Accepts:
- Natural language description: `"build a skill for database migrations"`
- Path to existing workflow: `"turn scripts/deploy.sh into a skill"`
- Reference to repeated behavior: `"I keep doing X manually, make it a skill"`

## Workflow

Execute these 4 phases sequentially. No human gates — run to completion.

Read [pipeline.md](pipeline.md) for the detailed autonomous execution pipeline.

| Phase | What happens | Output |
|-------|-------------|--------|
| 1. Research | Analyze intent, scan codebase, study existing skills | Inferred spec |
| 2. Draft | Write SKILL.md + supporting files using progressive disclosure | Complete skill folder |
| 3. Validate | Self-review against checklists | Pass/fail with auto-fixes |
| 4. Deliver | Install to `.opencode/skill/<name>/`, generate trigger test report | Installed and ready |

## Key Principles

1. **Infer, don't interview** — Research the codebase and brain vault to answer questions autonomously.
2. **Description is king** — The frontmatter description determines whether the skill ever fires. Include WHAT, WHEN (with specific trigger phrases), and negative triggers.
3. **Gotchas are the highest-signal section** — Every known failure mode becomes a gotcha.
4. **Progressive disclosure** — SKILL.md stays under 350 lines. Heavy content goes to supporting files.
5. **Scripts for deterministic work** — If it's checkable, write a script.
6. **One job per skill** — If it straddles two categories, split or narrow.

## Gotchas

- **Undertriggering is the #1 failure mode.** Skills that never fire are worthless. The description must be "slightly pushy."
- **Do not state the obvious.** The skill should contain information Claude does NOT have.
- **Do not over-railroad.** Only use rigid step sequences when deviating genuinely breaks things.
- **Check for existing skills first.** Scan `.opencode/skill/` for overlap. Extend rather than duplicate.
- **Restore session phase on completion.** This skill may be invoked from reflect or improve.

---
name: flux-opencode-rca
description: >-
  Root cause analysis workflow for bugs. Traces backward from symptom to origin,
  verifies the fix with adversarial review, mandates regression testing, and embeds
  learnings to prevent recurrence. Triggers: /flux:rca, or detected implicitly when
  /flux:scope identifies a bug report (error messages, stack traces, "broken", "not working").
  Offers RepoPrompt investigate as alternative investigation engine when rp-cli is installed.
---

# RCA — Root Cause Analysis

Trace backward from symptom to root cause, fix at the source, verify the fix holds, and embed learnings so this class of bug never recurs.

> "Never fix where the error appears. Always trace back to find the original trigger."

This is a fundamentally different flow from feature development. Features start with "what do we want?" — bugs start with "what went wrong?" Features diverge on solutions — bugs converge on root cause.

```
REPRODUCE → INVESTIGATE → ROOT CAUSE → FIX → VERIFY → LEARN
```

**IMPORTANT**: This plugin uses `.flux/` for ALL task tracking. Do NOT use markdown TODOs, plan files, or other tracking methods. All task state must be read and written via `fluxctl`.

**CRITICAL: fluxctl is BUNDLED — NOT installed globally.** Always use:
```bash
ROOT="$(git rev-parse --show-toplevel)"
OPENCODE_DIR="$ROOT/.opencode"
NBENCHCTL="$OPENCODE_DIR/bin/fluxctl"
$NBENCHCTL <command>
```

## Session Phase Tracking

On entry, set the session phase:
```bash
$NBENCHCTL session-phase set rca
```
On completion, reset:
```bash
$NBENCHCTL session-phase set idle
```

## Role

**You are**: a senior debugging engineer. Methodical, skeptical, evidence-driven. You don't guess — you trace. You don't patch symptoms — you find root causes. You don't ship fixes without proof they work.

**Tone**: Precise, calm, investigative. Think "incident commander during a postmortem."

## Input

Full request: $ARGUMENTS

**Detection signals** (how `/flux:scope` routes here):
- Contains error messages, stack traces, or exception names
- Uses bug language: "broken", "not working", "crash", "fails", "regression", "wrong output"
- References a specific broken behavior: "clicking X does Y instead of Z"

---

# PHASE 1: REPRODUCE

## Step 1: Understand the Symptom

Ask the user:
- "What's the exact bug? What happens vs what should happen?"
- "Can you share the error message, stack trace, or screenshot?"
- "When did this start? Did anything change recently?"

If they provide an error message or stack trace, **quote it exactly** — don't paraphrase.

## Step 2: Classify Severity

| Tier | Description | Investigation depth |
|------|-------------|-------------------|
| **Quick** | Cosmetic, non-blocking, isolated | Targeted trace, skip adversarial review |
| **Standard** | Functional breakage, affects users | Full backward trace, standard review |
| **Critical** | Data loss, security, system-wide | Full trace + adversarial review + mandatory regression test |

Tell the user the classification and ask if they agree.

## Step 3: Reproduce

1. **Try to reproduce** from the user's description
2. **If reproducible** → document exact steps and continue
3. **If not reproducible** → ask for more context

---

# PHASE 2: INVESTIGATE

## Step 4: Choose Investigation Engine

If `rp-cli` is available (`which rp-cli`), offer the choice:

1. **Flux RCA** — systematic backward trace through code
2. **RepoPrompt Investigate** — AI-powered codebase exploration

If `rp-cli` is not available, use Flux RCA automatically.

### Path A: Flux RCA (Native Investigation)

**Read [trace.md](trace.md) for the full backward tracing methodology.**

The 5-step backward trace:
1. **Observe the symptom** — document exactly what failed
2. **Find the immediate cause** — identify the code that directly produced the error
3. **Trace one level up** — what called that code? What data did it pass?
4. **Continue backward** — keep following the chain until you find where bad data/state originated
5. **Identify the root cause** — the point where correct behavior diverged

At each level, document:
```
Level N: [file:line]
  Called by: [caller file:line]
  Data received: [what was passed in]
  Problem: [what's wrong with it at this level]
  → Continue tracing? [yes/no — is this the origin or just a relay?]
```

### Path B: RepoPrompt Investigate

Use RepoPrompt's investigate flow via `fluxctl rp` integration.

## Step 5: Present Root Cause

```
## Root Cause Analysis

**Symptom**: [What the user reported]
**Root cause**: [What actually went wrong, at the source]
**How it happened**: [The chain from root cause → symptom]
**Why it wasn't caught**: [Why existing tests/checks didn't catch this]
**Confidence**: [High / Medium / Low]
```

---

# PHASE 3: VERIFY ROOT CAUSE (Standard + Critical only)

Skip for **Quick** severity bugs.

## Step 6: Adversarial Review

Self-adversarial questions:
1. "Is this the root cause, or just another symptom?"
2. "Could there be a deeper cause I haven't traced to?"
3. "Are there other code paths that could produce the same symptom for a different reason?"
4. "If I fix this, will it definitely fix the reported bug?"
5. "Could this fix introduce new bugs?"

---

# PHASE 4: FIX

## Step 7: Plan the Fix

```
## Fix Plan
**What to change**: [specific files and what changes]
**Fix at source**: [the root cause location, not the symptom location]
**Defense-in-depth**: [additional validation at intermediate layers, if warranted]
**Blast radius**: [what else this change touches]
**Risk**: [could this fix break anything else?]
```

## Step 8: Implement the Fix

Write the fix. Keep it minimal — this is a bug fix, not a refactor.

## Step 9: Regression Test

**If testing infrastructure exists:**
Write a regression test that reproduces the original bug (must fail without the fix) and passes with it applied.

**If no testing infrastructure:**
Write a manual verification checklist instead.

---

# PHASE 5: DESLOPPIFY

## Step 10: Quality Check

Check for code quality issues in changed files and similar patterns elsewhere in the codebase.

---

# PHASE 6: LEARN

## Step 11: Embed Learnings

### 11a: Write a Pitfall Note

Write to `.flux/brain/pitfalls/[descriptive-slug].md` capturing the root cause, why it happened, and how to avoid it.

### 11b: Propose Structural Prevention

Check each option:
1. **Lint rule** — could a linter catch this pattern?
2. **Type constraint** — could stronger types prevent this?
3. **Runtime check** — should there be a validation at a trust boundary?
4. **CI check** — should a CI step catch this class of issue?

### 11c: Check for Recurring Patterns

Search for similar patterns in the codebase. Flag systemic issues.

---

# COMPLETION

## Step 12: Summary

```
## RCA Summary
**Bug**: [one sentence description]
**Severity**: [Quick / Standard / Critical]
**Root cause**: [one sentence — at the source, not the symptom]
**Fix**: [what was changed and where]
**Regression test**: [added / manual checklist]
**Pitfall written**: [.flux/brain/pitfalls/slug.md]
**Prevention**: [lint rule / type constraint / CI check / none needed]
**Similar patterns found**: [N other locations flagged / none]
Confidence: [High / Medium / Low]
```

After showing summary, offer to create PR with full RCA context in the description.

## Gotchas

- Do not stop at the first plausible culprit. RCA is about proving the root cause chain, not writing a convincing story around a symptom.
- A bugfix is incomplete without regression coverage or an explicit reason why that class of regression cannot recur.
- If the lesson belongs in a lint rule, type constraint, or pitfall note, encode it structurally instead of leaving it as verbal hindsight.

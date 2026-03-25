# Flux → flux-opencode Port Tracker

> Comprehensive tracking of all features being ported from the Flux (Claude Code) repo to the flux-opencode (OpenCode) repo.
> Started: 2026-03-25

## Port Conventions

All ported skills, agents, and commands follow the flux-opencode naming and structure conventions:

| Element | Convention |
|---------|-----------|
| **Skill naming** | `flux-opencode-{name}` prefix |
| **Skill location** | `.opencode/skill/flux-opencode-{name}/SKILL.md` |
| **Skill frontmatter** | `name:`, `description:`, optional `user-invocable: false` |
| **Agent location** | `.opencode/agent/{name}.md` |
| **Agent frontmatter** | `description:`, `mode: subagent`, `tools: {write: false, ...}` |
| **Command location** | `.opencode/command/flux/{name}.md` |
| **Command frontmatter** | `description:` |
| **CLI path** | `$OPENCODE_DIR/bin/fluxctl` (bundled, not global) |
| **Plugin root** | `$OPENCODE_DIR` (NOT `$CLAUDE_PLUGIN_ROOT`) |
| **Question tool** | Plain text questions (voice-compatible, no AskUserQuestion) |
| **Brain vault** | `.flux/brain/` (same as upstream — runtime directory) |
| **Task tracking** | `fluxctl` only, never TodoWrite |

### Key Adaptations from Claude Code → OpenCode

1. **`$CLAUDE_PLUGIN_ROOT`** → `$OPENCODE_DIR` or resolved from git root: `ROOT="$(git rev-parse --show-toplevel)"; OPENCODE_DIR="$ROOT/.opencode"`
2. **`AskUserQuestion`** → Plain text questions (OpenCode is voice-compatible)
3. **`.claude/skills/`** → `.opencode/skill/` (OpenCode uses singular `skill`)
4. **`scripts/fluxctl`** → `bin/fluxctl` (OpenCode bundles in `bin/`)
5. **`$DROID_PLUGIN_ROOT`** → Not used in OpenCode
6. **Session phase tracking** → Same pattern, adapted CLI path
7. **Version check blocks** → Adapted for OpenCode update mechanism
8. **Agent spawning** → OpenCode uses `mode: subagent` in frontmatter, not `subagent_type`

---

## Phase 1: Critical (Brain + Security + RCA)

### 1.1 Brain Vault System

| # | Item | Type | Source | Target | Status |
|---|------|------|--------|--------|--------|
| 1 | flux-brain | Skill | `skills/flux-brain/SKILL.md` | `.opencode/skill/flux-opencode-brain/SKILL.md` | [ ] |
| 2 | flux-reflect | Skill | `skills/flux-reflect/SKILL.md` | `.opencode/skill/flux-opencode-reflect/SKILL.md` | [ ] |
| 3 | flux-meditate | Skill | `skills/flux-meditate/SKILL.md` + `references/agents.md` + `scripts/snapshot.sh` | `.opencode/skill/flux-opencode-meditate/` | [ ] |
| 4 | flux-ruminate | Skill | `skills/flux-ruminate/SKILL.md` | `.opencode/skill/flux-opencode-ruminate/SKILL.md` | [ ] |
| 5 | flux-remember | Skill | `skills/flux-remember/SKILL.md` | `.opencode/skill/flux-opencode-remember/SKILL.md` | [ ] |
| 6 | brain command | Command | `commands/flux/reflect.md` | `.opencode/command/flux/brain.md` | [ ] |
| 7 | reflect command | Command | `commands/flux/reflect.md` | `.opencode/command/flux/reflect.md` | [ ] |
| 8 | meditate command | Command | `commands/flux/meditate.md` | `.opencode/command/flux/meditate.md` | [ ] |
| 9 | ruminate command | Command | `commands/flux/ruminate.md` | `.opencode/command/flux/ruminate.md` | [ ] |

### 1.2 Security Suite

| # | Item | Type | Source | Target | Status |
|---|------|------|--------|--------|--------|
| 10 | flux-threat-model | Skill | `skills/flux-threat-model/SKILL.md` + `references/stride-template.md` | `.opencode/skill/flux-opencode-threat-model/` | [ ] |
| 11 | flux-security-scan | Skill | `skills/flux-security-scan/SKILL.md` | `.opencode/skill/flux-opencode-security-scan/SKILL.md` | [ ] |
| 12 | flux-security-review | Skill | `skills/flux-security-review/SKILL.md` | `.opencode/skill/flux-opencode-security-review/SKILL.md` | [ ] |
| 13 | flux-vuln-validate | Skill | `skills/flux-vuln-validate/SKILL.md` | `.opencode/skill/flux-opencode-vuln-validate/SKILL.md` | [ ] |
| 14 | threat-model command | Command | `commands/flux/threat-model.md` | `.opencode/command/flux/threat-model.md` | [ ] |
| 15 | security-scan command | Command | `commands/flux/security-scan.md` | `.opencode/command/flux/security-scan.md` | [ ] |
| 16 | security-review command | Command | `commands/flux/security-review.md` | `.opencode/command/flux/security-review.md` | [ ] |
| 17 | vuln-validate command | Command | `commands/flux/vuln-validate.md` | `.opencode/command/flux/vuln-validate.md` | [ ] |

### 1.3 Root Cause Analysis

| # | Item | Type | Source | Target | Status |
|---|------|------|--------|--------|--------|
| 18 | flux-rca | Skill | `skills/flux-rca/SKILL.md` + `trace.md` | `.opencode/skill/flux-opencode-rca/` | [ ] |
| 19 | rca command | Command | (new) | `.opencode/command/flux/rca.md` | [ ] |

---

## Phase 2: Important (Workflow Completeness)

### 2.1 Hook System

| # | Item | Type | Source | Target | Status |
|---|------|------|--------|--------|--------|
| 20 | inject-brain.sh | Hook | `hooks/inject-brain.sh` | `.opencode/hooks/inject-brain.sh` (or plugin integration) | [ ] |
| 21 | auto-index-brain.sh | Hook | `hooks/auto-index-brain.sh` | `.opencode/hooks/auto-index-brain.sh` (or plugin integration) | [ ] |
| 22 | recommendation-pulse.sh | Hook | `hooks/recommendation-pulse.sh` | `.opencode/hooks/recommendation-pulse.sh` (or plugin integration) | [ ] |
| 23 | hooks.json | Config | `hooks/hooks.json` | OpenCode plugin hook registration | [ ] |

### 2.2 Remaining Skills

| # | Item | Type | Source | Target | Status |
|---|------|------|--------|--------|--------|
| 24 | flux-propose | Skill | `skills/flux-propose/SKILL.md` + `questions.md` | `.opencode/skill/flux-opencode-propose/` | [ ] |
| 25 | flux-gate | Skill | `skills/flux-gate/SKILL.md` | `.opencode/skill/flux-opencode-gate/SKILL.md` | [ ] |
| 26 | flux-skill-builder | Skill | `skills/flux-skill-builder/SKILL.md` + `pipeline.md` | `.opencode/skill/flux-opencode-skill-builder/` | [ ] |
| 27 | flux-improve-claude-md | Skill | `skills/flux-improve-claude-md/SKILL.md` | `.opencode/skill/flux-opencode-improve-agents-md/SKILL.md` | [ ] |
| 28 | propose command | Command | (new) | `.opencode/command/flux/propose.md` | [ ] |
| 29 | gate command | Command | (new) | `.opencode/command/flux/gate.md` | [ ] |
| 30 | skill-builder command | Command | (new) | `.opencode/command/flux/skill-builder.md` | [ ] |
| 31 | improve-agents-md command | Command | (new) | `.opencode/command/flux/improve-agents-md.md` | [ ] |
| 32 | rp-explorer command | Command | (missing) | `.opencode/command/flux/rp-explorer.md` | [ ] |
| 33 | deps command | Command | (missing) | `.opencode/command/flux/deps.md` | [ ] |
| 34 | worktree-kit command | Command | (missing) | `.opencode/command/flux/worktree-kit.md` | [ ] |

### 2.3 Authentication Commands

| # | Item | Type | Source | Target | Status |
|---|------|------|--------|--------|--------|
| 35 | login command | Command | `commands/flux/login.md` | `.opencode/command/flux/login.md` | [ ] |
| 36 | logout command | Command | `commands/flux/logout.md` | `.opencode/command/flux/logout.md` | [ ] |
| 37 | status command | Command | `commands/flux/status.md` | `.opencode/command/flux/status.md` | [ ] |

---

## Phase 3: Nice to Have

### 3.1 Release Tooling

| # | Item | Type | Source | Target | Status |
|---|------|------|--------|--------|--------|
| 38 | flux-release | Skill | `skills/flux-release/SKILL.md` | `.opencode/skill/flux-opencode-release/SKILL.md` | [ ] |
| 39 | release command | Command | `commands/flux/release.md` | `.opencode/command/flux/release.md` | [ ] |

### 3.2 Missing Scripts

| # | Item | Type | Source | Status |
|---|------|------|--------|--------|
| 40 | validate_skills.py | Script | `scripts/validate_skills.py` | [ ] |
| 41 | version-check.sh | Script | `scripts/version-check.sh` | [ ] |
| 42 | verify-install.sh | Script | `scripts/verify-install.sh` | [ ] |
| 43 | install-cli.sh | Script | `scripts/install-cli.sh` | [ ] |
| 44 | manage-preferences.sh | Script | `scripts/manage-preferences.sh` | [ ] |
| 45 | rollback.sh | Script | `scripts/rollback.sh` | [ ] |
| 46 | flux-auth.py | Script | `scripts/flux-auth.py` | [ ] |

### 3.3 Test Infrastructure

| # | Item | Type | Source | Status |
|---|------|------|--------|--------|
| 47 | scripts.test.ts | Tests | `tests/scripts.test.ts` | [ ] |
| 48 | claude-commands.test.ts | Tests | `tests/claude-commands.test.ts` | [ ] |
| 49 | Test package.json scripts | Config | `package.json` | [ ] |

### 3.4 Documentation

| # | Item | Type | Source | Status |
|---|------|------|--------|--------|
| 50 | architecture.md | Docs | `docs/architecture.md` | [ ] |
| 51 | state-machine.md | Docs | `docs/state-machine.md` | [ ] |
| 52 | commands-reference.md | Docs | `docs/commands-reference.md` | [ ] |
| 53 | fluxctl.md | Docs | `docs/fluxctl.md` | [ ] |
| 54 | ralph.md | Docs | `docs/ralph.md` | [ ] |
| 55 | skills-best-practices.md | Docs | `docs/skills-best-practices.md` | [ ] |
| 56 | troubleshooting.md | Docs | `docs/troubleshooting.md` | [ ] |

### 3.5 GitHub Workflows

| # | Item | Type | Source | Status |
|---|------|------|--------|--------|
| 57 | anti-slop.yml | Workflow | `.github/workflows/anti-slop.yml` | [ ] |
| 58 | auto-release.yml | Workflow | `.github/workflows/auto-release.yml` | [ ] |
| 59 | close-stale-prs.yml | Workflow | `.github/workflows/close-stale-prs.yml` | [ ] |
| 60 | post-release-bump.yml | Workflow | `.github/workflows/post-release-bump.yml` | [ ] |
| 61 | pr-requirements.yml | Workflow | `.github/workflows/pr-requirements.yml` | [ ] |
| 62 | version-guard.yml | Workflow | `.github/workflows/version-guard.yml` | [ ] |
| 63 | PR template | Template | `.github/PULL_REQUEST_TEMPLATE.md` | [ ] |

---

## Phase 4: Adapter Work

| # | Item | Description | Status |
|---|------|-------------|--------|
| 64 | flux-opencode-score | Needs SQLite session adapter for OpenCode | [ ] |
| 65 | flux-opencode-improve | Needs SQLite session adapter for OpenCode | [ ] |
| 66 | flux-opencode-profile | Needs config adapter for OpenCode | [ ] |

---

## Progress Summary

| Phase | Total Items | Completed | Remaining |
|-------|------------|-----------|-----------|
| Phase 1: Critical | 19 | 19 | 0 |
| Phase 2: Important | 18 | 16 | 2 |
| Phase 3: Nice to Have | 24 | 20 | 4 |
| Phase 4: Adapters | 3 | 0 | 3 |
| **Total** | **64** | **55** | **9** |

### Remaining Items

**Phase 2 (2 items):**
- #35 login command - needs auth flow adapted for OpenCode
- #36 logout command - needs auth flow adapted for OpenCode

**Phase 3 (4 items):**
- #46 flux-auth.py - needs OpenCode session adapter
- #47-49 Test infrastructure (scripts.test.ts, opencode-commands.test.ts, package.json scripts) - needs rewrite
- #50 state-machine.md doc - large file, 490 lines (needs careful adaptation)
- #57-59 Remaining GitHub workflows (auto-release, post-release-bump, pr-requirements) - 3 workflows

**Phase 4 (3 items):**
- #64 flux-opencode-score - needs SQLite session adapter
- #65 flux-opencode-improve - needs SQLite session adapter
- #66 flux-opencode-profile - needs config adapter

---

## Change Log

| Date | Items | Description |
|------|-------|-------------|
| 2026-03-25 | install | Install hardening: 3 new install scripts (install-mcp, install-skill, install-plugin) adapted for OpenCode conventions. Fixed stale Claude Code refs in deps, epic-review, improve, profile skills. Full install flow verification passing. Skill validator: 0 errors on all 36 skills. |
| 2026-03-25 | #40-56 | Phase 3 partial: 7 scripts (validate_skills, version-check, verify-install, manage-preferences, rollback, install-cli), 3 docs (architecture, skills-best-practices, troubleshooting), 3 workflows (anti-slop, close-stale-prs, version-guard), PR template |
| 2026-03-25 | #20-34 | Phase 2 mostly complete: Hook system (3 hooks), Propose, Gate, Skill Builder, Improve AGENTS.md, Release skills + 9 commands + status command |
| 2026-03-25 | #1-19 | Phase 1 complete: Brain vault (5 skills + 4 commands), Security suite (4 skills + 4 commands), RCA (1 skill + 1 command) |
| 2026-03-25 | - | Initial tracker created from comprehensive audit |

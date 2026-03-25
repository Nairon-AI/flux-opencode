<div align="center">

# Flux for OpenCode

[![Version](https://img.shields.io/badge/version-v0.3.0-green)](./CHANGELOG.md)
[![Upstream](https://img.shields.io/badge/upstream-v2.3.1-blue)](https://github.com/Nairon-AI/flux/releases/tag/v2.3.1)
[![Skills](https://img.shields.io/badge/skills-36-blue)](./PORT-TRACKER.md)
[![Commands](https://img.shields.io/badge/commands-36-blue)](./PORT-TRACKER.md)
[![Discord](https://img.shields.io/badge/Discord-Join-5865F2?logo=discord&logoColor=white)](https://discord.gg/CEQMd6fmXk)

`[████████░░░] ~80%` feature parity with upstream

**Native port of [Flux](https://github.com/Nairon-AI/flux) for [OpenCode](https://github.com/anomalyco/opencode).**

</div>

---

## What's New in v0.3.0

**Major feature port** from upstream Flux — 15 new skills, 18 new commands, 3 hooks, 10 scripts, and full install infrastructure. Parity jumps from ~45% to ~80%.

### Brain Vault (persistent memory across sessions)
- `/flux:brain` — Read/write brain files for persistent knowledge
- `/flux:reflect` — Capture session learnings into brain vault
- `/flux:meditate` — Audit and evolve brain vault quality
- `/flux:ruminate` — Mine past conversations for uncaptured patterns

### Security Suite (STRIDE threat modeling)
- `/flux:threat-model` — Generate STRIDE-based threat model
- `/flux:security-scan` — Scan code changes for vulnerabilities
- `/flux:security-review` — Comprehensive security review with validation
- `/flux:vuln-validate` — Validate findings for exploitability

### Root Cause Analysis
- `/flux:rca` — Trace bugs from symptom to root cause with adversarial review

### Workflow Completeness
- `/flux:propose` — Stakeholder feature proposals with engineering pushback
- `/flux:gate` — Staging validation and production promotion
- `/flux:skill-builder` — Autonomously create new skills
- `/flux:improve-agents-md` — Restructure AGENTS.md with conditional blocks
- `/flux:release` — Version sync and GitHub releases
- `/flux:status` — Show workflow state at a glance

---

## Feature Parity with Upstream (Claude Code v2.3.1)

### Core Workflow — Ported

| Feature | Status | Notes |
|---------|--------|-------|
| `/flux:plan` | ✅ | Core workflow |
| `/flux:work` | ✅ | Core workflow (sequential task execution) |
| `/flux:scope` | ✅ | Double Diamond scoping |
| `/flux:sync` | ✅ | State sync |
| `/flux:impl-review` | ✅ | Single-model per-task review |
| `/flux:plan-review` | ✅ | Plan review |
| `/flux:epic-review` | ✅ | Epic review (basic — see below for missing phases) |
| `/flux:prime` | ✅ | Codebase analysis (8 pillars) |
| `/flux:setup` | ✅ | Project initialization |
| `/flux:contribute` | ✅ | Bug fix PRs |
| `/flux:desloppify` | ✅ | Code quality scanning |
| `/flux:ralph-init` | ✅ | Autonomous overnight mode |
| `/flux:worktree-kit` | ✅ | Git worktree management |
| `/flux:export-context` | ✅ | RepoPrompt context export |
| `fluxctl` CLI | ✅ | All commands passing |

### v2.0+ Features — Now Ported

| Feature | Upstream Version | Status | Notes |
|---------|-----------------|--------|-------|
| **Brain Vault** | v2.0.0 | ✅ | `/flux:brain` — area-organized pitfalls, principles, conventions |
| **`/flux:reflect`** | v2.0.0 | ✅ | Post-session learning capture + skill extraction |
| **`/flux:ruminate`** | v2.0.0 | ✅ | Mine past conversations for uncaptured patterns |
| **`/flux:meditate`** | v2.0.0 | ✅ | Audit and evolve brain vault |
| **Self-Improving Harness** | v2.0.0 | ✅ | Recommendation pulse, meditate auto-nudge (via hooks) |
| **`/flux:release`** | v2.0.0 | ✅ | Version-safe releases with manifest sync |
| **Security Scan in Review** | v2.0.0 | ✅ | STRIDE analysis via `/flux:security-review` |
| **`/flux:propose`** | v2.1.0 | ✅ | Stakeholder proposals with implicit detection |
| **`/flux:rca`** | v2.2.0 | ✅ | Root cause analysis (Reproduce → Investigate → Fix → Learn) |

### v2.0+ Features — Not Yet Ported

| Feature | Upstream Version | What it does |
|---------|-----------------|--------------|
| **Adversarial Dual-Model Review** | v2.0.0 | Two reviewer models form independent verdicts with consensus merge |
| **BYORB (Bring Your Own Review Bot)** | v2.0.0 | Greptile and CodeRabbit integration with self-heal loop |
| **Browser QA in Review** | v2.0.0 | Agent-browser testing during epic review |
| **Review Severity Threshold** | v2.0.0 | Configurable which severities to auto-fix |
| **Anti-Sycophancy Hardening** | v2.2.1 | Brain vault loaded into review prompts |
| **Human Review (Critique TUI)** | v2.3.0 | Opt-in terminal diff review after AI reviews |
| **Linear Integration** | v1.9.9 | Epic/task sync to Linear |

### Partially Ported

| Feature | Status | What's missing |
|---------|--------|---------------|
| `/flux:improve` | ⚠️ | Needs SQLite session adapter for OpenCode's session format |
| `/flux:score` | ⚠️ | Needs SQLite session adapter |
| `/flux:profile` | ⚠️ | Needs config adapter for OpenCode's config format |
| `/flux:interview` | ⚠️ | Removed from upstream — functionality merged into `/flux:scope` |

### Deprecated in This Port

| Feature | Notes |
|---------|-------|
| `memory-scout` agent | Deprecated upstream — replaced by brain vault |
| `fluxctl memory` commands | Deprecated upstream — replaced by brain vault |

**36 skills** · **36 commands** · **21 agents** · **3 hooks** · **18 scripts**

---

## Install

```bash
git clone https://github.com/Nairon-AI/flux-opencode.git
cd flux-opencode
./install.sh --project /path/to/your/project
```

Then in your project:

```bash
opencode
/flux:setup
```

### Installing MCPs, Skills, and Plugins

Flux includes install scripts adapted for OpenCode's config format:

```bash
# Install an MCP server (writes to .opencode/opencode.json)
scripts/install-mcp.sh context7 '{"type":"local","command":"npx","args":["-y","@context7/mcp"]}'

# Install a skill (writes to .opencode/skill/)
scripts/install-skill.sh my-skill ./path/to/skill project

# Install a plugin (adds to opencode.json plugin array)
scripts/install-plugin.sh my-plugin @my-org/my-plugin
```

Or use `/flux:improve` to get AI-powered recommendations and automated installation.

---

## Brain Vault

Flux includes a persistent memory system that survives across sessions:

```
.flux/brain/
├── index.md              ← root entry point
├── principles/           ← engineering principles (16 built-in)
├── pitfalls/             ← auto-captured from reviews
├── conventions/          ← project-specific patterns
├── decisions/            ← architectural decisions
├── business/             ← product context, team, glossary
└── codebase/             ← project-specific gotchas
```

- `/flux:reflect` captures learnings after each session
- `/flux:meditate` prunes and promotes brain content
- `/flux:ruminate` mines conversation history for uncaptured patterns
- Brain index is injected at session start via hooks

---

## Requirements

- [OpenCode](https://github.com/anomalyco/opencode)
- Python 3.9+
- jq
- git

---

## Architecture

```
.opencode/
├── skill/          ← 36 workflow skills (SKILL.md + supporting files)
├── command/flux/   ← 36 slash commands (thin routing to skills)
├── agent/          ← 21 specialized subagents
├── hooks/          ← 3 session hooks (brain inject, auto-index, health pulse)
├── plugin/         ← Ralph guard (TypeScript plugin)
├── bin/            ← fluxctl CLI (bundled)
└── opencode.json   ← OpenCode configuration

scripts/            ← 18 utility scripts (install, validate, manage)
docs/               ← Architecture, best practices, troubleshooting
.github/            ← CI workflows, PR template
```

See [docs/architecture.md](docs/architecture.md) for the full execution flow.

---

## License

MIT

---

<p align="center">
  <a href="https://discord.gg/CEQMd6fmXk">Discord</a> ·
  <a href="https://github.com/Nairon-AI/flux">Upstream (Claude Code)</a> ·
  <a href="./PORT-TRACKER.md">Port Tracker</a>
</p>

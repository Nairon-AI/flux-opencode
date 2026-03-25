<div align="center">

# Flux for OpenCode

[![Version](https://img.shields.io/badge/version-v0.3.0-green)](./CHANGELOG.md)
[![Status](https://img.shields.io/badge/status-stable-brightgreen)](./CHANGELOG.md)
[![Skills](https://img.shields.io/badge/skills-36-blue)](./PORT-TRACKER.md)
[![Commands](https://img.shields.io/badge/commands-36-blue)](./PORT-TRACKER.md)
[![Discord](https://img.shields.io/badge/Discord-Join-5865F2?logo=discord&logoColor=white)](https://discord.gg/CEQMd6fmXk)

**Native port of [Flux](https://github.com/Nairon-AI/flux) for [OpenCode](https://github.com/anomalyco/opencode).**

</div>

---

## What's New in v0.3.0

**Major feature port** from upstream Flux — 15 new skills, 18 new commands, 3 hooks, 10 scripts, and full install infrastructure.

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

## Feature Parity

| Feature | Status | Notes |
|---------|--------|-------|
| `/flux:plan` | ✅ | Core workflow |
| `/flux:work` | ✅ | Core workflow |
| `/flux:scope` | ✅ | Double Diamond scoping |
| `/flux:interview` | ✅ | Requirements discovery |
| `/flux:sync` | ✅ | State sync |
| `/flux:impl-review` | ✅ | Implementation review |
| `/flux:plan-review` | ✅ | Plan review |
| `/flux:epic-review` | ✅ | Epic review |
| `/flux:prime` | ✅ | Codebase analysis |
| `/flux:contribute` | ✅ | Bug fix PRs |
| `/flux:desloppify` | ✅ | Code quality |
| `/flux:brain` | ✅ | **NEW** Persistent memory |
| `/flux:reflect` | ✅ | **NEW** Session learnings |
| `/flux:meditate` | ✅ | **NEW** Brain vault audit |
| `/flux:ruminate` | ✅ | **NEW** History mining |
| `/flux:threat-model` | ✅ | **NEW** STRIDE threat model |
| `/flux:security-scan` | ✅ | **NEW** Vulnerability scanning |
| `/flux:security-review` | ✅ | **NEW** Security review |
| `/flux:vuln-validate` | ✅ | **NEW** Finding validation |
| `/flux:rca` | ✅ | **NEW** Root cause analysis |
| `/flux:propose` | ✅ | **NEW** Stakeholder proposals |
| `/flux:gate` | ✅ | **NEW** Staging gate |
| `/flux:skill-builder` | ✅ | **NEW** Skill creation |
| `/flux:improve-agents-md` | ✅ | **NEW** AGENTS.md optimization |
| `/flux:release` | ✅ | **NEW** Release management |
| `/flux:status` | ✅ | **NEW** Workflow status |
| `/flux:improve` | ⚠️ | Needs SQLite session adapter |
| `/flux:score` | ⚠️ | Needs SQLite session adapter |
| `/flux:profile` | ⚠️ | Needs config adapter |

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

## CLI Test Results

| Command | Status | Command | Status |
|---------|--------|---------|--------|
| `init` | ✅ | `memory init` | ✅ |
| `detect` | ✅ | `memory add` | ✅ |
| `status` | ✅ | `memory list` | ✅ |
| `config get/set` | ✅ | `checkpoint save` | ✅ |
| `epic create` | ✅ | `checkpoint restore` | ✅ |
| `epics` | ✅ | `validate` | ✅ |
| `task create` | ✅ | `cat` | ✅ |
| `tasks` | ✅ | `block` | ✅ |
| `show` | ✅ | `dep add` | ✅ |
| `ready` | ✅ | `ralph *` | ✅ |
| `start` | ✅ | `opencode *` | ✅ |
| `done` | ✅ | `list` | ✅ |

---

## License

MIT

---

<p align="center">
  <a href="https://discord.gg/CEQMd6fmXk">Discord</a> ·
  <a href="https://github.com/Nairon-AI/flux">Upstream</a> ·
  <a href="./PORT-TRACKER.md">Port Tracker</a>
</p>

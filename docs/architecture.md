# Flux OpenCode Architecture

How Flux OpenCode executes commands and turns workflow friction into actionable improvements.

For the formal workflow state machine (all states, transitions, routing rules, and guards), see [state-machine.md](state-machine.md).

## High-Level Flow

1. User runs `/flux:*` command.
2. Command file in `.opencode/command/flux/*.md` routes to a skill.
3. Skill orchestrates scripts in `scripts/` or `.opencode/bin/fluxctl`.
4. Scripts return structured JSON.
5. Skill presents output and executes selected actions.

## Core Components

### Command Layer

- Location: `.opencode/command/flux/`
- Purpose: thin routing layer from command to skill.

Example:
- `/flux:improve` -> `.opencode/skill/flux-opencode-improve/`
- `/flux:plan` -> `.opencode/skill/flux-opencode-plan/`
- `/flux:work` -> `.opencode/skill/flux-opencode-work/`

### Skill Layer

- Location: `.opencode/skill/`
- Purpose: deterministic workflow instructions and UX behavior.
- A skill is a folder, not just a markdown file: `SKILL.md` plus optional `references/`, `scripts/`, `assets/`, and sibling workflow docs.
- Keep `SKILL.md` focused on routing, workflow, and gotchas; push detailed references and deterministic logic into supporting files.
- See [skills-best-practices.md](skills-best-practices.md) for the authoring rules.

### Agent Layer

- Location: `.opencode/agent/`
- Purpose: specialized subagents for parallel context gathering and review.
- Agents are defined as markdown files with YAML frontmatter specifying `mode: subagent` and tool permissions.

### Script Layer

- Location: `scripts/` and `.opencode/bin/`
- Purpose: programmatic operations and analysis.

Important scripts:
- `fluxctl` (`.opencode/bin/`) - task/epic tracking CLI
- `validate_skills.py` - skill validation
- `version-check.sh` - version comparison
- `verify-install.sh` - installation verification
- `manage-preferences.sh` - recommendation preferences
- `install-cli.sh` - CLI tool installer
- `rollback.sh` - snapshot rollback

### Plugin Layer

- Location: `.opencode/plugin/`
- Purpose: TypeScript hooks for OpenCode's plugin system (Ralph guard, etc.)

## Data Model

### Project-Local State

- `.flux/preferences.json` - dismissed recommendations, alternatives
- `.flux/` - task graph/specs for plan/work workflows
- `.flux/brain/` - canonical brain vault for principles, pitfalls, business context, and decisions

### User-Global State

- `~/.flux/recommendations` - cloned recommendations database
- `~/.flux/last_improve` - timestamp used by periodic nudge
- `~/.flux/last_meditate` - brain vault audit timestamp
- `~/.flux/config.json` - optional configuration

## Privacy Model

- Default behavior is local analysis.
- Session analysis requires explicit consent.
- Brain vault is project-local and never transmitted externally.

## Reliability Model

- Friction-first matching: no friction -> no recommendation.
- Install flow uses snapshot/rollback workflow.
- Non-blocking improvements: optional discovery failures do not block core recommendations.

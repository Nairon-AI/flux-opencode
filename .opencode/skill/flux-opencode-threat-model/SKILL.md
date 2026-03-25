---
name: flux-opencode-threat-model
description: Generate a STRIDE-based security threat model for a repository. Use when setting up security monitoring, after architecture changes, during /flux:scope, or for security audits. Triggers on /flux:threat-model.
---

# Threat Model Generation

Generate a comprehensive security threat model for a repository using the STRIDE methodology. This skill analyzes the codebase architecture and produces an LLM-optimized threat model document that other security skills can reference.

Adapted from [Factory AI security-engineer plugin](https://github.com/Factory-AI/factory-plugins).

## When to Use This Skill

- **First-time setup** - New repository needs initial threat model
- **During /flux:scope** - Evaluate security of PRDs and technical plans
- **Architecture changes** - Significant changes to components, APIs, or data flows
- **Security audit** - Periodic review or compliance requirement
- **Manual request** - Security team requests updated threat model

## Inputs

Before running this skill, gather or confirm:

| Input                   | Description                                             | Required                         |
| ----------------------- | ------------------------------------------------------- | -------------------------------- |
| Repository path         | Root directory to analyze                               | Yes (default: current directory) |
| Existing threat model   | Path to existing `.flux/threat-model.md` if updating    | No                               |
| Compliance requirements | Frameworks to consider (SOC2, GDPR, HIPAA, etc.)        | No                               |
| Security contacts       | Email addresses for security team notifications         | No                               |

## Instructions

Follow these steps in order:

### Step 1: Analyze Repository Structure

Scan the codebase to understand the system:

1. **Identify languages and frameworks**
   - Check `package.json`, `requirements.txt`, `go.mod`, `Cargo.toml`, etc.
   - Note the primary tech stack

2. **Map components and services**
   - Look for `apps/`, `services/`, `packages/` directories
   - Identify entry points: API routes, CLI commands, web handlers
   - Note databases, caches, message queues

3. **Identify external interfaces**
   - HTTP endpoints (REST, GraphQL)
   - File upload handlers
   - Webhook receivers
   - OAuth/SSO integrations
   - CLI commands that accept user input

4. **Trace data flows**
   - How does user input enter the system?
   - Where is sensitive data stored?
   - What external services are called?

### Step 2: Identify Trust Boundaries

Define security zones:

1. **Public Zone** (untrusted) - All external HTTP endpoints, public APIs, user-uploaded files
2. **Authenticated Zone** (partially trusted) - Endpoints requiring valid session/token
3. **Internal Zone** (trusted) - Service-to-service communication, admin endpoints, database connections

Document where trust boundaries exist and what validates transitions between zones.

### Step 3: Inventory Critical Assets

Classify data by sensitivity: PII, Credentials & Secrets, Business-Critical Data.

### Step 4: Apply STRIDE Analysis

For each major component, analyze threats in all six categories:

- **S - Spoofing Identity**: weak authentication, session handling, API key exposure
- **T - Tampering with Data**: SQL injection, XSS, mass assignment, missing input validation
- **R - Repudiation**: missing audit logs, insufficient logging
- **I - Information Disclosure**: IDOR, verbose errors, hardcoded secrets, data leaks
- **D - Denial of Service**: missing rate limits, resource exhaustion
- **E - Elevation of Privilege**: missing authorization checks, role manipulation

For each identified threat: describe the attack scenario, list vulnerable components, show code patterns, note existing mitigations, identify gaps, assign severity and likelihood.

### Step 5: Document Vulnerability Patterns

Create a library of code patterns specific to this codebase's tech stack. See `references/stride-template.md` for the full template structure.

### Step 6: Generate Output Files

Create two files:

#### 1. `.flux/threat-model.md`

Use the template in `references/stride-template.md` to generate a comprehensive threat model.

#### 2. `.flux/security-config.json`

```json
{
  "threat_model_version": "1.0.0",
  "last_updated": "<ISO timestamp>",
  "security_team_contacts": [],
  "compliance_requirements": [],
  "scan_frequency": "on_commit",
  "severity_thresholds": {
    "block_merge": ["CRITICAL"],
    "require_review": ["HIGH", "CRITICAL"],
    "notify_security_team": ["CRITICAL"]
  },
  "vulnerability_patterns": {
    "enabled": ["sql_injection", "xss", "command_injection", "path_traversal", "auth_bypass", "idor"],
    "custom_patterns_path": null
  }
}
```

## Success Criteria

- [ ] `.flux/threat-model.md` exists with all sections populated
- [ ] `.flux/security-config.json` exists with valid JSON
- [ ] All major components have STRIDE analysis
- [ ] Vulnerability patterns match the tech stack
- [ ] Document is written in natural language (LLM-readable)
- [ ] No placeholder text remains

## Verification

```bash
test -s .flux/threat-model.md && echo "Threat model exists"
cat .flux/security-config.json | jq . > /dev/null && echo "Config is valid JSON"
grep -q "## 1. System Overview" .flux/threat-model.md && echo "Has System Overview"
grep -q "## 5. Threat Analysis" .flux/threat-model.md && echo "Has Threat Analysis"
```

## Gotchas

- A useful threat model must stay specific to the repo and architecture. Generic STRIDE filler is worse than no model because downstream skills trust it.
- When architecture changes, refresh the affected sections instead of assuming an old threat model is still authoritative.
- Write for downstream agents as well as humans: concrete components, trust boundaries, and realistic attack paths beat abstract security slogans.

## References

- [STRIDE Threat Modeling](https://docs.microsoft.com/en-us/azure/security/develop/threat-modeling-tool-threats)
- [OWASP Threat Modeling](https://owasp.org/www-community/Threat_Modeling)
- Template: `references/stride-template.md`

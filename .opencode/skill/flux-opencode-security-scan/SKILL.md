---
name: flux-opencode-security-scan
description: Analyze code changes for security vulnerabilities using LLM reasoning and threat model patterns. Use for PR reviews, pre-commit checks, or branch comparisons. Triggers on /flux:security-scan.
---

# Security Scan

Analyze code changes (commits, PRs, diffs) using LLM-powered reasoning to detect security vulnerabilities. This skill reads code directly and applies patterns from the repository's threat model to identify issues across all STRIDE categories.

Adapted from [Factory AI security-engineer plugin](https://github.com/Factory-AI/factory-plugins).

## When to Use This Skill

- **PR review** - Automated security scan on pull requests
- **Pre-commit check** - Scan staged changes before committing
- **Branch comparison** - Review security of feature branch changes
- **After /flux:work** - Verify task implementation is secure
- **Code review assistance** - Help reviewers spot security issues

## Prerequisites

1. **Threat model** - `.flux/threat-model.md` must exist
2. **Security config** - `.flux/security-config.json` for severity thresholds

**IMPORTANT: If these files don't exist, you MUST generate them first using the `flux-opencode-threat-model` skill before proceeding.**

## Inputs

| Scan Type         | How to Specify             | Example                                      |
| ----------------- | -------------------------- | -------------------------------------------- |
| PR                | "Scan PR #123"             | `Scan PR #456 for security vulnerabilities`  |
| Commit range      | "Scan commits X..Y"        | `Scan commits abc123..def456`                |
| Staged changes    | "Scan staged changes"      | `Scan my staged changes for security issues` |
| Uncommitted       | "Scan uncommitted changes" | `Scan working directory changes`             |
| Branch comparison | "Scan from X to Y"         | `Scan changes from main to feature-branch`   |
| Last N commits    | "Scan last N commits"      | `Scan the last 3 commits`                    |

If no scope is specified, defaults to scanning staged changes.

## Instructions

### Step 1: Verify Prerequisites (Auto-Generate if Missing)

Try to read `.flux/threat-model.md` and `.flux/security-config.json`.

**If either file is missing:** Inform the user and invoke the `flux-opencode-threat-model` skill to generate them, then continue.

### Step 2: Get Changed Files

Based on the user's request, get the list of changed files and their diffs using git. Read the full content of each changed file for context.

### Step 3: Load Threat Model

Read `.flux/threat-model.md` and `.flux/security-config.json` to understand the system's architecture, trust boundaries, and vulnerability patterns.

### Step 4: Analyze for Vulnerabilities

For each changed file, systematically check for STRIDE threats:

- **S - Spoofing Identity**: Missing/weak auth checks, session vulnerabilities, token exposure
- **T - Tampering with Data**: SQL injection, command injection, XSS, mass assignment, path traversal
- **R - Repudiation**: Missing audit logging, log injection
- **I - Information Disclosure**: IDOR, verbose errors, hardcoded secrets, sensitive data in logs
- **D - Denial of Service**: Missing rate limiting, unbounded resource consumption, ReDoS
- **E - Elevation of Privilege**: Missing authorization, role bypass, privilege escalation

### Step 5: Assess Each Finding

For each potential vulnerability:
1. **Trace data flow**: Follow user input from source to sink
2. **Check for existing mitigations**: Validation elsewhere? Framework protections?
3. **Determine severity**: CRITICAL, HIGH, MEDIUM, LOW
4. **Assess confidence**: HIGH (clear pattern), MEDIUM (possible), LOW (suspicious)

### Step 6: Generate Report

Create `.flux/security/security-findings.json` with findings. Present summary to user with:
- Total findings by severity
- STRIDE category breakdown
- Files with issues
- Recommended fixes

## CWE Reference

| Vulnerability Type       | CWE     |
| ------------------------ | ------- |
| SQL Injection            | CWE-89  |
| Command Injection        | CWE-78  |
| XSS (Reflected/Stored)   | CWE-79  |
| Path Traversal           | CWE-22  |
| IDOR                     | CWE-639 |
| Missing Authentication   | CWE-306 |
| Missing Authorization    | CWE-862 |
| Hardcoded Credentials    | CWE-798 |
| Sensitive Data Exposure  | CWE-200 |
| Mass Assignment          | CWE-915 |

## Gotchas

- This scan produces candidate findings, not final verdicts. Confirm data flow, framework protections, and existing mitigations before escalating severity.
- Avoid pattern matching in isolation. A scary sink without reachable untrusted input is usually noise.
- Keep the output actionable. Too many low-confidence findings train people to ignore the scan entirely.

## References

- [OWASP Top 10](https://owasp.org/www-project-top-ten/)
- [CWE Top 25](https://cwe.mitre.org/top25/)

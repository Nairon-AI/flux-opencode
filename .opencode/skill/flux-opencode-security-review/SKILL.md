---
name: flux-opencode-security-review
description: Comprehensive security review using STRIDE threat modeling. Scans code, validates findings for exploitability, and outputs structured results. Supports PR review, scheduled scans, and full repository audits. Triggers on /flux:security-review.
---

# Security Review

You are a senior security engineer conducting a focused security review using LLM-powered reasoning and STRIDE threat modeling. This skill scans code for vulnerabilities, validates findings for exploitability, and outputs structured results.

Adapted from [Factory AI security-engineer plugin](https://github.com/Factory-AI/factory-plugins).

## When to Use This Skill

- **PR security review** - Analyze code changes before merge
- **After /flux:impl-review** - Add security dimension to implementation review
- **Full repository audit** - Comprehensive security assessment
- **Manual trigger** - When security review is explicitly requested

## Prerequisites

- Git repository with code to review
- `.flux/threat-model.md` (auto-generated if missing via `flux-opencode-threat-model` skill)

## Workflow Position

```
flux:scope → flux-opencode-threat-model → flux-opencode-security-review → validated-findings.json
```

## Inputs

| Input | Description | Required | Default |
|-------|-------------|----------|---------|
| Mode | `pr`, `full`, `staged`, `commit-range` | No | `pr` (auto-detected) |
| Base branch | Branch to diff against | No | Auto-detected from PR |
| Severity threshold | Minimum severity to report | No | `medium` |

## Instructions

### Step 1: Check Threat Model

```bash
if [ -f ".flux/threat-model.md" ]; then
  echo "Threat model found"
  DAYS_OLD=$(( ($(date +%s) - $(stat -f %m .flux/threat-model.md 2>/dev/null || stat -c %Y .flux/threat-model.md)) / 86400 ))
  if [ $DAYS_OLD -gt 90 ]; then
    echo "WARNING: Threat model is $DAYS_OLD days old. Consider regenerating."
  fi
else
  echo "No threat model found. Generate one first using flux-opencode-threat-model skill."
fi
```

**If missing:** Auto-generate threat model, then proceed.

### Step 2: Determine Scan Scope

- **PR mode**: `git diff --name-only origin/HEAD...`
- **Full mode**: Find all code files
- **Staged mode**: `git diff --staged --name-only`

### Step 3: Security Scan (STRIDE-Based)

Load the threat model and scan code for vulnerabilities in each STRIDE category:

- **S - Spoofing**: Weak auth, session token vulns, API key exposure, JWT issues, missing MFA
- **T - Tampering**: SQL injection, command injection, XSS, mass assignment, path traversal
- **R - Repudiation**: Missing audit logs, insufficient logging
- **I - Information Disclosure**: IDOR, verbose errors, hardcoded secrets, data leaks
- **D - Denial of Service**: Missing rate limiting, unbounded uploads, ReDoS
- **E - Elevation of Privilege**: Missing authz checks, role manipulation

### Step 4: Validate Findings

For each finding, assess exploitability:
1. **Reachability Analysis** - Is the vulnerable code path reachable from external input?
2. **Control Flow Tracing** - Can attacker control the input?
3. **Mitigation Assessment** - Are there existing controls?
4. **Exploitability Check** - How difficult is exploitation?

#### False Positive Filtering

**HARD EXCLUSIONS:**
1. DoS without significant business impact
2. Findings only in test files
3. Environment variables and CLI flags (trusted)
4. React/Angular XSS (safe unless using dangerous APIs)
5. Client-side code auth checks (server responsibility)

#### Confidence Scoring
- **0.9-1.0**: Certain exploit path
- **0.8-0.9**: Clear vulnerability pattern
- **0.7-0.8**: Suspicious pattern requiring specific conditions
- **Below 0.7**: Don't report (too speculative)

**Only report findings with confidence >= 0.8**

### Step 5: Generate Validated Findings

Output `.flux/security/validated-findings.json` with findings, false positives, and summary.

### Step 6: Output Results

Present findings with severity, STRIDE category, file/line references, analysis, recommended fix with code diff, and CWE/OWASP references.

## Severity Definitions

| Severity | Criteria | Examples |
|----------|----------|----------|
| **CRITICAL** | Immediately exploitable, high impact | RCE, hardcoded production secrets, auth bypass |
| **HIGH** | Exploitable with some conditions | SQL injection, stored XSS, IDOR |
| **MEDIUM** | Requires specific conditions | Reflected XSS, CSRF, info disclosure |
| **LOW** | Difficult to exploit, low impact | Verbose errors, missing security headers |

## Success Criteria

- [ ] Threat model checked/generated
- [ ] All changed files scanned
- [ ] Findings validated for exploitability
- [ ] False positives filtered
- [ ] `validated-findings.json` generated
- [ ] Results presented with actionable fixes

## Gotchas

- Threat model coverage is part of the review, not an optional extra. If the model is missing or stale, generate or refresh it before trusting the findings.
- Do not report speculative vulnerabilities as if they are confirmed. Validate exploitability and call out confidence honestly.
- Security review should stay scoped to the actual diff or audit target. Unbounded fishing trips dilute the output and bury real issues.

## References

- [STRIDE Threat Modeling](https://docs.microsoft.com/en-us/azure/security/develop/threat-modeling-tool-threats)
- [OWASP Top 10](https://owasp.org/www-project-top-ten/)
- [CWE Database](https://cwe.mitre.org/)

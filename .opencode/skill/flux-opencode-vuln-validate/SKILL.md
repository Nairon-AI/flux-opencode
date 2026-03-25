---
name: flux-opencode-vuln-validate
description: Validate security findings by assessing exploitability, filtering false positives, and generating proof-of-concept exploits. Use after running flux-security-scan to confirm vulnerabilities. Triggers on /flux:vuln-validate.
---

# Vulnerability Validation

Validate security findings by assessing whether they are actually exploitable in the context of this codebase. This skill filters false positives, confirms real vulnerabilities, and generates proof-of-concept exploits.

Adapted from [Factory AI security-engineer plugin](https://github.com/Factory-AI/factory-plugins).

## When to Use This Skill

- **After flux-opencode-security-scan** - Validate findings before blocking PRs
- **HIGH/CRITICAL findings** - Prioritize validation of severe findings
- **Before patching** - Confirm vulnerability is real before investing in fixes
- **Security review** - Deep-dive validation of specific findings

## Prerequisites

- `.flux/threat-model.md` must exist (from `flux-opencode-threat-model` skill)
- `.flux/security/security-findings.json` must exist (from `flux-opencode-security-scan` skill)

## Instructions

### Step 1: Load Context

1. Read `.flux/security/security-findings.json`
2. Read `.flux/threat-model.md` for system context
3. Identify which findings to validate based on inputs

### Step 2: Reachability Analysis

For each finding:
1. **Trace entry points** - Can external users reach this code path?
2. **Map the call chain** - Document each function call from entry to vulnerable code
3. **Classify reachability**: `EXTERNAL`, `AUTHENTICATED`, `INTERNAL`, `UNREACHABLE`

### Step 3: Control Flow Analysis

1. **Identify the source** - Where does the tainted data originate?
2. **Trace data flow** - Follow from source to sink, note transformations
3. **Assess attacker control** - Can they fully control the input?

### Step 4: Mitigation Assessment

1. **Input validation** - Is input validated before reaching vulnerable code?
2. **Framework protections** - ORM parameterization, React XSS escaping, etc.
3. **Security middleware** - WAF rules, rate limiting, CSP headers
4. **Reference threat model** - Check existing mitigations section

### Step 5: Exploitability Assessment

| Rating            | Criteria                                                            |
| ----------------- | ------------------------------------------------------------------- |
| `EASY`            | No special conditions, standard tools, publicly known technique     |
| `MEDIUM`          | Requires specific conditions, timing, or chained vulnerabilities    |
| `HARD`            | Requires insider knowledge, rare conditions, or advanced techniques |
| `NOT_EXPLOITABLE` | Theoretical vulnerability but not practically exploitable           |

### Step 6: Generate Proof-of-Concept

For confirmed vulnerabilities, create a proof-of-concept with payload, request, expected behavior, and actual behavior.

### Step 7: Calculate CVSS Score

Assign a CVSS 3.1 score based on Attack Vector, Attack Complexity, Privileges Required, User Interaction, Scope, and CIA impact.

### Step 8: Classify Finding

| Status                | Meaning                                        |
| --------------------- | ---------------------------------------------- |
| `CONFIRMED`           | Vulnerability is real and exploitable          |
| `LIKELY`              | Probably exploitable but couldn't fully verify |
| `FALSE_POSITIVE`      | Not actually a vulnerability (document why)    |
| `NEEDS_MANUAL_REVIEW` | Requires human security expert review          |

### Step 9: Generate Output

Create `.flux/security/validated-findings.json` with validated findings, false positives, and summary statistics.

## Success Criteria

- [ ] All specified findings have been analyzed
- [ ] Each finding has a status
- [ ] Confirmed findings have exploitation paths documented
- [ ] Confirmed findings have proof-of-concept exploits
- [ ] False positives have clear reasoning
- [ ] CVSS scores calculated for confirmed findings

## Gotchas

- Validation is about exploitability, not rhetoric. A scary finding without reachability or a credible attack path should not be marked confirmed.
- Proof-of-concept work must stay safe and non-destructive. Demonstrate impact without creating new risk for the repo or environment.
- False-positive reasoning needs evidence, not vibes. Cite the validation layer, framework protection, or unreachable path that neutralizes the finding.

## References

- [CVSS 3.1 Calculator](https://www.first.org/cvss/calculator/3.1)
- [OWASP Testing Guide](https://owasp.org/www-project-web-security-testing-guide/)

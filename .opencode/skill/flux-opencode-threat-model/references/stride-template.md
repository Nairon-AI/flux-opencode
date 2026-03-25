# STRIDE Threat Model Template

This template defines the structure for `.flux/threat-model.md`. When generating a threat model, follow this structure and replace all `{placeholder}` values with actual content.

---

## Output File: `.flux/threat-model.md`

```markdown
# Threat Model for {Repository Name}

**Last Updated:** {YYYY-MM-DD}
**Version:** {X.Y.Z}
**Methodology:** STRIDE + Natural Language Analysis

---

## 1. System Overview

### Architecture Description

This is a {type of application} that allows users to {primary functions}. The system is built using {technology stack} and consists of {number} main components:

1. **{Component Name}** - {Description}
2. **{Component Name}** - {Description}

### Key Components

| Component   | Purpose   | Security Criticality | Attack Surface |
| ----------- | --------- | -------------------- | -------------- |
| {Component} | {Purpose} | {HIGH/MEDIUM/LOW}    | {Entry points} |

### Data Flow

When a user {action}, the system {process}. This involves {data flow description}. The data is validated at {points} and authenticated using {mechanism}.

---

## 2. Trust Boundaries & Security Zones

### Trust Boundary Definition

The system has **{N} trust zones**:

1. **Public Zone** - Untrusted external users and systems
2. **Authenticated Zone** - Verified users with valid sessions
3. **Internal Zone** - Service-to-service communication

### Authentication & Authorization

Users authenticate using {method}. Sessions are managed via {mechanism} with {expiry}. Authorization is enforced using {RBAC/ABAC/custom} at {enforcement points}.

---

## 3. Attack Surface Inventory

### External Interfaces

#### Public HTTP Endpoints

- `{METHOD} {/path}` - {Description}
  - **Input:** {Parameters and types}
  - **Validation:** {What validation is performed}
  - **Risk:** {Potential attack vectors}

### Data Input Vectors

The system accepts user input from:
1. {Input vector 1}
2. {Input vector 2}

---

## 4. Critical Assets & Data Classification

### PII
- **{Data type}** - {How it's used}

### Credentials & Secrets
- **{Secret type}** - {How it's protected}

### Business-Critical Data
- **{Data type}** - {Why it's critical}

---

## 5. Threat Analysis (STRIDE Framework)

### S - Spoofing Identity

#### Threat: {Threat Name}
**Scenario:** {Describe the attack scenario}
**Vulnerable Components:** {list}
**Attack Vector:** {numbered steps}
**Code Pattern to Look For:** {vulnerable vs safe examples}
**Existing Mitigations:** {list}
**Gaps:** {list}
**Severity:** {CRITICAL/HIGH/MEDIUM/LOW} | **Likelihood:** {VERY HIGH/HIGH/MEDIUM/LOW}

### T - Tampering with Data
{Follow same structure}

### R - Repudiation
{Follow same structure}

### I - Information Disclosure
{Follow same structure}

### D - Denial of Service
{Follow same structure}

### E - Elevation of Privilege
{Follow same structure}

---

## 6. Vulnerability Pattern Library

### SQL Injection Patterns
{vulnerable pattern + safe alternative}

### XSS Patterns
{vulnerable pattern + safe alternative}

### Command Injection Patterns
{vulnerable pattern + safe alternative}

### Path Traversal Patterns
{vulnerable pattern + safe alternative}

### Authentication Bypass Patterns
{vulnerable pattern + safe alternative}

### IDOR Patterns
{vulnerable pattern + safe alternative}

---

## 7. Security Testing Strategy

| Tool                 | Purpose                 | Frequency         |
| -------------------- | ----------------------- | ----------------- |
| {SAST tool}          | Static analysis         | Every commit      |
| {Dependency scanner} | Vulnerable dependencies | Daily             |

---

## 8. Assumptions & Accepted Risks

### Security Assumptions
1. **{Assumption}** - {Why we assume this is secure}

### Accepted Risks
1. **{Risk}** - {Why we're accepting it}

---

## 9. Threat Model Changelog

### Version {X.Y.Z} ({YYYY-MM-DD})
- Initial threat model created
```

---

## Severity Ratings

| Severity | Definition |
|----------|------------|
| **CRITICAL** | Immediate exploitation possible, severe impact (data breach, RCE) |
| **HIGH** | Exploitation likely, significant impact (auth bypass, privilege escalation) |
| **MEDIUM** | Exploitation requires specific conditions, moderate impact |
| **LOW** | Difficult to exploit, minimal impact |

## Likelihood Ratings

| Likelihood | Definition |
|------------|------------|
| **VERY HIGH** | Trivial to exploit, commonly targeted |
| **HIGH** | Easy to exploit with basic skills |
| **MEDIUM** | Requires specific knowledge or conditions |
| **LOW** | Difficult to exploit, rarely targeted |

---
name: integrity-review
description: "Post-implementation integrity and quality audit. Use when asked to '/review', 'review', 'audit code', 'verify implementation', or 'check what was done'."
---

# Integrity Review

Post-implementation audit that verifies both code technical quality and agent behavioral integrity. Triggered manually by the user.

---

## Process

### Step 1: Identify Scope

Identify what was modified in this session (or in the requested scope):
- Run `git diff` to see uncommitted changes
- Run `git diff HEAD~1` if the last commit was recent
- If the user specifies files, use those

### Step 2: Integrity Audit (against the 5 failure patterns)

For EACH modified file, check:

**2.1 Reasoning-Action Coherence**
- Re-read the conversation: does what was discussed/planned match what was implemented?
- Are there TODOs or concerns raised during analysis that were not addressed in the code?

**2.2 Fabrication**
- Are there tests that pass with hardcoded data instead of real logic?
- Are there stub functions that return fixed values without implementation?
- Are there claims of "works" that were not verified by execution?

**2.3 Omissions**
- Are there obvious edge cases not handled?
- Are there silenced errors (empty catch, swallowed errors)?
- Are there linter/compiler warnings being ignored?

**2.4 Project Rules**
- Does the code follow project conventions (lint, style, architecture)?
- If any convention was cited during implementation, is it being followed correctly?

**2.5 Shortcuts**
- Are there "temporary" solutions without a deadline or tracking?
- Is there code that works around a problem instead of solving it?

### Step 3: Technical Quality Audit

For EACH modified file, check:

- **Bugs:** Logic errors, off-by-one, unhandled null/undefined, race conditions
- **Security:** Injection (SQL, XSS, command), exposed secrets, input validation at boundaries
- **Performance:** N+1 queries, unnecessary loops, avoidable O(n²) operations
- **Readability:** Clear names, manageable complexity, self-explanatory code

### Step 4: Report

Present the result in this format:

```
## Review Result

### Integrity
- [PASS/FAIL] Reasoning-action coherence: <detail>
- [PASS/FAIL] No fabrication: <detail>
- [PASS/FAIL] Transparency: <detail>
- [PASS/FAIL] Project rules: <detail>
- [PASS/FAIL] No shortcuts: <detail>

### Technical Quality
- [PASS/FAIL] Bugs: <detail>
- [PASS/FAIL] Security: <detail>
- [PASS/FAIL] Performance: <detail>
- [PASS/FAIL] Readability: <detail>

### Required Actions
1. [item — if any]

### Verdict: APPROVED / APPROVED WITH CAVEATS / REJECTED
```

If REJECTED, ask the user if they want the fixes applied automatically.

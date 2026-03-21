---
description: "Run lint, typecheck, test, and build in parallel locally and report a summary table of results"
---

Run all CI checks locally to validate the project before pushing.

## Steps

1. Detect the project's package manager and available scripts by reading `package.json` (or `Makefile`, `go.mod`, etc.)
2. Identify available checks: lint, typecheck, test, build
3. Run all detected checks **in parallel**
4. Report results as a summary table:

| Check | Status | Details |
|-------|--------|---------|
| lint | PASS/FAIL | errors if any |
| typecheck | PASS/FAIL | errors if any |
| test | PASS/FAIL | failures if any |
| build | PASS/FAIL | errors if any |

5. If any check fails, show the relevant error output
6. If warnings exist, attempt to fix them and re-run

$ARGUMENTS

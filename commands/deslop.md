---
description: "Clean up AI-generated code slop — remove obvious comments, simplify over-engineered patterns, remove dead code"
---

Review and clean up code that shows signs of AI-generated slop.

## What to Remove

### Comments
- Comments that restate the code: `// increment counter` above `counter++`
- Comments describing "what" instead of "why"
- Commented-out code blocks
- Stale TODOs without context

### Over-Engineering
- Unnecessary abstractions for one-time operations
- Premature generalization (config flags, strategy patterns for single implementations)
- Redundant type annotations where inference is sufficient
- Unnecessary null checks on values that can't be null

### Dead Code
- Unused imports, variables, functions
- Unreachable code branches
- Empty catch blocks

## How

1. If `$ARGUMENTS` specifies files/dirs, scope to those. Otherwise, check recently modified files (`git diff --name-only HEAD~5`)
2. For each file, identify slop patterns
3. Fix directly — don't ask for each change
4. Run linter/typecheck after cleanup to verify nothing broke

$ARGUMENTS

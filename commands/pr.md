---
description: "Create a pull request from current branch with auto-generated title, summary, and testing sections"
---

Create a PR for the current branch.

## Steps

1. Get current branch name and base branch (main/master/develop)
2. Run `git log <base>..HEAD --oneline` to understand all commits
3. Run `git diff <base>..HEAD --stat` for file change summary
4. Generate PR title (imperative, under 70 chars) and structured body:

## PR Body Template

```
## Summary
- [1-3 bullet points describing what changed and why]

## Changes
- [file-level summary of modifications]

## Testing
- [how this was tested / how to verify]
```

5. Ask user to confirm title and body before creating
6. Create PR: `gh pr create --title "..." --body "..."`
7. Report PR URL

$ARGUMENTS

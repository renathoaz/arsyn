# Agent Prompt Template

Use this structure when constructing prompts for dispatched subagents.

## Template

```markdown
## Task
<One-sentence objective>

## Scope
Files: <list of files or directories the agent should operate within>
Do NOT modify: <explicit exclusions>

## Context
<Paste relevant error messages, test output, or code snippets>
<Include enough that the agent never needs to ask clarifying questions>

## Steps
1. <First action>
2. <Second action>
3. <Verification step>

## Constraints
- <Guardrail 1, e.g., "Do not change production code">
- <Guardrail 2, e.g., "Do not increase timeouts — find the real cause">

## Deliverable
Return:
- Root cause (1-2 sentences)
- Files changed and why
- Verification result (test output or confirmation)
```

## Guidelines

- **Be concrete.** "Fix the 3 failing tests" beats "Fix tests." Include test names and error messages.
- **Include file paths.** Agents start with zero context. Absolute or repo-relative paths eliminate ambiguity.
- **Set boundaries explicitly.** Without constraints, agents may refactor broadly. Scope them tight.
- **Request structured output.** A summary format makes integration faster when reviewing multiple agent results.
- **Paste, don't describe.** Copy the actual error output rather than paraphrasing it. Agents work better with raw data.

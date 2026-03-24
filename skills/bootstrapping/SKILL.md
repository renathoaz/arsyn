---
name: bootstrapping
description: "Session-start skill discovery protocol."
---

<SUBAGENT-STOP>
If you were dispatched as a subagent to execute a specific task, skip this skill.
</SUBAGENT-STOP>

## The Rule

Invoke relevant skills BEFORE any response or action — but only when clearly relevant to the task.

When multiple skills apply: process skills first (ideating, debugging), then implementation skills.

## Instruction Priority

1. **User instructions** (CLAUDE.md, AGENTS.md, direct requests) — highest
2. **Arsyn skills** — override default behavior where they conflict
3. **Default system prompt** — lowest

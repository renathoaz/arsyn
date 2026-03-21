---
name: bootstrapping
description: "Establishes skill discovery protocol at session start — ensures relevant skills are invoked before any response. Loaded automatically via session-start hook."
---

<SUBAGENT-STOP>
If you were dispatched as a subagent to execute a specific task, skip this skill.
</SUBAGENT-STOP>

<EXTREMELY-IMPORTANT>
If there is even a 1% chance a skill applies to your current task, you MUST invoke it.
This is not optional. You cannot rationalize your way out of it.
</EXTREMELY-IMPORTANT>

## The Rule

**Invoke relevant skills BEFORE any response or action** — including clarifying questions.

If an invoked skill turns out to be irrelevant, discard it. The cost of checking is negligible; the cost of skipping is not.

When multiple skills apply: process skills first (ideating, debugging), then implementation skills.

## Instruction Priority

1. **User instructions** (CLAUDE.md, GEMINI.md, AGENTS.md, direct requests) — highest
2. **Arsyn skills** — override default behavior where they conflict
3. **Default system prompt** — lowest

If the user's instructions contradict a skill, follow the user.

## Accessing Skills

- **Claude Code:** `Skill` tool
- **Gemini CLI:** `activate_skill` tool
- **Other platforms:** consult platform documentation for skill loading

Skills use Claude Code tool names by default. Non-CC platforms: see `references/codex-tools.md` for equivalents.

## Skill Catalog

Available skills (invoke by name — each contains its own description and instructions):

- ideating
- planning
- executing
- orchestrating
- parallelizing
- tdd
- debugging
- guarding
- auditing
- requesting-review
- handling-review
- skill-crafting
- isolating
- finalizing
- verifying
- precision
- scaffolding
- runbook

## User Instructions

Instructions say WHAT, not HOW. "Add X" or "Fix Y" does not mean skip skill workflows.

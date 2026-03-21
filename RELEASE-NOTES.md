# Arsyn Release Notes

## v2.0.0 (2026-03-21)

Complete rewrite and reorganization for public release.

### What Changed

**All 17 skills renamed** to shorter, gerund-form names per Anthropic conventions (e.g., `writing-plans` → `planning`, `systematic-debugging` → `debugging`). See CHANGELOG.md for the full mapping.

**All skills rewritten** with unique voice, mandatory Gotchas sections, and progressive disclosure via `references/` directories. Built on lessons from [Thariq's skill authoring insights](https://x.com/trq212/status/2033949937936085378) and the [official Anthropic best practices](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices).

**6 commands renamed** for consistency (`/brainstorm` → `/ideate`, `/write-plan` → `/plan`, etc.).

### New Skills

- **scaffolding** — Generates project scaffolds and templates matched to existing codebase conventions.
- **runbook** — Structured incident investigation from symptoms to root cause with evidence collection.

### Key Improvements

- **Playground integration** in ideating — references the playground plugin for visual prototyping during design phase.
- **AskUserQuestion interview pattern** in ideating — structured questions replace freeform text for requirement gathering.
- **Tasks-based coordination** in orchestrating — uses TaskCreate/TaskUpdate for inter-agent state tracking.
- **File-system-as-state** in debugging — writes findings to searchable files instead of relying on context memory.
- **Aggressive bootstrap trim** — session-start skill cut from ~115 to ~60 lines, saving ~2k tokens per conversation.
- **Progressive disclosure** across all skills — heavy content moved to `references/` subdirectories.

### Total: 19 skills (17 rewritten + 2 new)

---

## v1.0.0 (2026-03-17)

Initial release of Arsyn.

### New Skills

- **guarding** — Behavioral guardrails against shortcuts, fabrication, and omission during any implementation task.
- **auditing** — Post-implementation audit that checks both code quality and agent behavioral integrity.
- **make-no-mistake** — Maximum precision directive.

### Total: 17 skills (14 original + 3 new)

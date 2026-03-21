# Claude Search Optimization (CSO)

How Claude discovers skills from a pool of 100+. Optimize for this flow.

## Discovery Flow

1. Claude encounters a problem ("tests are flaky")
2. Scans skill descriptions for matching triggers
3. Reads SKILL.md overview — is this relevant?
4. Scans quick reference / patterns
5. Loads supporting files only when implementing

## Description Field

The `description` tells Claude WHEN to activate, not WHAT the skill does.

**Format:** Start with "Use when..." — focus on triggering conditions only.

**Critical rule: description = trigger, not workflow summary.**

Testing revealed that when a description summarizes workflow, Claude follows the description shortcut instead of reading the full skill. A description saying "code review between tasks" caused Claude to do ONE review, even though the skill specified TWO reviews (spec compliance then code quality).

When changed to just triggering conditions ("Use when executing implementation plans with independent tasks"), Claude correctly read and followed the full process.

**The trap:** Workflow summaries in descriptions create shortcuts Claude will take. The skill body becomes documentation Claude skips.

```yaml
# BAD: Summarizes workflow — Claude may follow this instead of reading skill
description: Use when executing plans - dispatches subagent per task with code review between tasks

# BAD: Too much process detail
description: Use for TDD - write test first, watch it fail, write minimal code, refactor

# GOOD: Just triggering conditions
description: Use when executing implementation plans with independent tasks in the current session

# GOOD: Triggering conditions only
description: Use when implementing any feature or bugfix, before writing implementation code
```

**Content guidelines:**
- Concrete triggers, symptoms, situations that signal the skill applies
- Describe the problem (race conditions, inconsistent behavior) not language-specific symptoms (setTimeout, sleep)
- Technology-agnostic unless the skill itself is technology-specific
- Third person (injected into system prompt)
- Never summarize the skill's process or workflow

## Keyword Coverage

Use words Claude would search for:
- Error messages: "Hook timed out", "ENOTEMPTY", "race condition"
- Symptoms: "flaky", "hanging", "zombie", "pollution"
- Synonyms: "timeout/hang/freeze", "cleanup/teardown/afterEach"
- Tools: Actual commands, library names, file types

## Naming Conventions

**Gerunds (-ing) for processes:** creating-skills, debugging-with-logs, orchestrating

**Name by action or core insight:**
- condition-based-waiting > async-test-helpers
- root-cause-tracing > debugging-techniques
- flatten-with-flags > data-structure-refactoring

## Token Efficiency

Skills loaded frequently burn context in every conversation. Challenge every token.

**Targets:**
- Getting-started workflows: <150 words
- Frequently-loaded skills: <200 words
- Other skills: <500 words

**Techniques:**
- Reference `--help` instead of documenting all flags
- Cross-reference other skills instead of repeating content
- One example per pattern, not three
- Eliminate redundancy with cross-referenced skills

## Cross-Referencing

Use skill name with explicit requirement markers:
- `**REQUIRED:** arsyn:tdd`
- `arsyn:debugging` — for root cause analysis

Never use `@` links — they force-load files immediately, consuming context before needed.

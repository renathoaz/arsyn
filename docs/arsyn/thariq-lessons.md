# Lessons from Thariq: How Anthropic Uses Skills

Summary of [Thariq's post](https://x.com/trq212/status/2033949937936085378) on building Claude Code skills, adapted for Arsyn.

## 9 Skill Categories

Use these categories as a guide when creating project-specific skills:

### 1. Library & API Reference
Guide Claude on using libraries, CLIs, or SDKs where it commonly makes mistakes. Include reference code snippets and a **gotchas** section with common pitfalls.
- Examples: billing-lib, internal-platform-cli

### 2. Product Validation
Describe how to test code correctness using tools like Playwright, tmux, or external validators. Include techniques like recording output and programmatic assertions.
- Examples: signup-flow-driver, checkout-verifier

### 3. Data Retrieval & Analysis
Connect to data systems and monitoring. Include credentials references, dashboard IDs, and common query workflows.
- Examples: funnel-query, grafana

### 4. Business Process & Team Automation
Transform repetitive workflows into single commands. Save execution results in log files.
- Examples: standup-post, create-ticket, weekly-recap

### 5. Code Scaffolding & Templates
Generate boilerplate for specific codebase patterns. Combine skills with scripts when natural language isn't enough.
- Examples: new-migration, create-app

### 6. Code Quality & Review
Enforce team code quality standards. Include deterministic scripts for reliability.
- Examples: adversarial-review, code-style, testing-practices

### 7. CI/CD & Deployment
Handle code pulling, pushing, and deployment. May reference other skills for data.
- Examples: babysit-pr, deploy-service, cherry-pick-prod

### 8. Operations Runbooks
Guide through multi-tool debugging from phenomena (alerts, errors) to structured reports.
- Examples: service-debugging, oncall-runner

### 9. Infrastructure Maintenance
Daily maintenance with safety guardrails for destructive operations.
- Examples: resource-orphans, dependency-management

---

## Key Principles for Writing Skills

### 1. Don't State the Obvious
Claude already knows standard programming. Focus on what breaks its default assumptions — project-specific patterns, gotchas, and unconventional choices.

### 2. Build a Gotchas Section
The most information-dense part of any skill. Accumulate from Claude's actual failure points. Update continuously.

### 3. Use Progressive Disclosure
Skills are folders, not just markdown. Use the filesystem:
- `references/` — API docs, detailed schemas
- `assets/` — templates, output examples
- `scripts/` — automation scripts Claude orchestrates
Tell Claude what files exist; it reads them when needed.

### 4. Don't Over-Constrain
Provide necessary information but allow adaptation. Skills need flexibility for reuse across situations.

### 5. Description is Model-Facing
The `description` field in frontmatter tells Claude WHEN to activate, not WHAT the skill does. Write as if-then conditions:
- Bad: "A skill for code review"
- Good: "Use when completing tasks, implementing major features, or before merging to verify work meets requirements"

### 6. Consider Config Setup
Some skills need user context. Use `config.json` in the skill directory + `AskUserQuestion` for structured prompts.

### 7. Use Memory & Data Storage
Skills can persist data via text logs, JSON, or SQLite. Use `${CLAUDE_PLUGIN_DATA}` for stable storage that survives upgrades.

### 8. Provide Scripts, Not Instructions
Give Claude scripts and libraries to run. It should orchestrate (decide what to run), not reconstruct boilerplate.

### 9. On-Demand Hooks as Commands
Create slash commands that activate session-wide behavior:
- `/careful` — intercept dangerous commands
- `/freeze` — block edits outside scope

---

## Measuring Skill Usage

Arsyn includes a PreToolUse hook that logs every skill invocation to `~/.claude/arsyn-skill-usage.log`.

View usage:
```bash
cat ~/.claude/arsyn-skill-usage.log
```

Format: `timestamp username skill-name`

Use this to identify which skills are popular and which need improvement or better trigger descriptions.

---

## Creating Project-Specific Skills

To create a skill for your project:

1. **Identify the category** from the 9 above
2. **Create the skill folder** in your project's `.claude/skills/`
3. **Write SKILL.md** with proper frontmatter (name + model-facing description)
4. **Add a Gotchas section** from day one — even if empty, it signals the pattern
5. **Use progressive disclosure** — split heavy reference material into `references/`
6. **Test with real tasks** — does Claude invoke it when expected? Does it follow it correctly?
7. **Iterate** — update gotchas as Claude fails in new ways

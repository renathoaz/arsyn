# Changelog

## [2.0.0] - 2026-03-21

### Breaking Changes

- All skill directories renamed to gerund form (per Anthropic naming conventions)
- All command files renamed for consistency
- All `arsyn:<old-name>` cross-references updated to new names

### Skill Renames

| Old Name | New Name |
|----------|----------|
| brainstorming | ideating |
| writing-plans | planning |
| executing-plans | executing |
| subagent-driven-development | orchestrating |
| test-driven-development | tdd |
| systematic-debugging | debugging |
| writing-skills | skill-crafting |
| using-arsyn | bootstrapping |
| using-git-worktrees | isolating |
| requesting-code-review | requesting-review |
| receiving-code-review | handling-review |
| finishing-a-development-branch | finalizing |
| dispatching-parallel-agents | parallelizing |
| verification-before-completion | verifying |
| make-no-mistake | precision |

### Command Renames

| Old | New |
|-----|-----|
| /brainstorm | /ideate |
| /write-plan | /plan |
| /execute-plan | /execute |
| /ci-check | /ci |
| /create-pr | /pr |
| /respond-to-pr | /respond |

### Added

- **scaffolding** skill — Code scaffolding and template generation matched to codebase conventions
- **runbook** skill — Structured incident investigation from symptoms to root cause
- **Playground integration** in ideating skill — references the playground plugin for visual decisions
- **AskUserQuestion interview pattern** in ideating skill
- **Tasks-based coordination** in orchestrating skill
- **File-system-as-state pattern** in debugging skill
- Progressive disclosure via `references/` directories across all skills
- Mandatory Gotchas sections in every skill

### Changed

- All 17 existing skills fully rewritten with unique voice and improved structure
- Applied Thariq's skill authoring principles (gotchas-first, progressive disclosure, description-as-trigger)
- Applied Anthropic's official best practices (conciseness, degrees of freedom, evaluation-driven)
- Heavy content moved from SKILL.md to `references/` subdirectories
- Bootstrapping skill aggressively trimmed (~115 → ~60 lines) for lower per-session token cost
- All descriptions rewritten as trigger conditions (third-person, when-to-use format)
- Version bumped to 2.0.0 across all config files

## [1.0.0] - 2026-03-17

### Added

- Initial release of Arsyn.
- **guarding** skill: Guardrails against shortcuts, fabrication, and omission during implementation.
- **auditing** skill: Post-implementation integrity and quality audit.
- **make-no-mistake** skill: Maximum precision directive for every prompt.
- **Confidence tagging** in brainstorming and writing-plans skills.
- **Pre-flight checklist** in verification-before-completion skill.

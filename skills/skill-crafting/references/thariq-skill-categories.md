# Skill Categories

Nine categories of skills, from Thariq's taxonomy. Use as a mental model when deciding what kind of skill to create.

## 1. Library & API Reference

Document usage patterns for libraries and APIs. Reduces hallucination by providing accurate signatures, options, and edge cases.

**When to create:** Team uses a library where Claude frequently generates incorrect API calls, or where the API is too new / niche for training data.

**Example:** pptxgenjs skill with full API reference for slide generation.

## 2. Product Verification

Test and verify code using tools like Playwright, Selenium, or custom test harnesses. Claude drives the tool to validate behavior.

**When to create:** Manual QA steps that can be automated, or visual verification workflows.

**Example:** Playwright skill that navigates app flows and screenshots results.

## 3. Data Fetching & Analysis

Connect to data infrastructure (databases, APIs, dashboards) to retrieve and analyze data for decision-making.

**When to create:** Recurring data queries that inform development decisions.

**Example:** Skill that queries production metrics to validate performance changes.

## 4. Business Process & Team Automation

Automate repetitive workflows: PR triage, issue labeling, release notes, onboarding checklists.

**When to create:** Team spends >30 min/week on a repeatable process with clear rules.

**Example:** Skill that generates release notes from merged PRs since last tag.

## 5. Code Scaffolding & Templates

Generate boilerplate matched to existing codebase conventions. Detect patterns first, then generate consistent new code.

**When to create:** Team frequently creates similar modules/components with established patterns.

**Example:** arsyn:scaffolding — generates project scaffolds matched to conventions.

## 6. Code Quality & Review

Enforce standards through automated review: style, architecture patterns, security, accessibility.

**When to create:** Recurring review comments that follow clear rules.

**Example:** Skill that checks new API endpoints for authentication middleware.

## 7. CI/CD & Deployment

Handle deployment pipeline operations: build, test, deploy, rollback, environment management.

**When to create:** Deployment steps that are error-prone or require specific sequencing.

**Example:** Skill that manages blue-green deployments with health checks.

## 8. Runbooks

Map symptoms to structured investigation workflows. Guide from alert to root cause with evidence collection.

**When to create:** Incidents with patterns that repeat, where investigation steps are well-understood.

**Example:** arsyn:runbook — structured incident investigation from symptom to resolution.

## 9. Infrastructure Operations

Routine maintenance with guardrails: database migrations, certificate rotation, scaling operations.

**When to create:** Operations that require specific sequencing and safety checks.

**Example:** Skill that runs database migrations with rollback verification.

## Choosing a Category

Most skills fit one category cleanly. If a skill spans two, pick the primary purpose. If it spans three or more, it is probably too broad — split it.

Category choice affects structure:
- **Reference skills** (1, 3) — heavy on lookup tables, API signatures
- **Automation skills** (2, 4, 7, 9) — heavy on scripts, bash steps, guardrails
- **Process skills** (5, 6, 8) — heavy on decision trees, checklists

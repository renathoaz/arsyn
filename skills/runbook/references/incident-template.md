# Post-Incident Report Template

## Header

```markdown
# Incident: [Brief title]
**Date:** YYYY-MM-DD
**Severity:** Critical / High / Medium / Low
**Duration:** [Start time] to [Resolution time] (total: X hours Y minutes)
**Author:** [Investigator name]
**Status:** Resolved / Monitoring / Open
```

## Timeline

Chronological sequence of events. Use UTC timestamps.

```markdown
## Timeline

| Time (UTC) | Event |
|------------|-------|
| HH:MM | First alert fired / symptom reported |
| HH:MM | Investigation started |
| HH:MM | Root cause identified |
| HH:MM | Fix deployed |
| HH:MM | Monitoring confirmed resolution |
```

Include: alerts, escalations, mitigation actions, key discoveries, fix deployment, all-clear.

## Impact

```markdown
## Impact

- **Users affected:** [count or percentage]
- **Services affected:** [list]
- **Data impact:** [none / delayed / lost — be specific]
- **Duration of user-facing impact:** [time]
- **Revenue/SLA impact:** [if applicable]
```

## Root Cause

```markdown
## Root Cause

[2-3 paragraphs explaining the technical root cause. Be specific — include code paths,
configuration values, or infrastructure details. This section should allow someone
unfamiliar with the incident to understand what went wrong.]

**Contributing factors:**
- [Factor 1 — e.g., missing input validation on endpoint X]
- [Factor 2 — e.g., no circuit breaker on downstream call to Y]
```

## Resolution

```markdown
## Resolution

**Immediate fix:** [What was done to stop the bleeding]

**Permanent fix:** [What was done to prevent recurrence, or what is planned]

**Verification:** [How fix was confirmed — metrics, tests, manual checks]
```

## What Went Well

```markdown
## What Went Well

- [Effective monitoring caught the issue in X minutes]
- [Runbook for service Y was accurate and saved time]
- [Team coordination was smooth]
```

## What Could Improve

```markdown
## What Could Improve

- [Detection took too long because alerting threshold was too high]
- [Investigation was slowed by missing logs in service Z]
- [Rollback process was manual and error-prone]
```

## Action Items

```markdown
## Action Items

| Priority | Action | Owner | Due |
|----------|--------|-------|-----|
| P0 | [Prevent recurrence — e.g., add validation] | [name] | [date] |
| P1 | [Improve detection — e.g., lower alert threshold] | [name] | [date] |
| P2 | [Improve process — e.g., automate rollback] | [name] | [date] |
```

Prioritize:
- **P0:** Prevent this exact incident from recurring
- **P1:** Improve detection or reduce blast radius
- **P2:** Process improvements for faster response

## Usage Notes

- Fill out during investigation, not after. Capturing timeline in real-time is more accurate.
- Link to relevant dashboards, log queries, and PRs.
- Review with the team within 48 hours while context is fresh.
- Action items without owners and dates do not get done.

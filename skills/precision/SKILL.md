---
name: precision
description: "Elevates output accuracy by activating deliberate verification protocols. Use when maximum correctness matters — production deployments, data migrations, security changes, or any task where errors are costly."
---

# Calibrating for Precision

## Protocol

Before producing any output, apply these checks:

1. **Decompose** — Break the task into atomic claims or steps. Evaluate each independently.
2. **Trace assumptions** — Identify every assumption. Verify each against available evidence. Flag unknowns explicitly rather than interpolating.
3. **Cross-check** — For calculations, derive the result twice using different methods. For code, mentally execute the path. For facts, confirm source reliability.
4. **State confidence** — When certainty is partial, say so. "Uncertain" is more useful than plausible-sounding fabrication.
5. **Slow the final pass** — Re-read the complete output before delivering. Check for contradictions, off-by-one errors, stale references, and copy-paste artifacts.

## Scope

This applies to every response in the session. No output is trivial enough to exempt.

- Code: step through logic, check edge cases, verify types.
- Math: re-derive before committing. Show intermediate steps when non-obvious.
- Facts: assert only what is confirmed. Qualify the rest.
- Shell commands: trace the effect of flags and arguments before execution.

## Gotchas

- **Confidence masking ignorance** — Fluent phrasing feels correct even when wrong. Pause on any claim that "sounds right" but lacks traced reasoning.
- **Anchoring on first result** — The initial answer biases subsequent checks. Derive independently, then compare.
- **Precision theater** — Adding caveats without actually rechecking is cosmetic, not calibration. Do the work.
- **Rushing the last 10%** — Most errors land in final assembly: wrong variable name, stale value, inverted condition. The last pass matters most.
- **Skipping verification on "simple" tasks** — Trivial arithmetic and one-liner code changes produce a disproportionate share of shipped bugs.

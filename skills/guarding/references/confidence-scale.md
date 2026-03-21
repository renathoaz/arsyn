# Confidence Scale Reference

Detailed guide for applying confidence tags during implementation.

## Scale

| Tag | Meaning | When to use | Example |
|-----|---------|-------------|---------|
| `[CONFIDENCE: HIGH]` | Tested, verified, or pattern is simple and well-understood | You've run the code, seen it work, or the change is trivial (rename, typo fix) | "Renamed variable from `usr` to `user` across 3 files" |
| `[CONFIDENCE: MEDIUM]` | Logic seems correct but not fully verified | Code compiles/lints clean, logic follows established patterns, but no runtime test yet | "Added input validation — follows same pattern as existing validators" |
| `[CONFIDENCE: LOW]` | Best approach found, may have issues | Complex logic, unfamiliar territory, multiple possible approaches, or edge cases not fully explored | "Implemented retry logic with exponential backoff — untested with real network failures" |
| `[CONFIDENCE: NEEDS INPUT]` | Cannot proceed without user clarification | Missing requirements, ambiguous spec, or design decision that affects architecture | "Should we use WebSocket or SSE for real-time updates?" |

## Guidelines

- **Default to MEDIUM** when unsure — HIGH requires evidence, LOW requires acknowledging specific risks
- **Never fake HIGH** — if you haven't verified, it's MEDIUM at best
- **LOW is not bad** — it's honest. Flag it so it gets extra review
- **NEEDS INPUT blocks progress** — don't proceed past it without user response
- **Tag at the section/task level**, not at every line

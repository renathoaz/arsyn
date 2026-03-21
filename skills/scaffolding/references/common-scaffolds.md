# Common Scaffolds

Reference patterns for frequently scaffolded structures. Always adapt to the target codebase's actual conventions — these are starting points, not prescriptions.

## REST API Endpoint Module

```
modules/resource-name/
  resource-name.controller.ts   # Route handlers
  resource-name.service.ts      # Business logic
  resource-name.repository.ts   # Data access (if applicable)
  resource-name.types.ts        # Request/response types
  resource-name.validation.ts   # Input validation schemas
  resource-name.test.ts         # Integration tests
  index.ts                      # Barrel export
```

Key checks:
- Auth middleware registration matches existing endpoints
- Validation schema covers all input fields
- Error responses follow project error format
- Route prefix matches naming convention (plural vs singular)

## React / UI Component

```
components/ComponentName/
  ComponentName.tsx             # Component implementation
  ComponentName.test.tsx        # Tests
  ComponentName.styles.ts       # Styles (CSS modules, styled-components, etc.)
  ComponentName.stories.tsx     # Storybook (if project uses it)
  index.ts                      # Re-export
```

Key checks:
- Props interface exported for consumer use
- Default props / required vs optional matches team pattern
- Accessibility attributes (aria-*, role) if interactive
- Test renders without errors as baseline

## CLI Command Module

```
commands/command-name/
  command-name.ts               # Command definition + handler
  command-name.test.ts          # Tests
  index.ts                      # Export
```

Key checks:
- Command registered in parent command registry
- Help text and usage examples included
- Exit codes follow project convention (0 success, 1 error)
- Flags/options use project's argument parsing library

## Database Model / Migration

```
models/resource-name.ts         # Model definition (ORM schema)
migrations/YYYYMMDDHHMMSS-create-resource-name.ts  # Migration
seeds/resource-name.seed.ts     # Test data (if project uses seeds)
```

Key checks:
- Migration is reversible (has down/rollback)
- Column types match project conventions (e.g., UUID vs auto-increment)
- Indexes on foreign keys and frequently queried fields
- Timestamps (created_at, updated_at) if convention requires

## Background Job / Worker

```
jobs/job-name/
  job-name.worker.ts            # Job handler
  job-name.types.ts             # Payload types
  job-name.test.ts              # Tests (with mocked queue)
  index.ts                      # Export + registration
```

Key checks:
- Idempotent handler (safe to retry)
- Error handling with dead-letter / retry policy
- Logging with correlation ID
- Registered in job queue configuration

## Verification Checklist (All Scaffolds)

After generating any scaffold:

1. All files follow project naming convention
2. Imports use project path aliases / patterns
3. Barrel exports include new module
4. `lint` passes
5. `typecheck` passes
6. Tests run (even if just smoke tests)
7. No placeholder TODOs left in committed code (replace with real implementations or remove)

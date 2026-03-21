# Setup Commands by Ecosystem

Auto-detect the project type from build files in the worktree root and run the appropriate commands.

## Dependency Installation

| Build File | Command |
|------------|---------|
| `package.json` | `npm install` (or `yarn install` / `pnpm install` if lockfile indicates) |
| `Cargo.toml` | `cargo build` |
| `requirements.txt` | `pip install -r requirements.txt` |
| `pyproject.toml` | `poetry install` or `pip install -e .` |
| `go.mod` | `go mod download` |
| `Gemfile` | `bundle install` |
| `build.gradle` / `build.gradle.kts` | `./gradlew build` |
| `pom.xml` | `mvn install -DskipTests` |

If multiple build files exist (e.g., monorepo), install for each detected ecosystem.

If no recognized build file is found, skip dependency installation entirely.

## Baseline Test Commands

| Build File | Test Command |
|------------|-------------|
| `package.json` | `npm test` |
| `Cargo.toml` | `cargo test` |
| `requirements.txt` / `pyproject.toml` | `pytest` |
| `go.mod` | `go test ./...` |
| `Gemfile` | `bundle exec rspec` |
| `build.gradle` / `build.gradle.kts` | `./gradlew test` |
| `pom.xml` | `mvn test` |

Always check for a project-specific test script in `package.json` scripts, `Makefile`, or CI config before falling back to defaults.

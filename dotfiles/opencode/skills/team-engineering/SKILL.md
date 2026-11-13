---
name: Team Engineering Practices
description: Apply the team's code quality, Git, testing, and review conventions.
---

## Before editing

1. Read `AGENTS.md` when present.
2. Inspect `git status --short` before modifying files.
3. Never discard, reset, or overwrite existing user changes.
4. State blockers and meaningful tradeoffs concisely.

## Git workflow

1. Do not create branches or worktrees unless the user asks.
2. Do not commit unless explicitly asked.
3. Never force-push, use `git reset --hard`, or use broad destructive deletion.
4. Keep unrelated changes out of the implementation and final summary.

## Code approach

1. Follow existing patterns before introducing new abstractions.
2. Keep functions focused and type hints explicit.
3. Do not add dependencies without explaining why.

Naming and branch conventions live in the `naming-conventions` skill; tool
choices live in the `tool-choice` skill.

## Validation

Run the smallest relevant checks first:

```sh
uv run ruff check <changed paths>
uv run ruff format --check <changed paths>
uv run mypy backend/src
```

Run relevant pytest tests when the required PostgreSQL test database is
available. If a check cannot run, report the exact blocker.

## Final response

Lead with the result. List changed files, validation run, and blockers.
Do not claim tests passed when they were not run or were unavailable.

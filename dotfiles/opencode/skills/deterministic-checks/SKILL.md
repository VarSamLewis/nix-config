---
name: Deterministic Checks
description: When writing or reviewing SKILL.md, AGENTS.md, or prompt rules, find rules that can be enforced mechanically and propose converting them to linters, formatters, hooks, or CI.
---

Use this skill when creating or editing a `SKILL.md`, `AGENTS.md`, or any
instruction text that tells a model what to do, and when the user asks whether
a rule can be automated.

## Principle

Instructions an LLM must remember and obey are a runtime cost with a failure
rate. Anything checkable by a program should be a program, not prose. Prose
rules should remain only for judgment calls: tradeoffs, review taste, "ask
before destructive actions".

## Method

For each rule in the instructions, classify it:

1. **Mechanical** — decided by syntax or structure alone. Convert to a check.
2. **Judgment** — requires context or intent. Keep as prose.
3. **Mixed** — the mechanical part becomes a check; the prose keeps only the judgment part.

When a rule is mechanical, propose the concrete check (see mapping below),
state where it lives (formatter config, linter config, pre-commit hook, CI
step, or a small repo script), and note that the prose rule can then be
deleted or shortened to a pointer.

## Common mappings

| Prose rule | Deterministic replacement |
| --- | --- |
| "Put imports at the top" | ruff `PLC0415` / isort rules |
| "Follow naming conventions" | ruff pep8-naming (`N` rules) |
| "Format consistently" | `ruff format`, `nix fmt`, Biome — delete the prose entirely |
| "Sort keys / imports" | formatter or linter sort rules |
| "No dead code / unused vars" | ruff `F401`/`F841`, `tsc --noUnusedLocals` |
| "Types must be explicit" | `mypy`/`tsc` strictness settings |
| "Commit messages follow X" | commitlint in pre-commit/CI |
| "Run tests before merge" | required CI job |
| "Do not commit large files / secrets" | `.gitignore` + pre-commit (gitleaks, filesize) |
| "Branch names follow feature/..." | branch-name check hook |
| "Keep files kebab-case" | tiny CI script over `git ls-files` |

## What stays prose

- Approval gates ("ask before committing", "confirm before destructive ops").
- Prioritization and tradeoff guidance.
- Repo-specific reasoning ("why this architecture").

## Output

When applying this skill, end with a short list: rule → proposed check → where
it should be configured. Do not add the checks without the user's approval; and
after they land, offer to remove the corresponding prose from the skill or
`AGENTS.md` so both stay in sync.

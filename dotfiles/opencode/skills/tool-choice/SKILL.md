---
name: Default Tool Choice
description: Select default tooling (Python, JS/TS, Nix) when a project does not already fix its stack.
---

Use this skill when starting a new project, adding tooling to one without
existing choices, or when the user asks "what should we use for X". It does not
apply where the repository already pins a stack.

## Rule

Unless the user explicitly names a different tool, use the defaults below. If
the user names a different tool, their choice wins for that task and no other
tool is substituted.

## Python

1. Project and dependency management: `uv` (never pip, poetry, or pip-tools for new projects).
2. Web framework: FastAPI.
3. Formatting: `ruff format` (never black).
4. Linting: `ruff check` (never flake8, isort, pylint).
5. Type checking: `mypy` (never pyright for new projects).
6. Tests: pytest, run through `uv run pytest`.
7. Scripts: single-file scripts use PEP 723 inline metadata with `uv run`.

## JavaScript / TypeScript

1. Package manager: `pnpm` (never npm or yarn for new projects).
2. Runtime: Node.js; prefer TypeScript for new code.
3. Lint/format: Biome for new projects; ESLint+Prettier only where already configured.
4. Tests: vitest (never jest for new projects).

## Nix

1. Projects: flakes by default, with a `devShells` output for dev environments.
2. System config: follow the conventions of the existing repository (NixOS
   modules under `hosts/` and `system/`, Home Manager under `home/`).
3. Formatting: `nix fmt` / nixfmt.
4. Prefer standard `nixpkgs` options over custom wrappers when an option exists.

## Order of precedence

1. User's explicit instruction.
2. The repository's existing, committed configuration.
3. These defaults.

Never silently install or configure a tool that conflicts with an existing
committed choice; report the conflict and ask.

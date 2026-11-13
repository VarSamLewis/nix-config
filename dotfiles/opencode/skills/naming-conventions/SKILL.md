---
name: Naming Conventions
description: Apply naming conventions for Python code, files and directories, git branches, Nix options, and config keys.
---

Apply these when creating or renaming files, symbols, branches, or
configuration keys. They also serve as review criteria.

## Python

1. `snake_case` for modules, functions, variables, and parameters.
2. `PascalCase` for classes and type aliases; `SCREAMING_SNAKE_CASE` for constants.
3. Private module members use a single leading underscore; avoid `__double_leading` mangling unless required for a mixin or framework.
4. Booleans read as predicates: `is_active`, `has_permission`, `can_retry`.
5. Do not shadow builtins (`type`, `id`, `format`, `input`, `list`, `dict`).
6. Async functions keep the same naming rules; the `async` keyword carries the meaning, no `async_` prefix.

## Files and directories

1. Project docs, skills, scripts, and non-Python files: `kebab-case`, lowercase (`release-policy.md`, `check-migrations.ts`).
2. Python modules: `snake_case` because they are import targets.
3. Nix files in module directories: `kebab-case.nix` or `snake_case.nix` — match the surrounding repository; do not mix styles within one directory.
4. No spaces or uppercase in directory names.

## Git

1. Branches: `feature/<short-kebab-description>`, also `fix/`, `chore/` prefixes.
2. Commit subjects: imperative, lowercase start, no trailing period ("add retry logic", not "Added retry logic.").

## Nix

1. Module option declarations: `camelCase` (`services.opencode.enable`), as required by the module system.
2. `let`/`in` bindings and function arguments: `camelCase` (`mkIf`, `extraConfig`).
3. Attribute sets that hold multiple related values: plural names (`themeFiles`, `enableOptions`).
4. Derivation and package names in `pkgs` overrides: lowercase kebab-case.

## Environment variables and config keys

1. Environment variables: `SCREAMING_SNAKE_CASE` with the tool's prefix (`OPENCODE_LOG_LEVEL`).
2. JSON/JSONC keys: `camelCase` unless an external schema dictates otherwise.
3. One convention per file; if a file already uses a different style, follow the file, not this skill.

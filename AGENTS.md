# AGENTS.md

## Project
This repository contains a personal Emacs configuration and setup scripts for linking its files into a user's home directory.
Stack: Emacs Lisp and POSIX shell.

## Starting a session
Use Git history and issues or instructions provided for the current task; this repository has no checked-in task tracker.

## Commands
- Setup: `make setup-emacs-config`
- Dev server: not applicable (Emacs configuration)
- Tests: `make check` (shell syntax checks)
- Types: not applicable
- Lint: not configured
- **Full verification: `make check`**

## Definition of Done
- `make check` passes.
- The requested setup behavior is verified for the relevant platform.
- Changes are committed when requested.

## Hard constraints (MUST / MUST NOT)
- MUST keep `setup-emacs-link` a no-op on non-macOS systems, because its purpose is preparing macOS Emacs command links.
- MUST NOT replace existing files in `~/.local/bin` when creating Emacs command links, to preserve user-managed commands.

## Work rules
- Keep changes scoped to the requested configuration or setup behavior.
- Run `make check` after changing setup scripts.

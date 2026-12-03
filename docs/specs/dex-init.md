# Spec: dex-init

## Goal

Calling `/dex-init` in a repo produces a short, accurate `AGENTS.md`, so general habits are no longer copied by hand into every project.

## Expected behavior

1. Reads the repo first (README, manifest files, folder layout, existing agent files, git log) and does not ask what it can find there.
2. Asks only what it cannot find, one question at a time, each with a recommended answer, at most 5.
3. Shows the draft and waits for "go" before writing.
4. The draft `AGENTS.md` has: project summary, stack, run and test commands, project-only rules, things not to touch. It stays under about 60 lines.
5. General habits already in `dex-flow` are not repeated.
6. A command is listed as working only if it was run. Otherwise it is marked "not verified".
7. Also creates `CLAUDE.md` (a pointer to `AGENTS.md`) and `docs/devlog.md`, if missing.
8. If `AGENTS.md` or `CLAUDE.md` already exists, it proposes changes as a diff and never overwrites.
9. Commits nothing.

## Trade-off

Because the draft does not repeat `dex-flow`, tools without that skill (such as Codex or Cursor here) will not get those habits from `AGENTS.md`.

## Out of scope

Rewriting existing repos' rules in bulk, scaffolding code, installing test frameworks, and tools other than Claude Code and Antigravity.

## Tasks

- [x] Write `skills/dex-init/SKILL.md` (manual invocation only)
- [x] Add it to `README.md`, including the install script
- [x] Link it into Claude Code and Antigravity
- [x] Run the check from `AGENTS.md`
- [ ] Try it on a repo that has no `AGENTS.md`

# Spec: dex-init

## Goal

Calling `/dex-init` in a repo produces a comprehensive, accurate `AGENTS.md` in the same format as the owner's hand-written ones, so it no longer has to be written by hand.

## Expected behavior

1. Reads the repo first (README, manifest files, folder layout, existing agent files, git log) and does not ask what it can find there.
2. Asks only what it cannot find, one question at a time, each with a recommended answer, at most 5.
3. Shows the draft and waits for "go" before writing.
4. The draft fills `skills/dex-init/template.md`: project paragraph, commands, model rules M1-M3, workflow rules W1-W10, git rules G1-G11 and detailed project rules. No length limit.
5. Every template rule is kept and made specific to the repo, even where `dex-flow` says the same.
6. A command is listed as working only if it was run. Otherwise it is marked "not verified".
7. Also creates `CLAUDE.md` (a pointer to `AGENTS.md`) and `docs/devlog.md`, if missing.
8. If `AGENTS.md` or `CLAUDE.md` already exists, it proposes changes as a diff and never overwrites.
9. Commits nothing.
10. For GitHub repos, proposes short issue forms, a pull request template and a contributing guide from `skills/dex-init/github/`, and asks who creates the missing labels.
11. Keeps agent files local: ignored outside `.gitignore` and never committed.
12. Installs `hooks/post-checkout` so new worktrees receive the local files, without overwriting, and offers a one-time sync for existing worktrees.

## Changed after first use

The first version kept the file under about 60 lines and left general habits to `dex-flow`. In real use the output had no model, workflow or git rules, so it did not match the owner's format. The trade now is a longer file that works in tools without skills.

## Out of scope

Rewriting existing repos' rules in bulk, scaffolding code, installing test frameworks, and tools other than Claude Code and Antigravity.

## Tasks

- [x] Write `skills/dex-init/SKILL.md` (manual invocation only)
- [x] Add it to `README.md`, including the install script
- [x] Link it into Claude Code and Antigravity
- [x] Run the check from `AGENTS.md`
- [ ] Try it on a repo that has no `AGENTS.md`

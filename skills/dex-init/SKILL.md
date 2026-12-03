---
name: dex-init
description: Dexter's repo setup that drafts a short AGENTS.md, CLAUDE.md pointer and devlog. Use only when the user asks for dex-init by name.
disable-model-invocation: true
---

# dex-init

Set up agent instructions for the current repo. Commit nothing.

## 1. Read first

Look at the README, manifest and build files, folder layout, CI config, existing agent files (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `.agents/`, `.cursor/`) and recent git log. Never ask what you can find here. Do not open secret files such as `.env`.

## 2. Ask what is missing

One question at a time, each with your recommended answer, at most 5. Typical gaps: what the project is for, what is out of scope, what must not be touched, how the user tests it by hand. Skip questions the repo already answers.

## 3. Draft, then wait

Show the full draft, or a diff for any instruction file that already exists, and wait for "go". Keep `AGENTS.md` under about 60 lines:

- **Project:** one paragraph, plus the stack.
- **Commands:** install, run, test and lint. Run only test and lint, if they are local and safe, and report the result. Mark every command you did not run "not verified". Never install, start a server, deploy, publish or run migrations to verify one.
- **Project rules:** only constraints specific to this repo, each one something an agent could get wrong.
- **Do not touch:** generated, vendored or sensitive paths.
- **Pointers:** links to existing plan, design and devlog files. Link, do not copy.

Leave out general working habits. Those live in `dex-flow`.

## 4. Write

After "go":

- `AGENTS.md` with the approved draft.
- `CLAUDE.md` containing only: `Read and follow [AGENTS.md](AGENTS.md). It is the single source of rules for this repo.`
- `docs/devlog.md`, only if missing, with a first entry: date, model, what was set up, next step.

Never overwrite an existing `AGENTS.md` or `CLAUDE.md`: apply only the approved diff. If a devlog exists, add the new entry at the top and leave older entries alone.

## 5. Report

List the files created or changed, the commands run with their results, and what is still unverified.

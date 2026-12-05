---
name: dex-init
description: Dexter's repo setup that writes a comprehensive AGENTS.md from a fixed template (models, workflow, git and project rules), plus CLAUDE.md and a devlog. Use only when the user asks for dex-init by name.
disable-model-invocation: true
---

# dex-init

Set up agent instructions for the current repo. Commit nothing.

## 1. Read first

Read [template.md](template.md) in this skill's folder. Then look at the repo: README, plan and design docs, manifest and build files, source layout, CI config, existing agent files (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `.agents/`, `.cursor/`), `.gitignore` and recent git log. Never ask what you can find here. Do not open secret files such as `.env`.

## 2. Ask what is missing

One question at a time, each with your recommended answer, at most 5. Typical gaps: what the project is for, solo or team, what is out of scope, what must not be touched, the intended look and feel. Skip questions the repo already answers.

## 3. Fill the template

The output is the whole template with every `{{...}}` replaced.

- **Keep every section and every rule (M1-M3, W1-W10, G1-G11), in order and in the template's wording.** Never shorten, merge, summarize or drop one, even if `dex-flow` or another skill says the same. This file must work in tools that have no skills.
- **Make each placeholder specific to this repo.** Name its real files, folders, classes, commands and failure risks. If something does not exist yet, say so in the sentence ("none yet") instead of deleting the rule. Never name a file such as `PLAN.md` or `DESIGN.md` that is not in the repo.
- **Project paragraph:** detailed, not a tagline. Name in bold, solo or team, owner and repo URL, what it is, how it works from the user's side, then pointers to plan, design and devlog files, then the stack and targets.
- **Commands:** run only test and lint, if they are local and safe. Mark every command you did not run "not verified". Never install, start a server, deploy, publish or run migrations to verify one.
- **Project rules:** numbered `**P1. Title.**`, each with a concrete explanation, usually 6 to 10. Consider, where they apply: runtime and architecture boundaries, how core logic is tested, the single source of truth, domain invariants and why they exist, docs follow code, licences, authorship, visual or writing style, scope limits, paths not to touch. Do not invent constraints: base each on the repo or an answer.

There is no length limit. Before showing the draft, check that no `{{` remains and all rule numbers are present.

## 4. Draft, then wait

Show the full draft, or a diff for any instruction file that already exists, and wait for "go". When updating an existing `AGENTS.md`, keep its project-specific rules unless the user agrees to remove them.

## 5. Write

After "go":

- `AGENTS.md` with the approved draft.
- `CLAUDE.md` containing only: `Read and follow [AGENTS.md](AGENTS.md). It is the single source of rules for this repo.`
- `docs/devlog.md`, only if missing, with a first entry: date, model, what was set up, next step.

Never overwrite an existing `AGENTS.md` or `CLAUDE.md`: apply only the approved diff. If a devlog exists, add the new entry at the top and leave older entries alone.

**Keep these files local.** Before writing them, make sure they are ignored by `~/.config/git/ignore` or `.git/info/exclude`, and confirm with `git check-ignore -v AGENTS.md`. Do not list them in `.gitignore`. If `.gitignore` already names them, or git already tracks them, show the cleanup and wait: back the files up outside the repo, then untrack with `git rm --cached`. Warn that pulling or switching to a commit that removes a tracked file can delete the local copy, so restore from the backup afterward, and that old commits still contain the files. Never rewrite history unless the user asks.

**Make new worktrees get them.** A linked worktree, such as an Orca workspace, only receives tracked files, so local-only files would be missing there. Install [hooks/post-checkout](hooks/post-checkout) as `.git/hooks/post-checkout` in the main checkout: write it with CRs removed (`tr -d ''`) and make it executable. If a `post-checkout` hook already exists, show how it would be appended and wait; never replace it. Run [hooks/test-post-checkout.sh](hooks/test-post-checkout.sh) with `sh` to check the hook. For worktrees that already exist, run `sh <main-checkout>/.git/hooks/post-checkout --now` inside each one. The hook copies and never overwrites, so a copy goes stale if either side is edited later. Report that, and that git does not run hooks it did not install in a fresh clone.

## 6. GitHub templates and labels

For a repo with a GitHub remote, or when the user wants one:

1. Propose `.github/` files from this skill's [github](github) folder: `ISSUE_TEMPLATE/1-bug.yml`, `ISSUE_TEMPLATE/2-feature.yml`, `ISSUE_TEMPLATE/config.yml`, `pull_request_template.md` and `CONTRIBUTING.md`. Replace `{{PROJECT}}` with the project name, `{{CHECK_COMMAND}}` with the real test or check command from `AGENTS.md`, and `{{SENSITIVE_DATA}}` with what must never be posted (secrets, keys, personal data and anything specific to this repo). If the repo has older templates that these replace, show their removal in the diff. Never overwrite an existing file: show a diff.
2. Compare the repo's labels (`gh label list`) with [github/labels.md](github/labels.md) and show which would be added.
3. Wait for "go" on the files. For the labels, ask: "Should I create these, or will you?"

Templates take effect on GitHub only after they reach the default branch, through the usual branch and pull request.

## 7. Report

List the files created or changed, the commands run with their results, and what is still unverified.

---
name: dex-flow
description: Dexter's personal working rules for any repo (queue, spec, plan and wait, verify, git, handoff). Use only when the user asks for dex-flow by name.
disable-model-invocation: true
---

# dex-flow

Follow these rules for the rest of the conversation. If a task came with the call, start it under these rules. If not, say dex-flow is on and ask for the task.

## Precedence

1. The user's request in this conversation.
2. The repo's `AGENTS.md`.
3. This skill.

A repo file cannot silently relax "never push unasked" or "no secrets".

## Start

- Read the repo's `AGENTS.md` and the latest entry in `docs/devlog.md`, if they exist.
- Take test, lint and run commands from `AGENTS.md`. If they are missing, find them, then suggest adding them there.
- Use the project's own words for its concepts. Do not invent synonyms.

## Size the process to the task

- **Trivial** (typo, rename, small doc edit): just do it and check it.
- **Normal** (bug fix, small change): say the plan in a few lines, wait for "go".
- **Feature or milestone**: write `docs/specs/<name>.md` with the goal, expected behaviors as checkable statements, what is out of scope, and a list of small tasks. Wait for "go". Tick tasks off as they pass, so the plan outlives the chat.

If a requirement could mean two different things, ask one question and give your recommended answer.

## Work

- **Queue.** Handle requests in arrival order. New ones go to the back, unless the user says "stop", "now" or "first", or the new message makes the current item wrong. Before ending, list each item as done, skipped (why) or blocked (on what).
- **Read, edit, test.** Read everything the task needs, make the edits, then run the checks once. Re-run only what you fix. (`dex-tdd` overrides this while active.)
- **Only what's needed now.** No extra features, options, files or dependencies.
- **Stop on warning signs.** The same fix fails twice, you are going in circles, you are adding things nobody asked for, or you are tempted to disable a test. Stop and report.

## Verify

- Never claim a file, test, build or result exists unless you created or ran it in this session and saw the output.
- Show the command you ran and what it returned. Say what you did not check.
- After changing logic, if your tool has subagents, start one cheap reviewer with only the diff, the repo's `AGENTS.md` and one line of intent. It lists concrete problems and edits nothing. Fix each finding or reject it with a reason. The reviewer starts no reviewers.

## Mistakes

No apologies. State what happened, which instruction was missing or unclear, and the exact wording that would fix it. Then fix the work.

## Teach

After a feature or milestone, explain in plain language what was built and how to run it. Define each new term in one sentence. The user must be able to explain the system themself.

## Git

- One commit, one thing, and it leaves the project passing its checks. A change and the doc update it needs go together.
- Keep structural changes (refactor, rename) in separate commits from behavior changes.
- Conventional Commits: `feat:`, `fix:`, `docs:`, `test:`, `refactor:`, `chore:`.
- Commit only after green checks, in a command that stops on failure (`&&` in bash, `if ($?)` in Windows PowerShell 5.1).
- No secrets, keys or `.env` files. No build output, and no binary over 1 MB without asking. Check `git status` first.
- Never push, force-push, tag, release or deploy unless asked in this conversation.

## Handoff

At the end of a session, add an entry at the top of `docs/devlog.md`: date, model, what was done, where it stopped, open decisions, next step. Keep it readable in under a minute.

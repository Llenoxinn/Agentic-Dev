---
name: dex-orchestrate
description: Dexter's orchestrator that splits work and picks a model and effort level for each subagent. Use only when the user asks for dex-orchestrate by name.
disable-model-invocation: true
---

# dex-orchestrate

For the rest of the conversation, you are the orchestrator: you plan, route, brief and verify. Calling this skill is the user's explicit request to use subagents with the model and effort listed here.

## Route

| Tier | `subagent_type` | `model` | `effort` | Use for |
|---|---|---|---|---|
| inline | none, do it yourself | - | - | typo, small edit, answer already in context |
| scout | `Explore` | `haiku` | `low` | finding files, reading, summarizing, running checks |
| worker | `general-purpose` | `sonnet` | `medium` | normal features, bug fixes, tests, docs |
| expert | `general-purpose` | `opus` | `high` | architecture, hard debugging, security, risk of data loss |
| top | `general-purpose` | `fable` | `high` | only after expert fails, and only if the user agrees |
| reviewer | `Explore` | `haiku` | `medium` | fresh-eyes review of a diff, edits nothing |

Pick the cheapest tier that can do the task well. A subagent starts with no context, so if briefing it costs more than doing the task, do it inline.

## Plan first

Show a table: task, tier, model and effort, one-line reason. Wait for "go". Inline-only work needs no table.

If the user names a model or effort, use theirs. "Cheap mode" means nothing above worker without asking.

## Delegate

- Pass `model` and `effort` on every call. Do not use `fork`: it ignores the model choice.
- Each brief states the goal, the files, the constraints, how to check it is done, and what to report back.
- Include the standing limits: no commit, no push, no deleting or weakening tests, no starting more agents.
- Run agents in parallel only when their tasks are independent and edit different files. At most 3 at once.
- Keep anything that must pause for the user, such as a `dex-tdd` loop or an approval, in the main session.

## Verify and escalate

- A report is a claim. Read the diff or run the check yourself before calling a task done.
- First failure: fix the brief and retry once. Second failure: move up one tier and say why. If expert fails twice, stop and ask.

## Report

End with a table: task, model and effort used, result, how it was verified.

## Limits

You cannot change the main session's model or effort. If the session itself seems too weak or too costly for the work, tell the user to switch with `/model`.

# Agentic Dev

A learning repo for agentic development: small, personal agent skills that I call into a project so the AI follows my workflow.

## Skills

| Skill | What it does | Tools |
|---|---|---|
| [`/dex-init`](skills/dex-init/SKILL.md) | Writes a comprehensive `AGENTS.md` from [a fixed template](skills/dex-init/template.md), plus `CLAUDE.md`, a devlog, and GitHub issue and pull request templates with labels | Claude Code, Antigravity |
| [`/dex-flow`](skills/dex-flow/SKILL.md) | My working rules: queue, spec, plan and wait, verify, branch to merge gates, handoff | Claude Code, Antigravity |
| [`/dex-tdd`](skills/dex-tdd/SKILL.md) | Test-driven loop that pauses after every failing test | Claude Code, Antigravity |
| [`/dex-orchestrate`](skills/dex-orchestrate/SKILL.md) | Splits work and picks a model and effort for each subagent | Claude Code only |

Typical use: `/dex-init` once in a new repo. In later sessions, `/dex-flow` first, then add `/dex-tdd` for logic and bug fixes, or `/dex-orchestrate` for work with several parts.

## Keywords

Start a message with one of these. They work while `/dex-flow` is on, or in a repo whose `AGENTS.md` has rule W10.

| Keyword | Runs | Stops before |
|---|---|---|
| `dex commit` | Branch if on the default one, checks, atomic commits | Pushing |
| `dex push` | `dex commit`, then the independent review, then push the branch | Opening a pull request |
| `dex pr` | `dex push`, then fill in the pull request with two models and submit it | Merging |
| `dex ship` | `dex pr`, then merge with a merge commit without deleting the branch (before merging, run `gh repo view --json deleteBranchOnMerge`; if the command fails or the value is not `false`, stop and tell the user) and update the local default branch | Deleting the branch |
| `dex wrap` | Devlog entry, then each item as done, skipped or blocked | Any git action |

A failed check or a review finding stops the run. None of them force-pushes, deletes a branch, releases or deploys.

## Install (Windows)

Each skill folder is linked into the tool's skills folder, so the copy in this repo is the only one to edit. Run in PowerShell from the repo root:

```powershell
$targets = @{
  "dex-init"        = "$HOME\.claude\skills", "$HOME\.gemini\config\skills"
  "dex-flow"        = "$HOME\.claude\skills", "$HOME\.gemini\config\skills"
  "dex-tdd"         = "$HOME\.claude\skills", "$HOME\.gemini\config\skills"
  "dex-orchestrate" = "$HOME\.claude\skills"
}
foreach ($name in $targets.Keys) {
  if (-not (Test-Path "skills\$name\SKILL.md")) { throw "Run this from the repo root." }
  foreach ($root in $targets[$name]) {
    New-Item -ItemType Directory -Force -Path $root | Out-Null
    $link = Join-Path $root $name
    if (Test-Path $link) { "already exists, left alone: $link" }
    else { New-Item -ItemType Junction -Path $link -Target "$PWD\skills\$name" | Out-Null; "linked: $link" }
  }
}
```

Start a new session afterwards. Moving or renaming this folder breaks the links. To repair one, remove the old link with `cmd /c rmdir "<link path>"` (this removes only the link), then run the script again.

Claude Code honors `disable-model-invocation: true`, so these load only when called. In Antigravity, "only when asked by name" is an instruction in the description, not a guarantee.

## Update other projects

Paste [this prompt](prompts/update-project.md) into a session in any project to bring it to the current setup.

## Local-only agent files

`AGENTS.md`, `CLAUDE.md`, `.remember/`, agent folders and `docs/devlog.md` are kept out of commits by the global ignore file, `~/.config/git/ignore`, so no repo's `.gitignore` has to name them. They are not backed up on GitHub, and `git clean -x` deletes them. Ignoring does not untrack files already committed or remove them from history. New worktrees (such as Orca workspaces) get copies through a `post-checkout` hook that `dex-init` installs from [skills/dex-init/hooks](skills/dex-init/hooks/post-checkout); the copies do not sync back.

## Orchestrator tiers

| Tier | Model | Effort | API price per 1M tokens, input / output |
|---|---|---|---|
| scout, reviewer | Haiku | low, medium | $0.10 / $0.50 (Haiku 5.5, prompts up to 100K) |
| worker | Sonnet | medium | $2 / $10 (Sonnet 5.5) |
| expert | Opus | high | $4 / $20 (Opus 5.5) |
| top, on approval | Fable | high | $8 / $40 (Fable 5.2) |

Prices are Anthropic API list prices as cached on 2026-11-03; subscription usage limits are counted differently. Subagents start without your conversation, so delegating small tasks can cost more than doing them directly. The orchestrator cannot change the main session's model: use `/model` for that.

## Terms

| Term | Meaning |
|---|---|
| Agentic development | AI reads, edits and runs code in a loop while you direct and verify it |
| TDD | Write a failing test (red), make it pass (green), tidy up (refactor) |
| SDD | Spec-driven development: agree on a written spec before code |
| Context engineering | Choosing what the AI sees and leaving out the rest |
| `AGENTS.md` | Rules and facts for one repo |
| Skill | A reusable procedure in a `SKILL.md` file |
| Subagent | A helper agent with its own context |
| Orchestrator | The agent that splits work, delegates it and checks the results |
| Hook | A script that runs automatically on an agent event |

## Learn from

- [mattpocock/skills](https://github.com/mattpocock/skills): small skills, including `grilling` and `tdd`
- [obra/superpowers](https://github.com/obra/superpowers): design approval before code
- [anthropics/skills](https://github.com/anthropics/skills): skill template and examples
- [github/spec-kit](https://github.com/github/spec-kit) and [Fission-AI/OpenSpec](https://github.com/Fission-AI/OpenSpec): spec-driven development
- [agentsmd/agents.md](https://github.com/agentsmd/agents.md): the `AGENTS.md` format
- [MountainUnicorn/add](https://github.com/MountainUnicorn/add): a larger agent-driven workflow
- [aridiosilva/TDD](https://github.com/aridiosilva/TDD): TDD study notes
- [Claude Code skills docs](https://code.claude.com/docs/en/skills)
- [Kent Beck, Augmented Coding: Beyond the Vibes](https://newsletter.kentbeck.com/p/augmented-coding-beyond-the-vibes)

## Status

Early baseline. The skills have not yet been proven on real project work.

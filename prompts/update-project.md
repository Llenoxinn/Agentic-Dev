# Update a project to the current setup

Open a new session in the project and paste the whole block. It works in Claude Code and Antigravity, where the `dex-init` and `dex-flow` skills are linked.

```text
/dex-init update this repo to my current setup. Also read and follow my dex-flow skill (~/.claude/skills/dex-flow/SKILL.md or ~/.gemini/config/skills/dex-flow/SKILL.md).

First read the repo and show me one plan covering the steps below. Change nothing until I say "go".

1. Back up. Copy AGENTS.md, CLAUDE.md, GEMINI.md, docs/devlog.md, .remember/ and agent folders, whichever exist, to ~/agent-file-backups/<repo-name>/<today>/. Confirm the copies exist.
2. Branch. Create a branch from the default branch. Never commit on or push to the default branch.
3. AGENTS.md. Bring it to the full dex-init template (M1-M3, W1-W10, G1-G11, project rules). Show a diff and keep my existing project rules. Make CLAUDE.md the one-line pointer.
4. Local-only files. Check that ~/.config/git/ignore or .git/info/exclude ignores AGENTS.md, CLAUDE.md, GEMINI.md, .remember/, agent folders and docs/devlog.md. Remove lines naming them from .gitignore. Untrack any that git tracks with `git rm --cached`, never plain `git rm`. Fix committed docs that link to them. Keep every file on disk. Then install the dex-init post-checkout hook so new worktrees receive them, and run `post-checkout --now` inside each existing worktree.
5. GitHub. Propose the dex-init issue forms, pull request template and CONTRIBUTING.md, replacing older templates only as shown in the diff. List missing standard labels and ask me: "Should I create these, or will you?"
6. Report only: old commits that contain agent files, and commit messages with AI or co-author trailers. Do not rewrite history unless I ask.
7. Commit atomically with Conventional Commits, run the checks, get the independent review on a different model, show me its findings with a suggestion for each, and wait.
8. Push the branch only after I say "push". Then fill the pull request template with the second model's check, and ask me: "Should I submit this, or will you?"
9. Never merge without my yes. Before any merge, pull or branch switch that would apply the untracking commit, tell me that it can delete the local files, and restore them from the backup afterward.

Finish with a list of each step as done, skipped (why) or blocked (on what).
```

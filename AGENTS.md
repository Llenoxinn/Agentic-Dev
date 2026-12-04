# AGENTS.md

Rules for any agent working in this repo. General working habits live in `skills/dex-flow`; this file holds only what is specific here.

## Project

A learning repo for agentic development. It holds personal agent skills in `skills/<name>/SKILL.md`, linked into Claude Code and, for most skills, Antigravity (see `README.md`). Session log: `docs/devlog.md`.

## Check

Run in Git Bash from the repo root:

```bash
for f in skills/*/SKILL.md; do n=$(basename "$(dirname "$f")"); head -1 "$f" | grep -q '^---' && grep -q "^name: $n" "$f" && grep -q '^description: ' "$f" && echo "OK $n" || { echo "FAIL $n"; exit 1; }; done
```

## Rules

- Keep each skill short and in plain language. Add a rule only after an agent actually gets something wrong without it, or when the owner asks for it.
- This repo may be public: no private details, secrets or other people's text copied in.
- Adding, renaming or removing a skill updates `README.md` in the same commit.
- Explain new terms in one sentence; the point of this repo is learning.

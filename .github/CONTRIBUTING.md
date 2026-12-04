# Contributing to Agentic Dev

## Issues

Search open and closed issues first, then pick **Bug report** or **Feature request**. Keep one problem or proposal per issue.

## Pull requests

1. Work on a branch named `<type>/<short-name>`, never on the default branch.
2. Make atomic commits using Conventional Commits.
3. Run the check below and put the result in the pull request.
4. Wait for review. The maintainer decides the merge.

```bash
for f in skills/*/SKILL.md; do n=$(basename "$(dirname "$f")"); head -1 "$f" | grep -q '^---' && grep -q "^name: $n" "$f" && grep -q '^description: ' "$f" && echo "OK $n" || { echo "FAIL $n"; exit 1; }; done
```

For a suspected security vulnerability, use GitHub's private vulnerability report if enabled, or contact the maintainer privately.

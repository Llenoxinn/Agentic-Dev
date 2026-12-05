#!/bin/sh
# Self-check for the post-checkout hook, in a throwaway repo. Prints PASS or fails with the reason.
set -e
here=$(cd "$(dirname "$0")" && pwd)
t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
git init -q "$t/main" && cd "$t/main"
git config user.email t@t; git config user.name t
echo code > app.py; echo tracked > README.md; git add app.py README.md; git commit -qm init
printf 'AGENTS.md\nCLAUDE.md\n.remember/\ndocs/devlog.md\n' >> .git/info/exclude
echo rules > AGENTS.md; echo ptr > CLAUDE.md; mkdir -p .remember docs; echo n > .remember/now.md; echo log > docs/devlog.md
tr -d '\r' < "$here/post-checkout" > .git/hooks/post-checkout; chmod +x .git/hooks/post-checkout
git worktree add -q -b feat/x ../wt1
cd ../wt1
for f in AGENTS.md CLAUDE.md docs/devlog.md .remember/now.md; do [ -f "$f" ] || { echo "FAIL: $f not copied"; exit 1; }; done
[ -z "$(git status --short --untracked-files=all)" ] || { echo "FAIL: git sees the copied files"; exit 1; }
echo edited > AGENTS.md; echo newer > ../main/AGENTS.md
sh "$t/main/.git/hooks/post-checkout" --now
[ "$(cat AGENTS.md)" = edited ] || { echo "FAIL: overwrote an existing file"; exit 1; }
cd ../main && sh .git/hooks/post-checkout --now && [ "$(cat AGENTS.md)" = newer ] || { echo "FAIL: touched the main checkout"; exit 1; }
echo PASS

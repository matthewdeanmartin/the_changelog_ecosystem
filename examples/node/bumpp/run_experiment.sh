#!/usr/bin/env bash
# bumpp life-cycle driver. See spec/experiments.md.
# No real credentials are used, and nothing is pushed or published.
set -euo pipefail

exec > >(tee /work/out/transcript.txt) 2>&1

banner() { echo; echo "==================== $* ===================="; echo; }
run() { echo "\$ $*"; "$@" || echo "(exit $?)"; }
show() { for f in "$@"; do if [ -f "$f" ]; then echo "----- $f -----"; cat "$f"; echo "------------------------"; else echo "(no $f)"; fi; done; }
SCENARIO=/work/scenario

cd /work/app
git init -q -b main
git config user.name  "Experiment Bot"
git config user.email "bot@example.invalid"
git config commit.gpgsign false
git remote add origin https://github.com/example/tipcalc.git

banner "STAGE 1: v1.0.0 code, NO changelog"
git add -A && git commit -q -m "feat: compute tip for a single bill"
git tag v1.0.0
show CHANGELOG.md

banner "STAGE 2: configure the tool"
run bumpp --version
git add -A && git commit -q --allow-empty -m "chore: configure release tooling"

banner "STAGE 3: a feature, a fix and a non-conventional commit"
cp $SCENARIO/versions/v2_index.js src/index.js
git add -A && git commit -q -m "feat: split the bill evenly among diners"
echo "rounding" > NOTES.txt && git add -A && git commit -q -m "fix(output): round totals to the cent"
echo "more" >> NOTES.txt && git add -A && git commit -q -m "tidy up wording"

banner "STAGE 4a: minor release"
run bumpp --release conventional --yes --no-push --print-commits
show CHANGELOG.md

banner "STAGE 4b: breaking change, major release"
cp $SCENARIO/versions/v3_index.js src/index.js
git add -A && git commit -q -m "feat!: split the bill unevenly by weight"
run bumpp --release conventional --yes --no-push --print-commits
show CHANGELOG.md

grep version package.json
git log --oneline -4
banner "EXTRA: bumpp with a changelog command"
echo z >> NOTES.txt && git add -A && git commit -q -m "fix: trailing newline"
run bumpp --release patch --yes --no-push --all --execute "npx -y changelogen@0.6.2 --output CHANGELOG.md"
show CHANGELOG.md
git show --stat --oneline HEAD

# ---- artifacts --------------------------------------------------------------
banner "DONE: copying artifacts to out/"
git status --short
git tag
find . -name CHANGELOG.md -not -path '*/node_modules/*' -exec cp --parents {} /work/out/ \;
git log --oneline --decorate > /work/out/git-log.txt
git tag > /work/out/git-tags.txt

#!/usr/bin/env bash
# bumpy life-cycle driver. See spec/experiments.md.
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

banner "STAGE 1: two packages at 1.0.0, NO changelog"
git add -A && git commit -q -m "feat: compute tip for a single bill"

npm install --no-audit --no-fund 2>&1 | tail -2
run bumpy init
cat .bumpy/_config.json
git add -A && git commit -q -m "chore: add bumpy"

banner "STAGE 2: feature in core only"
git checkout -q -b feature
echo "// split evenly" >> packages/core/index.js
git add -A && git commit -q -m "feat(core): split the bill evenly among diners"
run bumpy check
run bumpy add --packages "@tipcalc/core:minor" --message "Split the bill evenly among diners." --name even-split
cat .bumpy/even-split.md
git add -A && git commit -q -m "docs: add bump file"
run bumpy check
git checkout -q main && git merge -q feature
run bumpy status
run bumpy version --commit
show packages/core/CHANGELOG.md packages/cli/CHANGELOG.md
grep -H version packages/*/package.json; grep -H tipcalc/core packages/cli/package.json

banner "STAGE 3: breaking change in core"
echo "// split by weight" >> packages/core/index.js
bumpy add --packages "@tipcalc/core:major" --message "Split the bill by per-person weight. The output format changed." --name uneven
git add -A && git commit -q -m "feat(core)!: split the bill unevenly by weight"
run bumpy status
run bumpy version --commit
show packages/core/CHANGELOG.md packages/cli/CHANGELOG.md
grep -H version packages/*/package.json; grep -H tipcalc/core packages/cli/package.json
run bumpy publish --dry-run

banner "STAGE 4: migrating from Changesets"
mkdir /work/mig && cp -r package.json packages /work/mig && cd /work/mig && git init -q -b main && mkdir .changeset
echo '{ "changelog": "@changesets/cli/changelog", "commit": false, "access": "public", "baseBranch": "main" }' > .changeset/config.json
printf -- '---\n"@tipcalc/core": patch\n---\n\nPending change.\n' > .changeset/pending.md
git add -A && git -c user.name=a -c user.email=a@b.invalid commit -q -m init
run bumpy init
ls -A . .bumpy
cd /work/app

# ---- artifacts --------------------------------------------------------------
banner "DONE: copying artifacts to out/"
git status --short
git tag
find . -name CHANGELOG.md -not -path '*/node_modules/*' -exec cp --parents {} /work/out/ \;
git log --oneline --decorate > /work/out/git-log.txt
git tag > /work/out/git-tags.txt

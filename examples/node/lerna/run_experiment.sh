#!/usr/bin/env bash
# lerna life-cycle driver. See spec/experiments.md.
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

echo '{ "version": "independent", "command": { "version": { "conventionalCommits": true, "message": "chore(release): publish" } } }' > lerna.json
npm install --save-dev --no-audit --no-fund lerna@10.1.3 2>&1 | tail -3
export NX_DAEMON=false
run npx lerna --version
git add -A && git commit -q -m "chore: add lerna"
git tag -a "@tipcalc/core@1.0.0" -m x && git tag -a "@tipcalc/cli@1.0.0" -m x

banner "STAGE 2: feature in core only"
echo "// split evenly" >> packages/core/index.js
git add -A && git commit -q -m "feat(core): split the bill evenly among diners"
run npx lerna changed
run npx lerna version --no-push --yes
show packages/core/CHANGELOG.md packages/cli/CHANGELOG.md
grep -H version packages/*/package.json; grep -H tipcalc/core packages/cli/package.json

banner "STAGE 3: breaking change in core"
echo "// split by weight" >> packages/core/index.js
git add -A && git commit -q -m "feat(core)!: split the bill unevenly by weight"
run npx lerna version --no-push --yes
show packages/core/CHANGELOG.md packages/cli/CHANGELOG.md
grep -H version packages/*/package.json; grep -H tipcalc/core packages/cli/package.json
git log --oneline -3

banner "STAGE 4: the same kind of commit with a BREAKING CHANGE footer"
echo "// change return type" >> packages/core/index.js
git add -A && git commit -q -m "feat(core): return a formatted string" -m "BREAKING CHANGE: the return type changed."
run npx lerna version --no-push --yes
grep -H version packages/*/package.json

banner "STAGE 5: feat! with the conventionalcommits preset"
npm install --save-dev --no-audit --no-fund conventional-changelog-conventionalcommits 2>&1 | tail -1
sed -i 's/"conventionalCommits": true/"conventionalCommits": true, "changelogPreset": "conventionalcommits"/' lerna.json
git add -A && git commit -q -m "chore: switch preset"
echo "// another" >> packages/core/index.js
git add -A && git commit -q -m "feat(core)!: rename the default export"
run npx lerna version --no-push --yes
head -20 packages/core/CHANGELOG.md
grep -H version packages/*/package.json

# ---- artifacts --------------------------------------------------------------
banner "DONE: copying artifacts to out/"
git status --short
git tag
find . -name CHANGELOG.md -not -path '*/node_modules/*' -exec cp --parents {} /work/out/ \;
git log --oneline --decorate > /work/out/git-log.txt
git tag > /work/out/git-tags.txt

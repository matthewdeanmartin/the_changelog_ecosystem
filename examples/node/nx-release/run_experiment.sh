#!/usr/bin/env bash
# nx-release life-cycle driver. See spec/experiments.md.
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

cat > nx.json <<'T'
{
  "release": {
    "projects": ["packages/*"],
    "projectsRelationship": "independent",
    "releaseTag": { "pattern": "{projectName}@{version}" },
    "version": { "conventionalCommits": true },
    "changelog": { "projectChangelogs": true }
  }
}
T
npm install --save-dev --no-audit --no-fund nx@24.2.1 @nx/js@24.2.1 2>&1 | tail -3
export NX_DAEMON=false NX_NO_CLOUD=true
run npx nx --version
git add -A && git commit -q -m "chore: add nx"
git tag "@tipcalc/core@1.0.0" && git tag "@tipcalc/cli@1.0.0"

banner "STAGE 2: feature in core only"
echo "// split evenly" >> packages/core/index.js
git add -A && git commit -q -m "feat(core): split the bill evenly among diners"
run npx nx release --dry-run --skip-publish
run npx nx release --skip-publish --git-push=false
show packages/core/CHANGELOG.md packages/cli/CHANGELOG.md
grep -H version packages/*/package.json; grep -H tipcalc/core packages/cli/package.json

banner "STAGE 3: breaking change in core"
echo "// split by weight" >> packages/core/index.js
git add -A && git commit -q -m "feat(core)!: split the bill unevenly by weight"
run npx nx release --skip-publish --git-push=false
show packages/core/CHANGELOG.md packages/cli/CHANGELOG.md
grep -H version packages/*/package.json; grep -H tipcalc/core packages/cli/package.json
git log --oneline -3

banner "STAGE 4: let Nx rewrite the out-of-range dependency"
sed -i 's/"conventionalCommits": true/"conventionalCommits": true, "preserveMatchingDependencyRanges": false/' nx.json
git add -A && git commit -q -m "chore: do not preserve ranges"
run npx nx release --skip-publish --git-push=false
show packages/core/CHANGELOG.md packages/cli/CHANGELOG.md
grep -H version packages/*/package.json; grep -H tipcalc/core packages/cli/package.json

# ---- artifacts --------------------------------------------------------------
banner "DONE: copying artifacts to out/"
git status --short
git tag
find . -name CHANGELOG.md -not -path '*/node_modules/*' -exec cp --parents {} /work/out/ \;
git log --oneline --decorate > /work/out/git-log.txt
git tag > /work/out/git-tags.txt

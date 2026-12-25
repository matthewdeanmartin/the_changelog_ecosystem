#!/usr/bin/env bash
# changesets life-cycle driver.
#
# Changesets is a file-based release intent workflow:
#   1. Contributors run `changeset add` to create a changeset file describing
#      intent (patch/minor/major + summary).
#   2. At release time, `changeset version` consumes changeset files, bumps
#      package.json versions, and writes CHANGELOG.md entries.
#   3. `changeset publish` publishes packages (skipped here).
#
# changeset add is interactive; we seed changeset files from scenario/ directly
# to simulate the contributor workflow without TTY interaction.
set -euo pipefail

exec > >(tee /work/out/transcript.txt) 2>&1

banner() { echo; echo "==================== $* ===================="; echo; }
dump_changelog() {
  if [ -f CHANGELOG.md ]; then echo "----- CHANGELOG.md -----"; cat CHANGELOG.md; echo "------------------------";
  else echo "(no CHANGELOG.md yet)"; fi
}

SCENARIO=/work/scenario

cd /work/app
git init -q -b main
git config user.name  "Experiment Bot"
git config user.email "bot@example.invalid"
git config commit.gpgsign false

echo "tool under test:"
changeset --version

# ---- STAGE 1: v1.0.0 committed ----------------------------------------------
banner "STAGE 1: v1.0.0 code, NO changelog"
git add -A
git commit -q -m "feat: compute tip for a single bill"
git tag v1.0.0
echo "program output:"; node src/index.js
dump_changelog

# ---- STAGE 2: initialize changesets -----------------------------------------
banner "STAGE 2: changeset init — set up .changeset/ config"
# v3 made init interactive, so without a TTY we record that and write the config by hand.
changeset init </dev/null 2>&1 || echo "(exit $?)"
mkdir -p .changeset
echo '{ "changelog": "@changesets/cli/changelog", "commit": false, "access": "public", "baseBranch": "main" }' > .changeset/config.json
git add -A && git commit -q -m "chore: initialize changesets"
echo "--- .changeset/config.json ---"
cat .changeset/config.json
dump_changelog

# ---- STAGE 3: add changeset for v2 feature, run version --------------------
banner "STAGE 3: add v2 changeset, implement even split"
cp $SCENARIO/versions/v2_index.js src/index.js
git add -A && git commit -q -m "feat: split the bill evenly among diners"

# Seed the changeset file (simulates `changeset add` contributor workflow)
mkdir -p .changeset
cp $SCENARIO/changeset_v2.md .changeset/even-split.md
git add -A && git commit -q -m "docs: add changeset for even split"

echo "--- changeset status ---"
changeset status 2>&1 || echo "(status above)"

echo "--- changeset version (bumps package.json + writes CHANGELOG.md) ---"
changeset version 2>&1 || echo "(version output above)"
dump_changelog

# ---- STAGE 4a: commit release -----------------------------------------------
banner "STAGE 4a: commit v2.0.0 release"
git add -A && git commit -q -m "chore(release): 2.0.0"
git tag v2.0.0
dump_changelog

# ---- STAGE 4b: v3.0.0 uneven split ------------------------------------------
banner "STAGE 4b: add v3 changeset (major), version, release"
cp $SCENARIO/versions/v3_index.js src/index.js
git add -A && git commit -q -m "feat!: split the bill unevenly by weight"

mkdir -p .changeset
cp $SCENARIO/changeset_v3.md .changeset/uneven-split.md
git add -A && git commit -q -m "docs: add changeset for uneven split"

changeset version 2>&1 || echo "(version output above)"
git add -A && git commit -q -m "chore(release): 3.0.0"
git tag v3.0.0
dump_changelog

# ---- BONUS: show changeset status after release -----------------------------
banner "BONUS: changeset status after all releases"
changeset status 2>&1 || echo "(exit $?)"
echo "--- changeset version with nothing pending ---"
changeset version 2>&1 || echo "(exit $?)"
echo "--- changeset version --allow-no-changes ---"
changeset version --allow-no-changes 2>&1 || echo "(exit $?)"

# ---- MONOREPO: non-interactive add, peer/dependent bumps ----------------------
banner "MONOREPO: changeset add --minor, dependent bumps, publish-plan"
mkdir -p /work/mono/packages/core /work/mono/packages/cli /work/mono/packages/plugin && cd /work/mono
echo '{ "name": "mono", "private": true, "workspaces": ["packages/*"] }' > package.json
echo '{ "name": "@tipcalc/core", "version": "1.0.0" }' > packages/core/package.json
echo '{ "name": "@tipcalc/cli", "version": "1.0.0", "dependencies": { "@tipcalc/core": "^1.0.0" } }' > packages/cli/package.json
echo '{ "name": "@tipcalc/plugin", "version": "1.0.0", "peerDependencies": { "@tipcalc/core": "^1.0.0" } }' > packages/plugin/package.json
npm install --no-audit --no-fund >/dev/null 2>&1 || true
echo node_modules > .gitignore
mkdir .changeset && cp /work/app/.changeset/config.json .changeset/ 2>/dev/null || echo '{ "baseBranch": "main", "access": "public" }' > .changeset/config.json
git init -q -b main && git config user.name x && git config user.email x@example.invalid
git add -A && git commit -q -m init
changeset add --major @tipcalc/core --message "Split the bill by per-person weight." 2>&1 || echo "(exit $?)"
cat .changeset/*.md
changeset status 2>&1 || echo "(exit $?)"
changeset version 2>&1 || echo "(exit $?)"
grep -H version packages/*/package.json; grep -H 'tipcalc/core"' packages/cli/package.json packages/plugin/package.json
cat packages/plugin/CHANGELOG.md
changeset publish-plan 2>&1 | head -30 || true
cd /work/app

# ---- artifacts --------------------------------------------------------------
banner "DONE — copying artifacts to out/"
cp -f CHANGELOG.md /work/out/CHANGELOG.md 2>/dev/null || true
git -C /work/app log --oneline --decorate > /work/out/git-log.txt
git -C /work/app tag > /work/out/git-tags.txt
echo "Artifacts in /work/out:"; ls -la /work/out

#!/usr/bin/env bash
# cocogitto life-cycle driver. See spec/experiments.md.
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
cat > cog.toml <<'T'
tag_prefix = "v"
pre_bump_hooks = ["sed -i 's/^VERSION=.*/VERSION={{version}}/' tipcalc.sh"]

[changelog]
path = "CHANGELOG.md"
template = "remote"
remote = "github.com"
repository = "tipcalc"
owner = "example"
T
run cog --version
git add -A && git commit -q --allow-empty -m "chore: configure release tooling"

banner "STAGE 3: a feature, a fix and a non-conventional commit"
echo "echo split evenly" >> tipcalc.sh
git add -A && git commit -q -m "feat: split the bill evenly among diners"
echo "rounding" > NOTES.txt && git add -A && git commit -q -m "fix(output): round totals to the cent"
echo "more" >> NOTES.txt && git add -A && git commit -q -m "tidy up wording"

banner "STAGE 4a: minor release"
run cog bump --auto --dry-run
run cog bump --auto
echo "--- retry, skipping commits that are not conventional ---"
run cog bump --auto --skip-untracked
run cog check
show CHANGELOG.md

banner "STAGE 4b: breaking change, major release"
echo "echo split by weight" >> tipcalc.sh
git add -A && git commit -q -m "feat!: split the bill unevenly by weight"
run cog bump --auto
show CHANGELOG.md

head -3 tipcalc.sh
git log --oneline -3
run cog verify "tidy up wording"
run cog verify "fix: valid message"

# ---- artifacts --------------------------------------------------------------
banner "DONE: copying artifacts to out/"
git status --short
git tag
find . -name CHANGELOG.md -not -path '*/node_modules/*' -exec cp --parents {} /work/out/ \;
git log --oneline --decorate > /work/out/git-log.txt
git tag > /work/out/git-tags.txt

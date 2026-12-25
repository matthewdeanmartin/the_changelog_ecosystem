#!/usr/bin/env bash
# auto life-cycle driver. See spec/experiments.md.
# No real credentials are used. The tool itself may query the GitHub API.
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
run auto --version
echo '{ "plugins": ["npm"], "owner": "example", "repo": "tipcalc", "name": "Experiment Bot", "email": "bot@example.invalid" }' > .autorc
git add -A && git commit -q -m "chore: configure auto"

banner "STAGE 2: what works without GitHub access?"
run auto --help
run auto shipit --dry-run
run auto changelog --dry-run
run env GH_TOKEN=invalid auto changelog --dry-run
run env GH_TOKEN=invalid auto version --from v1.0.0

# ---- artifacts --------------------------------------------------------------
banner "DONE: copying artifacts to out/"
git status --short
git tag
find . -name CHANGELOG.md -not -path '*/node_modules/*' -exec cp --parents {} /work/out/ \;
git log --oneline --decorate > /work/out/git-log.txt
git tag > /work/out/git-tags.txt

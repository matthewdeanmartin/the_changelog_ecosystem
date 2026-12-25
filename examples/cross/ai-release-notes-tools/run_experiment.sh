#!/usr/bin/env bash
# ai-release-notes-tools life-cycle driver. See spec/experiments.md.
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

banner "STAGE 1: history to summarise (no AI key is supplied)"
git add -A && git commit -q -m "feat: compute tip for a single bill"
git tag v1.0.0
echo "// a" >> src/index.js && git add -A && git commit -q -m "feat: split the bill evenly among diners"
echo "// b" >> src/index.js && git add -A && git commit -q -m "fix(output): round totals to the cent"
echo "// c" >> src/index.js && git add -A && git commit -q -m "tidy up wording"
git tag v1.1.0

banner "STAGE 2: changelog-bot without AI"
run changelog-bot --help
run changelog-bot --release-tag v1.1.0 --release-name 1.1.0 --no-ai --dry-run
printf '# Changelog\n' > CHANGELOG.md
run changelog-bot --release-tag v1.1.0 --release-name 1.1.0 --no-ai --dry-run

banner "STAGE 3: communique without a key"
run communique --version
run communique --help
run communique init
show communique.toml
run communique generate v1.1.0 --dry-run

# ---- artifacts --------------------------------------------------------------
banner "DONE: copying artifacts to out/"
git status --short
git tag
find . -name CHANGELOG.md -not -path '*/node_modules/*' -exec cp --parents {} /work/out/ \;
git log --oneline --decorate > /work/out/git-log.txt
git tag > /work/out/git-tags.txt

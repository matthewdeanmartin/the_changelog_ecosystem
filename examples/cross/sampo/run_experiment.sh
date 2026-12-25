#!/usr/bin/env bash
# sampo life-cycle driver. See spec/experiments.md.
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

run sampo --version
run sampo --help
run sampo init
find .sampo -type f -exec sh -c 'echo "== $1"; cat "$1"' _ {} \;
git add -A && git commit -q -m "chore: add sampo"
run sampo add --help

mkdir -p .sampo/changesets
banner "STAGE 2: one changeset covering an npm package and a crate"
printf -- '---\nnpm/@tipcalc/core: minor\ncargo/tipcalc-rs: patch\n---\n\nSplit the bill evenly among diners.\n' > .sampo/changesets/even-split.md
echo "// split evenly" >> packages/core/index.js
git add -A && git commit -q -m "feat(core): split the bill evenly among diners"
run sampo release --dry-run
run sampo release
show packages/core/CHANGELOG.md packages/cli/CHANGELOG.md crate/CHANGELOG.md
grep -H version packages/*/package.json crate/Cargo.toml; grep -H tipcalc/core packages/cli/package.json
git add -A && git commit -q -m "release 1"

banner "STAGE 3: breaking change in core"
printf -- '---\nnpm/@tipcalc/core: major\n---\n\nSplit the bill by per-person weight. The output format changed.\n' > .sampo/changesets/uneven.md
git add -A && git commit -q -m "feat(core)!: split the bill unevenly by weight"
run sampo release
show packages/core/CHANGELOG.md packages/cli/CHANGELOG.md
grep -H version packages/*/package.json crate/Cargo.toml; grep -H tipcalc/core packages/cli/package.json

# ---- artifacts --------------------------------------------------------------
banner "DONE: copying artifacts to out/"
git status --short
git tag
find . -name CHANGELOG.md -not -path '*/node_modules/*' -exec cp --parents {} /work/out/ \;
git log --oneline --decorate > /work/out/git-log.txt
git tag > /work/out/git-tags.txt

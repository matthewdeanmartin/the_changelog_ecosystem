#!/usr/bin/env bash
# knope life-cycle driver. See spec/experiments.md.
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

run knope --version
run knope --generate
cat knope.toml
cat > knope.toml <<'T'
[packages.core]
versioned_files = ["packages/core/package.json", { path = "packages/cli/package.json", dependency = "@tipcalc/core" }]
changelog = "packages/core/CHANGELOG.md"
scopes = ["core"]

[packages.crate]
versioned_files = ["crate/Cargo.toml"]
changelog = "crate/CHANGELOG.md"
scopes = ["crate"]

[[workflows]]
name = "prepare"

[[workflows.steps]]
type = "PrepareRelease"

[[workflows.steps]]
type = "Command"
command = "git commit -m 'chore: prepare release'"

[[workflows.steps]]
type = "Release"
T
run knope --validate
git add -A && git commit -q -m "chore: add knope"
git tag core/v1.0.0 && git tag crate/v1.0.0

banner "STAGE 2: a conventional commit plus a changeset"
echo "// split evenly" >> packages/core/index.js
git add -A && git commit -q -m "feat(core): split the bill evenly among diners"
mkdir -p .changeset
printf -- '---\ncore: patch\ncrate: patch\n---\n\n# Round totals to the cent\n\nTotals no longer show extra decimals.\n' > .changeset/rounding.md
git add -A && git commit -q -m "docs: add changeset"
run knope prepare --dry-run
run knope prepare
show packages/core/CHANGELOG.md crate/CHANGELOG.md
grep -H version packages/*/package.json crate/Cargo.toml; grep -H tipcalc/core packages/cli/package.json

banner "STAGE 3: breaking change in core"
echo "// split by weight" >> packages/core/index.js
git add -A && git commit -q -m "feat(core)!: split the bill unevenly by weight"
run knope prepare
show packages/core/CHANGELOG.md crate/CHANGELOG.md
grep -H version packages/*/package.json crate/Cargo.toml; grep -H tipcalc/core packages/cli/package.json
git log --oneline --decorate -4

# ---- artifacts --------------------------------------------------------------
banner "DONE: copying artifacts to out/"
git status --short
git tag
find . -name CHANGELOG.md -not -path '*/node_modules/*' -exec cp --parents {} /work/out/ \;
git log --oneline --decorate > /work/out/git-log.txt
git tag > /work/out/git-tags.txt

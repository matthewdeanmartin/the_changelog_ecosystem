#!/usr/bin/env bash
# jreleaser life-cycle driver. See spec/experiments.md.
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
run jreleaser --version

banner "STAGE 2: configuration"
cat > jreleaser.yml <<'T'
project:
  name: tipcalc
  version: 1.1.0
  description: Tip calculator
  authors: [Experiment Bot]
  license: MIT
  links:
    homepage: https://example.invalid
  inceptionYear: '2026'
release:
  github:
    owner: example
    name: tipcalc
    overwrite: true
    changelog:
      formatted: ALWAYS
      preset: conventional-commits
      contributors:
        enabled: false
T
git add -A && git commit -q -m "chore: configure jreleaser"
{ echo "echo split evenly" >> tipcalc.sh; git add -A; git commit -q -m "feat: split the bill evenly among diners"; }
echo a > NOTES.txt && git add -A && git commit -q -m "fix(output): round totals to the cent"
echo b >> NOTES.txt && git add -A && git commit -q -m "tidy up wording"

banner "STAGE 3: changelog for v1.1.0"
run jreleaser changelog
export JRELEASER_GITHUB_TOKEN=dummy
echo "--- with a dummy token ---"
run jreleaser changelog
show out/jreleaser/release/CHANGELOG.md
run jreleaser full-release --dry-run

banner "STAGE 4: breaking change, v2.0.0"
git tag v1.1.0
sed -i 's/version: 1.1.0/version: 2.0.0/' jreleaser.yml
echo "echo split by weight" >> tipcalc.sh
git add -A -- . ':!out' && git commit -q -m "feat!: split the bill unevenly by weight"
run jreleaser changelog
show out/jreleaser/release/CHANGELOG.md
show CHANGELOG.md
cp out/jreleaser/release/CHANGELOG.md /work/out/RELEASE_NOTES.md || true

# ---- artifacts --------------------------------------------------------------
banner "DONE: copying artifacts to out/"
git status --short
git tag
find . -name CHANGELOG.md -not -path '*/node_modules/*' -exec cp --parents {} /work/out/ \;
git log --oneline --decorate > /work/out/git-log.txt
git tag > /work/out/git-tags.txt

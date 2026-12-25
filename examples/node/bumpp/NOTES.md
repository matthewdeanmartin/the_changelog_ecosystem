# bumpp experiment notes

Status: complete

- Base image: `node:24-slim`
- Run date: 2026-12-25
- Review: `content/articles/bumpp.md`

## Findings

- **No changelog.** You need a second tool.
- **It pushes by default.** Use `--no-push` while trying it out.
- **`--print-commits` hides the `!`.** Our breaking change was listed as a plain `feat`, although the version was right.
- **It does not publish to npm.** Most projects publish from CI when the tag arrives.

## Transcript

````text
==================== STAGE 1: v1.0.0 code, NO changelog ====================

(no CHANGELOG.md)

==================== STAGE 2: configure the tool ====================

$ bumpp --version
bumpp/12.3.0 linux-x64 node-v24.24.0

==================== STAGE 3: a feature, a fix and a non-conventional commit ====================

==================== STAGE 4a: minor release ====================

$ bumpp --release conventional --yes --no-push --print-commits

4 Commits since the last version:

74e55f4                : tidy up wording
1e38897    fix (output): round totals to the cent
164067e   feat         : split the bill evenly among diners
f08e048  chore         : configure release tooling

✔ Updated /work/app/package.json to 1.1.0
[main b0f0dae] chore: release v1.1.0
 1 file changed, 1 insertion(+), 1 deletion(-)
✔ Git commit
✔ Git tag
(no CHANGELOG.md)

==================== STAGE 4b: breaking change, major release ====================

$ bumpp --release conventional --yes --no-push --print-commits

1 Commits since the last version:

2315063  feat : split the bill unevenly by weight

✔ Updated /work/app/package.json to 2.0.0
[main c617b1d] chore: release v2.0.0
 1 file changed, 1 insertion(+), 1 deletion(-)
✔ Git commit
✔ Git tag
(no CHANGELOG.md)
  "version": "2.0.0",
c617b1d chore: release v2.0.0
2315063 feat!: split the bill unevenly by weight
b0f0dae chore: release v1.1.0
74e55f4 tidy up wording

==================== EXTRA: bumpp with a changelog command ====================

$ bumpp --release patch --yes --no-push --all --execute npx -y changelogen@0.6.2 --output CHANGELOG.md

1 Commits since the last version:

423d6b3  fix : trailing newline

✔ Updated /work/app/package.json to 2.0.1
ℹ Executing script npx -y changelogen@0.6.2 --output CHANGELOG.md
[info] Generating changelog for v2.0.0...main
[log]

## v2.0.0...main

[compare changes](https://github.com/example/tipcalc/compare/v2.0.0...main)

### 🩹 Fixes

- Trailing newline ([423d6b3](https://github.com/example/tipcalc/commit/423d6b3))

### ❤️ Contributors

- Experiment Bot <bot@example.invalid>

[info] Creating  /work/app/CHANGELOG.md
✔ Script finished
[main 7195ae9] chore: release v2.0.1
 2 files changed, 16 insertions(+), 1 deletion(-)
 create mode 100644 CHANGELOG.md
✔ Git commit
✔ Git tag
----- CHANGELOG.md -----
# Changelog

## v2.0.0...main

[compare changes](https://github.com/example/tipcalc/compare/v2.0.0...main)

### 🩹 Fixes

- Trailing newline ([423d6b3](https://github.com/example/tipcalc/commit/423d6b3))

### ❤️ Contributors

- Experiment Bot <bot@example.invalid>

------------------------
7195ae9 chore: release v2.0.1
 CHANGELOG.md | 15 +++++++++++++++
 package.json |  2 +-
 2 files changed, 16 insertions(+), 1 deletion(-)

==================== DONE: copying artifacts to out/ ====================

v1.0.0
v1.1.0
v2.0.0
v2.0.1
````

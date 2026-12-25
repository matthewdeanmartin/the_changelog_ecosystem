# knope experiment notes

Status: complete

- Base image: `debian:trixie-slim`
- Run date: 2026-12-25
- Review: `content/articles/knope.md`

## Findings

- **It pinned our dependency.** `cli` depended on `core` with `^1.0.0`. Knope replaced that with an exact `1.1.0`, dropping the caret. That can cause duplicate installs for users of a published library.
- **There is more to configure** than in Changesets, although `--generate` does most of it.
- **It does not publish to registries.** Add your own command steps for that.
- **It is still 0.x**, so expect changes.

## Transcript

````text
==================== STAGE 1: two packages at 1.0.0, NO changelog ====================

$ knope --version
knope 0.24.0
$ knope --generate
Generating a knope.toml file
[packages."@tipcalc/cli"]
versioned_files = ["packages/cli/package.json"]
changelog = "packages/cli/CHANGELOG.md"
scopes = ["@tipcalc/cli"]

[packages."@tipcalc/core"]
versioned_files = ["packages/core/package.json", { path = "packages/cli/package.json", dependency = "@tipcalc/core" }]
changelog = "packages/core/CHANGELOG.md"
scopes = ["@tipcalc/core"]

[[workflows]]
name = "release"
help_text = "Prepare and create a new release (update changelog, bump version, create release)"

[[workflows.steps]]
type = "PrepareRelease"

[[workflows.steps]]
type = "Command"
command = 'git commit -m "chore: prepare releases"'

[[workflows.steps]]
type = "Command"
command = "git push"

[[workflows.steps]]
type = "Release"

[[workflows]]
name = "document-change"
help_text = "Create a new change file to be included in the next release"

[[workflows.steps]]
type = "CreateChangeFile"

[github]
owner = "example"
repo = "tipcalc"
$ knope --validate

==================== STAGE 2: a conventional commit plus a changeset ====================

$ knope prepare --dry-run
Would add the following to packages/core/package.json: version = 1.1.0
Would add the following to packages/cli/package.json: @tipcalc/core = 1.1.0
Would add the following to crate/Cargo.toml: version = 1.0.1
Would delete .changeset/rounding.md
Would add the following to packages/core/CHANGELOG.md:
## 1.1.0 (2026-12-25)

### Features

- split the bill evenly among diners

### Fixes

#### Round totals to the cent

Totals no longer show extra decimals.

Would add the following to crate/CHANGELOG.md:
## 1.0.1 (2026-12-25)

### Fixes

#### Round totals to the cent

Totals no longer show extra decimals.

Would add files to git:
  packages/core/package.json
  packages/cli/package.json
  crate/Cargo.toml
  .changeset/rounding.md
  packages/core/CHANGELOG.md
  crate/CHANGELOG.md
Would run git commit -m 'chore: prepare release'
Would create Git tag core/v1.1.0
Would create Git tag crate/v1.0.1
$ knope prepare
[main 8f74d81] chore: prepare release
 6 files changed, 23 insertions(+), 13 deletions(-)
 delete mode 100644 .changeset/rounding.md
 create mode 100644 crate/CHANGELOG.md
 create mode 100644 packages/core/CHANGELOG.md
----- packages/core/CHANGELOG.md -----
## 1.1.0 (2026-12-25)

### Features

- split the bill evenly among diners

### Fixes

#### Round totals to the cent

Totals no longer show extra decimals.
------------------------
----- crate/CHANGELOG.md -----
## 1.0.1 (2026-12-25)

### Fixes

#### Round totals to the cent

Totals no longer show extra decimals.
------------------------
packages/cli/package.json:  "version": "1.0.0",
packages/core/package.json:  "version": "1.1.0",
crate/Cargo.toml:version = "1.0.1"
packages/cli/package.json:    "@tipcalc/core": "1.1.0"

==================== STAGE 3: breaking change in core ====================

$ knope prepare
[main b51d9f3] chore: prepare release
 3 files changed, 8 insertions(+), 2 deletions(-)
----- packages/core/CHANGELOG.md -----
## 2.0.0 (2026-12-25)

### Breaking Changes

- split the bill unevenly by weight

## 1.1.0 (2026-12-25)

### Features

- split the bill evenly among diners

### Fixes

#### Round totals to the cent

Totals no longer show extra decimals.
------------------------
----- crate/CHANGELOG.md -----
## 1.0.1 (2026-12-25)

### Fixes

#### Round totals to the cent

Totals no longer show extra decimals.
------------------------
packages/cli/package.json:  "version": "1.0.0",
packages/core/package.json:  "version": "2.0.0",
crate/Cargo.toml:version = "1.0.1"
packages/cli/package.json:    "@tipcalc/core": "2.0.0"
b51d9f3 (HEAD -> main, tag: core/v2.0.0) chore: prepare release
54a3397 feat(core)!: split the bill unevenly by weight
8f74d81 (tag: crate/v1.0.1, tag: core/v1.1.0) chore: prepare release
8165b5d docs: add changeset

==================== DONE: copying artifacts to out/ ====================

core/v1.0.0
core/v1.1.0
core/v2.0.0
crate/v1.0.0
crate/v1.0.1
````

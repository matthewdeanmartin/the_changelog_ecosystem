# sampo experiment notes

Status: complete

- Base image: `node:24-trixie-slim`
- Run date: 2026-12-25
- Review: `content/articles/sampo.md`

## Findings

- **The npm version did not run on Debian 12.** It needs glibc 2.39, so `node:24-slim` failed and `node:24-trixie-slim` worked.
- **You need each language's own tools.** With a crate in the repository, `sampo release` failed until `cargo` was installed.
- **Rust crates must be in a workspace.** Sampo did not find ours until we added a root `Cargo.toml`.
- **Changelogs thank the commit author** by default. Set `show_acknowledgments = false` to stop that.
- **It is still 0.x**, so expect changes.

## Transcript

````text
==================== STAGE 1: two packages at 1.0.0, NO changelog ====================

$ sampo --version
sampo 0.28.0
$ sampo --help
Sampo CLI: automate changelogs, versioning, and publishing

Usage: sampo <COMMAND>

Commands:
  init        Initialize Sampo in the current repository
  add         Create a new changeset
  publish     Publish packages to registries (creates tags on success)
  release     Consume changesets, bump versions, and update changelogs to prepare for release
  distribute  Send the binaries of released packages to the channels the configuration names
  pre         Manage pre-release versions for workspace packages
  update      Update Sampo CLI to the latest version
  help        Print this message or the help of the given subcommand(s)

Options:
  -h, --help     Print help
  -V, --version  Print version
$ sampo init
Initialized Sampo at /work/app
  created: /work/app/.sampo
  created: /work/app/.sampo/README.md
  created: /work/app/.sampo/config.toml
  created: /work/app/.sampo/changeset.md.example
== .sampo/README.md
# Sampo

Automate changelogs, versioning, and publishing—even for monorepos across multiple package registries.

## Quick links
- Documentation: https://github.com/bruits/sampo/blob/main/crates/sampo/README.md
- Getting started: https://github.com/bruits/sampo/blob/main/crates/sampo/README.md#getting-started
- Configuration: https://github.com/bruits/sampo/blob/main/crates/sampo/README.md#configuration
- Commands: https://github.com/bruits/sampo/blob/main/crates/sampo/README.md#commands
- GitHub Action (CI): https://github.com/bruits/sampo/blob/main/crates/sampo-github-action/README.md
- GitHub Bot: https://github.com/bruits/sampo/blob/main/crates/sampo-github-bot/README.md
== .sampo/changeset.md.example
---
cargo/example: minor
npm/web-app: patch
---

A helpful description of the change, to be read by your users.
== .sampo/config.toml
# Sampo configuration
version = 1

[github]
# By default, Sampo tries to infer the repository from the git remote.
# You can override or clarify it here if needed.
# repository = "owner/repo"

[changelog]
# Options for release notes generation.
# show_commit_hash = true (default)
# show_acknowledgments = true (default)

[packages]
# Options for package discovery and filtering.
# ignore_unpublished = false (default)
# ignore = ["internal-*", "examples/*"]
$ sampo add --help
Create a new changeset

Usage: sampo add [OPTIONS]

Options:
  -p, --package <PACKAGE>...  Optional package names to scope the changeset
  -b, --bump <LEVEL>          Bump level to apply to all selected packages (patch, minor, major)
  -t, --tag <TAG>             Tag to categorize the changeset (must match a configured changesets.tags value)
  -m, --message <MESSAGE>     Optional summary message for the changeset
  -h, --help                  Print help

==================== STAGE 2: one changeset covering an npm package and a crate ====================

$ sampo release --dry-run
Planned releases:
  tipcalc-rs (Cargo): 1.0.0 -> 1.0.1
  @tipcalc/cli (npm): 1.0.0 -> 1.0.1
  @tipcalc/core (npm): 1.0.0 -> 1.1.0
Dry-run: no files modified, no tags created.
$ sampo release
Planned releases:
  tipcalc-rs (Cargo): 1.0.0 -> 1.0.1
  @tipcalc/cli (npm): 1.0.0 -> 1.0.1
  @tipcalc/core (npm): 1.0.0 -> 1.1.0
Removed consumed changesets.
----- packages/core/CHANGELOG.md -----
# @tipcalc/core

## 1.1.0 — 2026-12-25

### Minor changes

- [5c9b62e](https://github.com/example/tipcalc/commit/5c9b62eeecd4c0521e1f614e8a324b09f045a9d5) Split the bill evenly among diners. — Thanks Experiment Bot!

------------------------
----- packages/cli/CHANGELOG.md -----
# @tipcalc/cli

## 1.0.1 — 2026-12-25

### Patch changes

- Updated dependencies: @tipcalc/core (npm)@1.1.0

------------------------
----- crate/CHANGELOG.md -----
# tipcalc-rs

## 1.0.1 — 2026-12-25

### Patch changes

- [5c9b62e](https://github.com/example/tipcalc/commit/5c9b62eeecd4c0521e1f614e8a324b09f045a9d5) Split the bill evenly among diners. — Thanks Experiment Bot!

------------------------
packages/cli/package.json:  "version": "1.0.1",
packages/core/package.json:  "version": "1.1.0",
crate/Cargo.toml:version = "1.0.1"
packages/cli/package.json:    "@tipcalc/core": "^1.0.0"

==================== STAGE 3: breaking change in core ====================

$ sampo release
Warning: npm/@tipcalc/cli depends on @tipcalc/core with constraint '^1.0.0', but new version 2.0.0 does not satisfy it
Planned releases:
  @tipcalc/cli (npm): 1.0.1 -> 1.0.2
  @tipcalc/core (npm): 1.1.0 -> 2.0.0
Removed consumed changesets.
----- packages/core/CHANGELOG.md -----
# @tipcalc/core

## 2.0.0 — 2026-12-25

### Major changes

- [d015a09](https://github.com/example/tipcalc/commit/d015a097983d794e4ed108701e34c1dd42f7597f) Split the bill by per-person weight. The output format changed. — Thanks Experiment Bot!

## 1.1.0 — 2026-12-25

### Minor changes

- [5c9b62e](https://github.com/example/tipcalc/commit/5c9b62eeecd4c0521e1f614e8a324b09f045a9d5) Split the bill evenly among diners. — Thanks Experiment Bot!

------------------------
----- packages/cli/CHANGELOG.md -----
# @tipcalc/cli

## 1.0.2 — 2026-12-25

### Patch changes

- Updated dependencies: @tipcalc/core (npm)@2.0.0

## 1.0.1 — 2026-12-25

### Patch changes

- Updated dependencies: @tipcalc/core (npm)@1.1.0

------------------------
packages/cli/package.json:  "version": "1.0.2",
packages/core/package.json:  "version": "2.0.0",
crate/Cargo.toml:version = "1.0.1"
packages/cli/package.json:    "@tipcalc/core": "^2.0.0"

==================== DONE: copying artifacts to out/ ====================

 D .sampo/changesets/uneven.md
 M packages/cli/CHANGELOG.md
 M packages/cli/package.json
 M packages/core/CHANGELOG.md
 M packages/core/package.json
````

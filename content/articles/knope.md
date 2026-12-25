Title: Knope
Seo_Description: Knope review: we ran 0.24.0 on a repo with npm and Rust packages, mixing Conventional Commits and changesets. Real output, a pinning surprise, and alternatives.
Date: 2026-12-25
Slug: knope
Ecosystem: Cross
Tags: monorepo, news-fragments, file-based, conventional-commits, semantic-versioning, changelog-file, github-releases, cross, cli, hands-on
Tool_URL: https://knope.tech
Tool_Version: 0.24.0
Tool_Status: active
Experiment: examples/cross/knope/
Summary: Release tool for any language that combines Conventional Commits and change files, with fully configurable workflows.

## Overview

Most release tools make you choose between commit messages and change files. Knope reads both. Small fixes can rely on a [Conventional Commit]({filename}conventional-commits-trailers-release-notes.md), while an important change gets a file with a proper explanation. Both end up in the same changelog.

It is one binary that understands `package.json`, `Cargo.toml`, `pyproject.toml`, `go.mod` and others.

## Installation

Download a binary from the [releases page](https://github.com/knope-dev/knope/releases), or:

```bash
cargo install knope
```

## Configuration

`knope --generate` inspected our repository and wrote a complete, readable `knope.toml`, including the link between two npm packages. Each command you run is a workflow made of steps:

```toml
[packages.core]
versioned_files = [
  "packages/core/package.json",
  { path = "packages/cli/package.json", dependency = "@tipcalc/core" },
]
changelog = "packages/core/CHANGELOG.md"
scopes = ["core"]

[[workflows]]
name = "prepare"

[[workflows.steps]]
type = "PrepareRelease"

[[workflows.steps]]
type = "Command"
command = "git commit -m 'chore: prepare release'"

[[workflows.steps]]
type = "Release"
```

## Hands-on Findings

[Our experiment](https://github.com/matthewdeanmartin/the_changelog_ecosystem/tree/main/examples/cross/knope) combined a `feat(core):` commit with a change file covering two packages. The result merged both sources:

```markdown
## 1.1.0 (2026-12-25)

### Features

- split the bill evenly among diners

### Fixes

#### Round totals to the cent

Totals no longer show extra decimals.
```

The Rust crate got its own changelog with just the shared fix. A later `feat(core)!:` commit released 2.0.0 under a "Breaking Changes" heading.

`--dry-run` lists every file, commit and tag it would create.

## Limitations

- **It pinned our dependency.** `cli` depended on `core` with `^1.0.0`. Knope replaced that with an exact `1.1.0`, dropping the caret. That can cause duplicate installs for users of a published library.
- **There is more to configure** than in Changesets, although `--generate` does most of it.
- **It does not publish to registries.** Add your own command steps for that.
- **It is still 0.x**, so expect changes.

## Alternatives

- [Sampo]({filename}sampo.md) also publishes, and uses change files only.
- [Changesets]({filename}changesets.md) is simpler for JavaScript.
- [Changie]({filename}changie.md) is a language-neutral tool for change files, without the version handling.

## Maintenance Status

- Latest version: **0.24.0**
- Last release: **2026-11-13**
- GitHub stars: **221**
- Appears actively maintained.
- Repository: [knope-dev/knope](https://github.com/knope-dev/knope)

## Verdict

**Verdict: Situational**

A clever fit for teams that want commit-based convenience and written notes for the changes that matter. Check your dependency ranges after the first release.

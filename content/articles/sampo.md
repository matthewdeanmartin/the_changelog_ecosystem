Title: Sampo
Seo_Description: Sampo review: we used 0.28.0 to release an npm package and a Rust crate from one changeset. Real output, setup traps, and how it compares to Knope.
Date: 2026-12-25
Slug: sampo
Ecosystem: Cross
Tags: monorepo, news-fragments, file-based, semantic-versioning, changelog-file, package-publishing, cross, cli, hands-on
Tool_URL: https://github.com/bruits/sampo
Tool_Version: 0.28.0
Tool_Status: active
Experiment: examples/cross/sampo/
Summary: Changesets-style release tool for repositories that mix languages, with publishing to crates.io, npm, PyPI, Packagist, Hex and more.

## Overview

Sampo takes the [Changesets]({filename}changesets.md) workflow beyond JavaScript. You describe each change in a small Markdown file, and Sampo bumps versions, writes changelogs and publishes. One repository can hold Rust, npm, Python, PHP, Elixir and Java packages, and a single file can cover several of them.

It calls the process `release` (bump versions and write changelogs) followed by `publish` (upload and tag).

## Installation

```bash
npm install --global sampo
# or
cargo install sampo
```

## Configuration

`sampo init` creates a `.sampo/` folder with a commented configuration file. It finds packages by itself. Change files go in `.sampo/changesets/`.

## Hands-on Findings

In [our experiment](https://github.com/matthewdeanmartin/the_changelog_ecosystem/tree/main/examples/cross/sampo), one file covered an npm package and a Rust crate:

```markdown
---
npm/@tipcalc/core: minor
cargo/tipcalc-rs: patch
---

Split the bill evenly among diners.
```

```text
$ sampo release --dry-run
Planned releases:
  tipcalc-rs (Cargo): 1.0.0 -> 1.0.1
  @tipcalc/cli (npm): 1.0.0 -> 1.0.1
  @tipcalc/core (npm): 1.0.0 -> 1.1.0
```

It noticed that `cli` depends on `core` and bumped that too. For a later major version it warned that the dependency range no longer matched, then updated it. The changelog is clear:

```markdown
# @tipcalc/cli

## 1.0.1 — 2026-12-25

### Patch changes

- Updated dependencies: @tipcalc/core (npm)@1.1.0
```

## Limitations

- **The npm version did not run on Debian 12.** It needs glibc 2.39, so `node:24-slim` failed and `node:24-trixie-slim` worked.
- **You need each language's own tools.** With a crate in the repository, `sampo release` failed until `cargo` was installed.
- **Rust crates must be in a workspace.** Sampo did not find ours until we added a root `Cargo.toml`.
- **Changelogs thank the commit author** by default. Set `show_acknowledgments = false` to stop that.
- **It is still 0.x**, so expect changes.

We did not test publishing.

## Alternatives

- [Knope]({filename}knope.md) also handles mixed languages and can combine change files with commit messages, but leaves publishing to you.
- [Changesets]({filename}changesets.md) or [Bumpy]({filename}bumpy.md) for JavaScript only.
- [release-please]({filename}release-please.md) covers many languages using commit messages.

## Maintenance Status

- Latest version: **0.28.0**
- Last release: **2026-12-21**
- GitHub stars: **245**
- Appears actively maintained.
- Repository: [bruits/sampo](https://github.com/bruits/sampo)

## Verdict

**Verdict: Situational**

The best match we have found for a repository that publishes to several registries and wants reviewed, hand-written notes. For a single language, a more established tool will be easier.

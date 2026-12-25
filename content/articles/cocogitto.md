Title: cocogitto
Seo_Description: cocogitto review: we ran cog 7.0.0 to check commits, bump versions and write a changelog in any language. Real output, a compare-link flaw, and alternatives.
Date: 2026-12-25
Slug: cocogitto
Ecosystem: Rust
Tags: conventional-commits, rust, cli, semantic-versioning, changelog-file, git-tags, monorepo, commit-linting, hands-on
Tool_URL: https://docs.cocogitto.io
Tool_Version: 7.0.0
Tool_Status: active
Experiment: examples/rust/cocogitto/
Summary: Single-binary Conventional Commits toolbox (`cog`): write and verify commits, bump versions, generate changelogs, and manage monorepos.

## Overview

cocogitto, whose command is `cog`, is a toolbox for teams that take [Conventional Commits]({filename}conventional-commits-trailers-release-notes.md) seriously. It writes commits, checks history, picks versions, generates changelogs and supports monorepos. It is written in Rust, but it is one binary that works for any language.

## Installation

```bash
cargo install --locked cocogitto
```

Prebuilt binaries are on the [releases page](https://github.com/cocogitto/cocogitto/releases).

## Configuration

cocogitto does not know about `package.json` or `Cargo.toml`. You tell it how to update versions with hooks, as in our `cog.toml`:

```toml
tag_prefix = "v"
pre_bump_hooks = ["sed -i 's/^VERSION=.*/VERSION={{version}}/' tipcalc.sh"]

[changelog]
path = "CHANGELOG.md"
template = "remote"
remote = "github.com"
repository = "tipcalc"
owner = "example"
```

That takes a little more work, but it is why the tool fits any project.

## Hands-on Findings

In [our experiment](https://github.com/matthewdeanmartin/the_changelog_ecosystem/tree/main/examples/rust/cocogitto), `cog bump --auto` chose 1.1.0 and then 2.0.0 correctly, ran the hook, committed and tagged.

Unlike most commit-based tools we tested, it **warned us** about the commit it could not use:

```text
Errored commit: 2cc2f5d9d3bb28ccee65e477260f772eb4f8763e <Experiment Bot>
	Commit message: 'tidy up wording'
	Error: Missing commit type separator `:`
```

It then carried on with the release. `cog check` fails on the same commit, so you can block it in CI. The changelog, with links shortened:

```markdown
## v1.1.0 - 2026-12-25
#### Features
- split the bill evenly among diners - (4d3b40f) - Experiment Bot
#### Bug Fixes
- (**output**) round totals to the cent - (6710592) - Experiment Bot
#### Miscellaneous Chores
- configure release tooling - (c381bff) - Experiment Bot
```

## Limitations

- **Comparison links can miss a commit.** Ours started at the first commit *after* the previous tag, not at the tag. For 2.0.0, that hid the only change in the release.
- **Breaking changes use an image badge** from shields.io, which is lost in plain text.
- **Chores are included by default.**
- **You maintain the version hooks.**

## Alternatives

- [Commitizen]({filename}commitizen.md) covers the same ground and updates version files for you.
- [git-cliff]({filename}git-cliff.md) is better if you only need a changelog.
- [release-plz]({filename}release-plz.md) also publishes Rust crates.

## Maintenance Status

- Latest version: **7.0.0**
- Last release: **2026-03-04**
- GitHub stars: **1,248**
- Appears actively maintained.
- Repository: [cocogitto/cocogitto](https://github.com/cocogitto/cocogitto)

## Verdict

**Verdict: Recommended**

A very good choice for enforcing Conventional Commits across projects in different languages. Check the comparison links in your first release.

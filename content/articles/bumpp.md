Title: bumpp
Seo_Description: bumpp review: we ran 12.3.0 to bump, commit and tag an npm package. It writes no changelog, so here is how to pair it with changelogen. Real output included.
Date: 2026-12-25
Slug: bumpp
Ecosystem: Node
Tags: node, npm-cli, semantic-versioning, git-tags, conventional-commits, version-bump, hands-on
Tool_URL: https://www.npmjs.com/package/bumpp
Tool_Version: 12.3.0
Tool_Status: active
Experiment: examples/node/bumpp/
Summary: Interactive version bumper for npm packages: choose a version, and it updates files, commits, tags and pushes. It does not write changelogs.

## Overview

`bumpp` does one thing: it asks which version you want next, then updates `package.json`, commits, tags and pushes. It is popular in the Vue and Vite community, usually alongside [changelogithub]({filename}changelogithub.md), which writes the GitHub release notes.

**It is not a changelog tool.** We include it because so many projects build their release process around it.

## Installation

```bash
npm install --save-dev bumpp
npx bumpp
```

Version 12.3.0 needs Node.js 22.18, 24.11, or 26 and newer.

## What It Does

- Shows recent commits and a menu of possible versions.
- Updates one `package.json`, or every one in a workspace with `--recursive`.
- Commits, tags and pushes, with each step optional.
- Runs a command between the bump and the commit with `--execute`.
- Picks the version from commit messages with `--release conventional`.
- Can open a release pull request with `--pr`.

## Hands-on Findings

In [our experiment](https://github.com/matthewdeanmartin/the_changelog_ecosystem/tree/main/examples/node/bumpp), `--release conventional` chose correctly each time: 1.1.0 for a feature and a fix, 2.0.0 for a `feat!` commit.

```text
$ bumpp --release conventional --yes --no-push --print-commits
4 Commits since the last version:

74e55f4        : tidy up wording
1e38897    fix (output): round totals to the cent
164067e   feat : split the bill evenly among diners
f08e048  chore : configure release tooling

✔ Updated /work/app/package.json to 1.1.0
✔ Git commit
✔ Git tag
```

### Adding a changelog

`--execute` can generate one before the commit, and `--all` includes it:

```bash
bumpp --all --execute "npx changelogen --output CHANGELOG.md"
```

This worked, with one flaw: the tag does not exist yet when the command runs, so [changelogen]({filename}changelogen.md) titled the section `v2.0.0...main` instead of `v2.0.1`.

## Limitations

- **No changelog.** You need a second tool.
- **It pushes by default.** Use `--no-push` while trying it out.
- **`--print-commits` hides the `!`.** Our breaking change was listed as a plain `feat`, although the version was right.
- **It does not publish to npm.** Most projects publish from CI when the tag arrives.

## Alternatives

- [changelogen]({filename}changelogen.md) bumps, writes the changelog and tags in one command.
- [release-it]({filename}release-it.md) is also interactive, and handles publishing.
- [commit-and-tag-version]({filename}commit-and-tag-version.md) produces a changelog out of the box.

## Maintenance Status

- Latest version: **12.3.0**
- Last release: **2026-09-03**
- GitHub stars: **970**
- Appears actively maintained.
- Repository: [made-in-common/bumpp](https://github.com/made-in-common/bumpp)

## Verdict

**Verdict: Situational**

A pleasant way to cut a release by hand when something else writes the notes. If you want a `CHANGELOG.md`, start with changelogen or commit-and-tag-version instead.

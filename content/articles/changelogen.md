Title: changelogen
Seo_Description: changelogen review: we ran 0.6.2 to bump, tag and write a changelog for an npm package. Real output, how it treats breaking changes, and alternatives.
Date: 2026-12-25
Slug: changelogen
Ecosystem: Node
Tags: conventional-commits, node, npm-cli, semantic-versioning, changelog-file, github-releases, git-tags, hands-on
Tool_URL: https://www.npmjs.com/package/changelogen
Tool_Version: 0.6.2
Tool_Status: active
Experiment: examples/node/changelogen/
Summary: Changelog generator from the UnJS team that reads Conventional Commits, bumps package.json and can sync GitHub releases.

## Overview

`changelogen` turns [Conventional Commits]({filename}conventional-commits-trailers-release-notes.md) into a tidy Markdown changelog. It comes from UnJS, the team behind much of the Nuxt ecosystem. With `--release`, it also bumps `package.json`, commits, tags and creates a GitHub release.

## Installation

No installation is needed to try it:

```bash
npx changelogen@latest
```

That prints the notes since the last tag and changes nothing.

## What It Does

- Prints or writes a changelog for any range of commits.
- `--bump` updates the version and `CHANGELOG.md`.
- `--release` also commits, tags and syncs a GitHub release.
- `changelogen gh release` publishes notes for versions already in the changelog.

It needs no configuration. Commit types, titles and the repository can be changed in `changelog.config` or `package.json`.

## Hands-on Findings

[Our experiment](https://github.com/matthewdeanmartin/the_changelog_ecosystem/tree/main/examples/node/changelogen) ran it with pushing and GitHub turned off:

```bash
changelogen --release --no-push --no-github
```

It chose 1.1.0 and then 2.0.0 correctly, without any setup. The first release:

```markdown
## v1.1.0

[compare changes](https://github.com/example/tipcalc/compare/v1.0.0...v1.1.0)

### 🚀 Enhancements

- Split the bill evenly among diners ([7536408](https://github.com/example/tipcalc/commit/7536408))

### 🩹 Fixes

- **output:** Round totals to the cent ([b65ffb6](https://github.com/example/tipcalc/commit/b65ffb6))

### 🏡 Chore

- Configure release tooling ([19d5bd5](https://github.com/example/tipcalc/commit/19d5bd5))

### ❤️ Contributors

- Experiment Bot <bot@example.invalid>
```

## Limitations

- **It printed the author's email address.** Offline, contributors appeared with their Git email. Use `--noAuthors` if that matters to you.
- **Breaking changes appear twice**, once under "Enhancements" and again under "Breaking Changes".
- **Chores are included by default.**
- **Badly formed commits are dropped silently.**
- **No release dates** appear in the headings.
- **Releases are slow.** Version 0.6.2 is from July 2025. Fixes were merged in September 2026 but had not been released when we checked.

## Alternatives

- [git-cliff]({filename}git-cliff.md) is more configurable and works outside Node.js.
- [changelogithub]({filename}changelogithub.md) writes similar notes to GitHub releases only.
- [commit-and-tag-version]({filename}commit-and-tag-version.md) has a more traditional changelog format.

## Maintenance Status

- Latest version: **0.6.2**
- Last release: **2025-07-06**
- GitHub stars: **1,262**
- Repository active; releases infrequent.
- Repository: [unjs/changelogen](https://github.com/unjs/changelogen)

## Verdict

**Verdict: Recommended with caveats**

The quickest route to a good-looking changelog for a single npm package. Turn off author emails if you need to, and pin the version, since it is still 0.x.

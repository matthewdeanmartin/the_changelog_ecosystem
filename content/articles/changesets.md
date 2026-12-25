Title: Changesets
Seo_Title: Changesets 3 review
Seo_Description: Changesets review, retested on version 3.2.0: what changed since v2, real monorepo output, the new exit code that can break CI, and alternatives.
Date: 2026-06-02
Modified: 2026-12-25
Slug: changesets
Ecosystem: Node
Tags: keep-a-changelog, monorepo, news-fragments, node, npm-cli, package-publishing, semantic-versioning, release-pr, changelog-file, file-based, npm-publish, hands-on
Tool_URL: https://www.npmjs.com/package/@changesets/cli
Tool_Version: 3.2.0
Tool_Status: active
Experiment: examples/node/changesets/
Summary: File-based release workflow for npm packages and monorepos. Version 3 fixes the biggest peer-dependency complaint and adds commands that work without prompts.

## Overview

Changesets is the standard choice for releasing JavaScript monorepos. Each pull request includes a small Markdown file that says which packages changed, how big the change is, and what users should know. At release time, those files become version bumps and changelog entries.

Because the decision lives in a file, reviewers can question it alongside the code. Nothing depends on commit messages.

We retested this review on version 3.2.0. Version 3 came out in August 2026.

## Installation

```bash
npm install --save-dev @changesets/cli
npx changeset init
```

Version 3 needs Node.js 22.11, 24, or 26 and newer. It no longer supports Yarn Classic.

## What Changed in Version 3

| Change | What it means for you |
|--------|------------------------|
| A peer dependency bump is now a patch, not a major | Fewer surprise major versions. If a peer change breaks your package, add a `major` changeset yourself |
| `changeset version` fails when there is nothing to release | Scheduled CI jobs may start failing. Add `--allow-no-changes` (3.2.0 and newer) |
| Private packages are not versioned by default | Set `privatePackages` if you relied on it |
| `changeset add --major`, `--minor` and `--patch` | You can add changesets from scripts |
| `changeset init` asks questions | It no longer works unattended |
| `changeset tag` is now `changeset git-tag` | Update your scripts |
| New `publish-plan` and `pack` commands | You can inspect and prepare a release before publishing |

## Configuration

`changeset init` writes `.changeset/config.json`. This is the one we used:

```json
{
  "changelog": "@changesets/cli/changelog",
  "commit": false,
  "access": "public",
  "baseBranch": "main"
}
```

Set `access` to `public` if you publish scoped packages for everyone. To link entries to pull requests, use the `@changesets/changelog-github` [changelog plugin]({filename}changesets-changelog-github.md). The [Changesets Action]({filename}changesets-action.md) opens the release pull request.

## Hands-on Findings

[Our experiment](https://github.com/matthewdeanmartin/the_changelog_ecosystem/tree/main/examples/node/changesets) released a single package twice, then a three-package monorepo.

### Adding a change without prompts

This was impossible in version 2:

```bash
changeset add --major @tipcalc/core --message "Split the bill by per-person weight."
```

### Dependents and peer dependencies

One major change to `core` gave this plan:

```text
Packages to be bumped:

- major
  - @tipcalc/core
- patch
  - @tipcalc/cli
  - @tipcalc/plugin
```

`cli` depends on `core`, and `plugin` has it as a peer dependency. Both received a patch and an updated `^2.0.0` range. Remember that raising a peer range to a new major version can still break people who use `plugin`, so decide whether it deserves a major of its own.

### The changelog

```markdown
# tipcalc

## 2.0.0

### Major Changes

- aabe2b7: Split the bill unevenly by per-person weight; output format changed

## 1.1.0

### Minor Changes

- 7ae525a: Split the bill evenly among a fixed number of diners
```

### The new exit code

```text
$ changeset version
No unreleased changesets found.
Exited with code 1
```

With `--allow-no-changes`, the same command succeeds.

## Limitations

- **People must remember the file.** Check for one in CI, or changes will ship without notes.
- **Headings have no dates**, and the default format shows bare commit hashes that are not links.
- **`init` failed without a terminal** in our container. In scripts, write the config file directly.
- **It is built for npm.** Other package types need extra work.

**Correction:** our earlier review said `changeset status` needs a remote branch. It only needs the configured base branch to exist locally. Our earlier test repository used `master` while the configuration said `main`.

## Alternatives

- [Bumpy]({filename}bumpy.md) is a newer tool with the same workflow and built-in CI commands.
- [Nx Release]({filename}nx-release.md) if you already use Nx.
- [Sampo]({filename}sampo.md) or [Knope]({filename}knope.md) for repositories that mix languages.
- [semantic-release]({filename}semantic-release.md) if you prefer commit messages to files.
- [release-it]({filename}release-it.md) is lighter for a single package.

## Maintenance Status

- Latest version: **3.2.0**
- Last release: **2026-12-11**
- GitHub stars: **12,641**
- Appears actively maintained.
- Repository: <a href="https://github.com/changesets/changesets" target="_blank" rel="noopener noreferrer">https://github.com/changesets/changesets</a>

## Verdict

**Verdict: Recommended (with caveats)**

Still our default recommendation for npm monorepos, and version 3 makes it better. If you are upgrading, check CI jobs that run `changeset version` and any peer dependencies first. For a single package, a lighter tool may suit you better.

Title: Nx Release
Seo_Title: Nx Release review for monorepo changelogs
Seo_Description: Nx Release review: we versioned a two-package npm monorepo with Nx 24. Real changelogs, how it handles dependents, and the default that stopped our major release.
Date: 2026-12-25
Slug: nx-release
Ecosystem: Node
Tags: monorepo, node, npm-cli, conventional-commits, semantic-versioning, changelog-file, package-publishing, version-plans, hands-on
Tool_URL: https://nx.dev/docs/guides/nx-release
Tool_Version: 24.2.1
Tool_Status: active
Experiment: examples/node/nx-release/
Summary: Versioning, changelogs and publishing built into the Nx monorepo platform, driven by conventional commits or version plan files.

## Overview

`nx release` is the release command inside [Nx](https://nx.dev), the monorepo build platform. It versions packages, writes changelogs, commits, tags and publishes. Because Nx already knows how your packages depend on each other, it can release them in the right order and bump the ones that depend on a change.

You can drive it from [Conventional Commits]({filename}conventional-commits-trailers-release-notes.md) or from version plans, which are small files that work much like [Changesets]({filename}changesets.md).

## Installation

```bash
npm install --save-dev nx @nx/js
```

## Configuration

We released two packages independently with this `nx.json`:

```json
{
  "release": {
    "projects": ["packages/*"],
    "projectsRelationship": "independent",
    "releaseTag": { "pattern": "{projectName}@{version}" },
    "version": { "conventionalCommits": true },
    "changelog": { "projectChangelogs": true }
  }
}
```

By default all packages share one version. Independent versions are opt-in.

## Hands-on Findings

[Our experiment](https://github.com/matthewdeanmartin/the_changelog_ecosystem/tree/main/examples/node/nx-release) has a `core` package and a `cli` package that depends on it. After a feature in `core`:

```text
@tipcalc/core  Applied semver relative bump "minor", derived from conventional commits data, to get new version 1.1.0
@tipcalc/cli   Applied semver relative bump "patch", because a dependency was bumped, to get new version 1.0.1
```

The logs explain every decision, and `--dry-run` shows the exact file changes. The dependent package gets a useful entry of its own:

```markdown
## 1.0.1 (2026-12-25)

### 🧱 Updated Dependencies

- Updated @tipcalc/core to 1.1.0
```

Breaking changes get a separate "⚠️ Breaking Changes" section.

### The major release that would not go out

Our next commit was `feat(core)!:`. Nx refused to release:

```text
"preserveMatchingDependencyRanges" is enabled for "dependencies" and the new
version "^2.0.0" is outside the current range for "@tipcalc/core" in manifest
"packages/cli/package.json". Please update the range before releasing.
```

It stopped before changing any files, which is the safe way to fail. Setting `"preserveMatchingDependencyRanges": false` under `version` let it rewrite the range, and 2.0.0 went out.

## Limitations

- **Major bumps can stop the release** until you update dependency ranges or change that setting.
- **You adopt Nx to get it.** It is a lot of tooling if you only want changelogs.
- **`--yes` and `--skip-publish` cannot be combined.** Use `--skip-publish` alone in scripts.
- **Shared versions are the default.** Decide on independent versions before your first release.

## Alternatives

- [Changesets]({filename}changesets.md) is the usual choice for monorepos that do not use Nx.
- [Lerna]({filename}lerna.md) is maintained by the same organisation and has a smaller release command.
- [Bumpy]({filename}bumpy.md) is a newer file-based option.

## Maintenance Status

- Latest version: **24.2.1**
- Last release: **2026-12-23**
- GitHub stars: **29,536** (for all of Nx)
- Appears actively maintained.
- Repository: [nrwl/nx](https://github.com/nrwl/nx)

## Verdict

**Verdict: Recommended with caveats**

If you already use Nx, use this: it knows your dependency graph and explains itself well. Do not adopt Nx just for its changelogs. Changesets does that job with far less to install.

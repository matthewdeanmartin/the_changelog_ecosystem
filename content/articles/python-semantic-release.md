Title: python-semantic-release
Seo_Description: python-semantic-release review: we ran 10.7.0 to version, tag and write a changelog from commits. Real output, risky defaults, and how it compares to Commitizen.
Date: 2026-12-25
Slug: python-semantic-release
Ecosystem: Python
Tags: conventional-commits, python, python-cli, semantic-versioning, changelog-file, git-tags, ci-cd, github-integration, package-publishing, hands-on
Tool_URL: https://pypi.org/project/python-semantic-release/
Tool_Version: 10.7.0
Tool_Status: active
Experiment: examples/python/python-semantic-release/
Summary: Fully automated versioning, changelog and release tool for Python projects, driven by commit messages and designed to run in CI.

## Overview

`python-semantic-release` (PSR) brings the [semantic-release]({filename}semantic-release.md) idea to Python: merge to the main branch, and CI works out the version from commit messages, updates the changelog, tags, and creates a GitHub, GitLab, Gitea or Bitbucket release. It is a separate project from the Node.js tool, not a wrapper around it.

## Installation

```bash
pip install python-semantic-release
```

Most projects run it through its GitHub Action.

## What It Does

- `semantic-release version` picks the version, updates files, writes the changelog, commits, tags, pushes and creates a release.
- `semantic-release changelog` regenerates the changelog.
- `semantic-release publish` uploads built files to an existing release.
- Supports prerelease branches, a build command and custom changelog templates.

## Configuration

A minimal configuration was enough:

```toml
[tool.semantic_release]
version_toml = ["pyproject.toml:project.version"]
```

## Hands-on Findings

In [our experiment](https://github.com/matthewdeanmartin/the_changelog_ecosystem/tree/main/examples/python/python-semantic-release) we turned off everything that touches the network:

```bash
semantic-release version --no-push --no-vcs-release
```

It moved 1.0.0 to 1.1.0 for a feature and a fix, then to 2.0.0 for a `feat!` commit, updating `pyproject.toml` each time:

```markdown
# CHANGELOG

<!-- version list -->

## v1.1.0 (2026-12-25)

### Bug Fixes

- **output**: Round totals to the cent
  ([`423d8b1`](https://github.com/example/tipcalc/commit/423d8b1bbf2badab423575e347c82c4ec912877d))

### Chores

- Configure release tooling
  ([`9abcd5d`](https://github.com/example/tipcalc/commit/9abcd5d495abe63cd35849980004663e873c75da))

### Features

- Split the bill evenly among diners
  ([`8eeebfa`](https://github.com/example/tipcalc/commit/8eeebfa609f3eb787dfd3b7af79e8022630e92fe))
```

`--noop` is the best feature for new users. It prints every Git command and file change a real run would make, including the release notes.

With nothing to release it says so and exits normally, which is easier on CI than a failure.

## Limitations

- **The default is a real release.** Plain `semantic-release version` pushes to the remote and creates a hosted release. Try `--noop` first.
- **Chores appear in the changelog.** Our "configure release tooling" commit was published to users. Exclude such commits in the configuration.
- **Breaking changes are not labelled.** The `feat!` commit was listed under "Features" with no warning.
- **Badly formed commits are dropped silently.** "tidy up wording" is missing from the changelog.
- **No review step.** Notes go from commit to published release without anyone editing them.

## Alternatives

- [Commitizen]({filename}commitizen.md) uses the same commit rules but leaves pushing and publishing to you.
- [release-please]({filename}release-please.md) opens a release pull request, so a person can check it first.
- [towncrier]({filename}towncrier.md) and [scriv]({filename}scriv.md) use hand-written notes.

## Maintenance Status

- Latest version: **10.7.0**
- Last release: **2026-09-22**
- GitHub stars: **1,086**
- Appears actively maintained.
- Repository: [python-semantic-release/python-semantic-release](https://github.com/python-semantic-release/python-semantic-release)

## Verdict

**Verdict: Recommended with caveats**

A strong choice when every merge to main should be able to release itself and the team writes disciplined commits. If you want to check the notes before users see them, use Commitizen or release-please instead.

Title: Commitizen
Seo_Description: Commitizen review: we ran cz 4.21.1 to check commits, bump versions and generate a changelog from Conventional Commits. Real output, limits and alternatives.
Date: 2026-12-25
Slug: commitizen
Ecosystem: Python
Tags: conventional-commits, python, python-cli, semantic-versioning, changelog-file, git-tags, pre-commit, commit-linting, hands-on
Tool_URL: https://pypi.org/project/commitizen/
Tool_Version: 4.21.1
Tool_Status: active
Experiment: examples/python/commitizen/
Summary: Python CLI (`cz`) that enforces Conventional Commits, bumps the version, and generates a changelog in one command.

## Overview

Commitizen covers three linked jobs: helping people write [Conventional Commits]({filename}conventional-commits-trailers-release-notes.md), rejecting commits that do not follow the rules, and using those commits to choose a version and write the changelog. The command is `cz`.

It is written in Python but works in any Git repository. Do not confuse it with the JavaScript `commitizen` package (`git cz`), which only helps write messages.

## Installation

```bash
uv tool install commitizen
# or: pipx install commitizen
cz init
```

Version 4.21.1 needs Python 3.11 or newer.

## What It Does

- `cz commit` prompts for a well-formed commit message.
- `cz check` validates messages, usually from a `commit-msg` hook or in CI.
- `cz bump` picks the next version, updates files, commits and tags.
- `cz changelog` generates or updates `CHANGELOG.md`.
- Supports PEP 440 and SemVer, prereleases, custom commit rules and changelog templates.

It does not publish packages or create GitHub releases.

## Configuration

Our whole configuration, in `pyproject.toml`:

```toml
[tool.commitizen]
name = "cz_conventional_commits"
version_provider = "pep621"
tag_format = "v$version"
update_changelog_on_bump = true
```

`version_provider = "pep621"` keeps the version in `project.version`, so there is no second copy to maintain.

## Hands-on Findings

We ran [this experiment](https://github.com/matthewdeanmartin/the_changelog_ecosystem/tree/main/examples/python/commitizen) against a small Python app with a feature, a fix and one commit that broke the rules.

```text
$ cz bump --changelog --yes
bump: version 1.0.0 → 1.1.0
tag to create: v1.1.0
increment detected: MINOR
```

A later `feat!:` commit correctly produced 2.0.0. The changelog, trimmed to the two releases it made:

```markdown
## v2.0.0 (2026-12-25)

### Feat

- split the bill unevenly by weight

## v1.1.0 (2026-12-25)

### Feat

- split the bill evenly among diners

### Fix

- **output**: round totals to the cent
```

It also backfilled a `v1.0.0` section from the existing tag. `cz check` rejected the message "tidy up wording" with exit code 14 and printed the expected pattern.

## Limitations

- **Breaking changes are not marked.** In the default changelog, our `feat!` commit appears under "Feat" like any other feature. Only the version number hints that it breaks anything.
- **Badly formed commits vanish quietly.** "tidy up wording" was left out of the changelog without a warning. Use `cz check` if you need to catch those.
- **Nothing to release is an error.** `cz bump` exits with code 21 when no commit qualifies, so CI has to handle that case.
- **The changelog is only as good as the commits.** There is no step for editing entries before release.

## Alternatives

- [python-semantic-release]({filename}python-semantic-release.md) also publishes, and is designed to run unattended in CI.
- [git-cliff]({filename}git-cliff.md) gives you far more control over changelog layout, but does not manage commits.
- [cocogitto]({filename}cocogitto.md) is the closest equivalent as a standalone binary.
- [towncrier]({filename}towncrier.md) suits teams that would rather write notes than derive them from commits.

## Maintenance Status

- Latest version: **4.21.1**
- Last release: **2026-12-23**
- GitHub stars: **3,563**
- Appears actively maintained.
- Repository: [commitizen-tools/commitizen](https://github.com/commitizen-tools/commitizen)

## Verdict

**Verdict: Recommended**

The best starting point for a Python project that already uses Conventional Commits, or wants to start. One tool covers the rules, the version and the changelog, with very little configuration. Pair it with a publishing step, and customise the template if readers need to spot breaking changes.

Title: keepachangelog-manager-fork
Seo_Title: keepachangelog-manager-fork (kaclm) review
Seo_Description: Review of keepachangelog-manager-fork 6.13.0 (kaclm), a Python CLI to edit, validate and release Keep a Changelog files. Real output, limits and alternatives.
Date: 2026-06-02
Modified: 2026-12-25
Slug: keepachangelog-manager
Ecosystem: Python
Tags: keep-a-changelog, python, python-cli, validation, release-notes, github-integration, ci-cd, multi-component, hands-on
Tool_URL: https://pypi.org/project/keepachangelog-manager-fork/
Tool_Version: 6.13.0
Tool_Status: active
Experiment: examples/python/keepachangelog-manager/
Summary: Keep a Changelog workflow CLI (`kaclm`) for editing, validating and releasing CHANGELOG.md, with tasks, fragments, history backfill, monorepo components, GitHub/GitLab releases and a desktop GUI.

**Disclosure:** the author of this site maintains `keepachangelog-manager-fork`. This is a review of our own tool, so weigh the verdict accordingly. The output below comes from a [reproducible experiment](https://github.com/matthewdeanmartin/the_changelog_ecosystem/tree/main/examples/python/keepachangelog-manager), and the limitations and alternatives are listed so you can check our reasoning.

## Overview

`keepachangelog-manager-fork` is a Python command-line tool for projects that keep a hand-written `CHANGELOG.md` in [Keep a Changelog]({filename}keep-a-changelog.md) format. The command is `kaclm`. It adds entries to `[Unreleased]`, validates the file, works out the next version, turns `[Unreleased]` into a dated release, and publishes the result as a GitHub or GitLab release.

It is the maintained fork of `keepachangelog-manager`. The original [`tomtom-international/keepachangelog-manager`](https://github.com/tomtom-international/keepachangelog-manager) is archived. On PyPI, install the package whose name ends in `-fork`.

## Installation

```bash
uv tool install keepachangelog-manager-fork
# or
pip install keepachangelog-manager-fork
```

Version 6.13.0 needs Python 3.11 or newer. Two equivalent commands are installed: `kaclm` and the longer `changelogmanager`. The older `keepachangelog-manager` and `kacl-gui` commands are deprecated. `kacl-cli` belongs to a different project, [python-kacl]({filename}python-kacl.md).

## What It Does

| Job | Commands |
|-----|----------|
| Edit `[Unreleased]` | `create`, `add`, `edit`, `remove` |
| Check and repair the file | `validate`, `validate --fix`, `validate --strict` |
| Stage work before it is released | `tasks` (`TASKS.md` or `tickets/`), `fragments` |
| Reconstruct history | `backfill` from tags, commits, GitHub releases, GitHub PRs or PyPI; `from-commits` |
| Version and release | `version`, `release --bump-versions` |
| Automate releases in CI | `release-bump`, `release-verify`, `release-rollback` |
| Publish | `github-release`, `github-pr`, `gitlab-release` |
| Manage several packages | `components`, `--component` |
| Export | `to-json`, `to-html` |
| Edit without the terminal | `gui` (Tkinter) |

Versions can follow SemVer, PEP 440, CalVer, or no scheme at all.

## Quick Start

```bash
kaclm create
kaclm add --change-type added --message "Support dark mode"
kaclm validate
kaclm version --reference future        # preview the next version
kaclm release --bump-versions --dry-run
kaclm release --bump-versions --yes
```

`--bump-versions` updates the version in `pyproject.toml` and Python source files as part of the release.

## Monorepos and Non-Python Packages

A single changelog needs no configuration. For several packages, declare components in `changelogmanager.toml` (or under `[tool.changelogmanager]` in `pyproject.toml`). Each has its own changelog, tasks, version files and tag names:

```toml
[versioning]
scheme = "semver"

[[components]]
name = "api"
changelog = "api/CHANGELOG.md"
tasks_file = "api/TASKS.md"
match = ["api/**"]
version_files = ["api/pyproject.toml"]
tag_template = "api-v{version}"

[[components]]
name = "web"
changelog = "web/CHANGELOG.md"
tasks_file = "web/TASKS.md"
match = ["web/**"]
version_files = ["web/package.json"]
tag_template = "web-v{version}"
```

Version files can be Python, Node.js, Rust or Tauri manifests. The repository does not have to contain a Python package, although you still need Python to run the tool.

## Hands-on Findings

We ran 6.13.0 from PyPI in a `python:3.12-slim` container on 2026-12-25. The script takes a small app through three releases, lets the tool pick a fourth version, then sets up the two-package repository shown above.

### Letting the tool choose the version

After 3.0.0, we added one `Fixed` entry and asked for the next version:

```text
--- kaclm version --reference future ---
3.0.1
--- kaclm release --bump-versions --yes ---
Released 3.0.1
Bumped version in /work/app/pyproject.toml
Bumped version in /work/app/tipcalc/__init__.py
```

The changelog it wrote is plain Keep a Changelog Markdown:

```markdown
## [3.0.1] - 2026-12-25
### Fixed
- Reject a negative bill amount.

## [3.0.0] - 2026-12-25
### Added
- Split the bill unevenly using per-person weights; output now lists each diner's share.
```

### Releasing one package from a monorepo

We completed a task for `web`, promoted it into that package's changelog and released it. The `api` package was not touched:

```text
Promoted 1 task(s)
Released 0.5.0
Bumped version in /work/mono/web/package.json
web/package.json:  "version": "0.5.0"
api/pyproject.toml:version = "1.0.0"
```

### Repairing a malformed file

`validate --fix` repaired a heading without brackets, a lowercase change type and a duplicate entry:

```text
fixed: Line 3: Added brackets around release version
fixed: Line 4: Changed '### added' to '### Added'
fixed: Removed duplicate entry under 'added' in version '1.0.0': 'a'
Validation: resolved all 2 problem(s).
```

With a `### Bug fixes` heading, which is not a Keep a Changelog type, it stopped with an error and left the whole file unchanged, including the parts it could have repaired.

## Limitations

- **`--fix` is all or nothing.** One heading it cannot map blocks every other repair. Expect some manual cleanup when adopting it on an old, free-form changelog.
- **There is no `--version` flag.** `kaclm --version` exits with a usage error. Use `pip show keepachangelog-manager-fork`.
- **`[Unreleased]` disappears after a release.** The next `add` recreates it. This matters if another tool requires the heading to be present.
- **New changelogs have no comparison links.** Our run produced none. The tool keeps links up to date once a changelog already uses them.
- **Avoid `--bump-versions` before 6.9.0.** Earlier versions could rewrite version strings in packages installed inside the project's virtual environment. The [changelog](https://github.com/matthewdeanmartin/keepachangelog-manager/blob/main/CHANGELOG.md) records the fix.
- **The GUI needs Tkinter.** It is missing from slim Docker images and some Linux Python packages.
- **It is a young fork with few users.** It has one main maintainer, 2 GitHub stars and frequent releases. Pin the version in CI.

## Alternatives

| If you want | Consider |
|-------------|----------|
| Release notes generated from commits | [git-cliff]({filename}git-cliff.md) |
| Fully automatic releases from Conventional Commits | [semantic-release]({filename}semantic-release.md) or [release-please]({filename}release-please.md) |
| News fragments only, in an established Python tool | [towncrier]({filename}towncrier.md) or [scriv]({filename}scriv.md) |
| A smaller Keep a Changelog validator and CLI | [python-kacl]({filename}python-kacl.md) |
| A Python library for reading changelogs | [keepachangelog]({filename}keepachangelog.md) |

See all [Python changelog tools]({filename}../pages/python.md), or try the [decision helper]({filename}../pages/decision-helper.md).

## Maintenance Status

- Latest version: **6.13.0**
- Last release: **2026-12-24**
- GitHub stars: **2**
- License: Apache-2.0
- Source: [matthewdeanmartin/keepachangelog-manager](https://github.com/matthewdeanmartin/keepachangelog-manager)
- Documentation: [keepachangelog-manager.readthedocs.io](https://keepachangelog-manager.readthedocs.io/en/latest/)
- Product page: [matthewdeanmartin.github.io/keepachangelog-manager](https://matthewdeanmartin.github.io/keepachangelog-manager/)

Since our previous review of 5.2.0, the main additions are PEP 440 and CalVer support, history backfill, tasks and fragments, strict validation, independent monorepo releases, failed-release recovery, and version files for Node.js, Rust and Tauri.

## Verdict

**Verdict: Recommended with caveats**

Choose `keepachangelog-manager-fork` if people write your changelog and you want tooling around that file: validation in CI, staged tasks, version bumps and published releases. It is most useful when you would otherwise maintain those steps as shell scripts.

Skip it if you want release notes derived from commits, if you only need a parser, or if you need a tool with a large user base. And since we maintain it, try one of the alternatives above before you decide.

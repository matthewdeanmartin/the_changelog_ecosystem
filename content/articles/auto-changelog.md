Title: auto-changelog
Seo_Title: auto-changelog review
Date: 2026-05-31
Modified: 2026-12-25
Slug: auto-changelog
Ecosystem: Node
Tags: backfill, conventional-commits, git-tags, node, npm-cli, templates
Tool_URL: https://www.npmjs.com/package/auto-changelog
Tool_Version: 2.7.0
Tool_Status: active
Summary: Command-line tool that generates changelogs from git tags and commit history.



## Overview

`auto-changelog` is a simple Node CLI for generating a `CHANGELOG.md` from git tags, commits, and optionally GitHub metadata. It is useful for backfilling a changelog in an older repository or maintaining a lightweight generated log.

The project is mature and, after a quiet 2025, actively maintained again. New projects should still compare it with `git-cliff`, `conventional-changelog`, or release-it plugins before adopting it.

## Installation

```bash
npm install --save-dev auto-changelog
```

## What It Does

- Generates changelog entries from git tags and commit history.
- Can backfill older releases.
- Supports templates for changing output style.
- Can link commits, issues, and compare URLs for GitHub-hosted projects.
- Can write directly to `CHANGELOG.md`.

## Configuration

Configuration can be expressed as CLI flags or in `package.json`. A minimal setup is often just an npm script:

```json
{
  "scripts": {
    "changelog": "auto-changelog -p"
  },
  "auto-changelog": {
    "output": "CHANGELOG.md",
    "template": "keepachangelog",
    "unreleased": true,
    "commitLimit": false
  }
}
```

First-run setup is low. The main tuning is choosing template, tag range, and commit filtering.

## Output Quality

Output is tag-and-commit driven:

```markdown
## [v1.1.0](https://github.com/example/demo/compare/v1.0.0...v1.1.0) - 2026-12-25

### Commits

- fix: second change [`882e2d6`](https://github.com/example/demo/commit/882e2d6bcd594d19f34fcae7a7ce6dff3aacb7ba)
```

That is real output from 2.7.0 on a two-tag test repository, using `--template keepachangelog --commit-limit false`. Commit subjects are copied as written: the `fix:` prefix stays, and entries go under "Commits" rather than Keep a Changelog types such as "Fixed".

It is readable for simple projects, but it can feel mechanical compared with Changesets or hand-maintained Keep a Changelog entries.

## Ecosystem Fit

`auto-changelog` fits older npm-script workflows and quick changelog backfills. It does not own versioning, publishing, or release PRs.

It is a focused utility rather than a release platform.

## Maintenance Status

- Latest version: **2.7.0**
- Last release: **2026-09-25**
- Appears actively maintained: five releases in 2026, with commits as recent as December.
- Repository: <a href="https://github.com/CookPete/auto-changelog" target="_blank" rel="noopener noreferrer">https://github.com/CookPete/auto-changelog</a>

An earlier version of this review called the tool unmaintained. That was wrong: releases resumed in May 2026.

## Verdict

**Verdict: Situational**

Use `auto-changelog` for simple generated changelogs or backfills. For automated release workflows, prefer tools that also handle versioning and publishing.

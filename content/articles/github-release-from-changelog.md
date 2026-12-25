Title: github-release-from-changelog
Date: 2026-05-31
Modified: 2026-12-25
Slug: github-release-from-changelog
Ecosystem: Node
Tags: github-integration, node, npm-cli, github-releases, changelog-to-release-notes
Tool_URL: https://www.npmjs.com/package/github-release-from-changelog
Tool_Version: 3.0.0
Tool_Status: mature
Summary: CLI that extracts the relevant changelog section and creates/updates a GitHub Release for a tag.



## Overview

`github-release-from-changelog` is a small CLI for projects that already maintain a changelog and want to publish one version section to GitHub Releases. It does not generate changelog prose; it extracts the relevant text and sends it to GitHub.

That makes it a narrow bridge between manual changelog discipline and GitHub Release publication.

## Installation

```bash
npm install --save-dev github-release-from-changelog
```

## What It Does

- Reads a changelog file.
- Finds the section matching the `version` in `package.json`.
- Creates or updates the corresponding GitHub Release.
- Keeps release body text aligned with `CHANGELOG.md`.

## Configuration

There are three options: `--filename`, `--dryRun` and `--debug`. The version and repository come from `package.json`, and authentication from `GITHUB_TOKEN`:

```bash
GITHUB_TOKEN="$GITHUB_TOKEN" \
  github-release-from-changelog --filename CHANGELOG.md --dryRun
```

The version must already have a matching Git tag. Version 3 needs Node.js 18 or newer. The tool stops with an error if there is no `package.json`, so it suits npm projects only.

First-run setup is low if the changelog format is predictable and GitHub authentication is already available.

## Output Quality

Output quality is entirely inherited from the source changelog:

```markdown
## 2.1.1 - 2026-05-31

### Fixed

- Publish the exact changelog section as the GitHub release body.
```

That is a strength when the changelog is curated, and a weakness if the changelog is inconsistent.

## Ecosystem Fit

This fits older npm workflows where `CHANGELOG.md` is the release source of truth. Modern GitHub projects may instead use GitHub's generated release notes, Release Drafter, changelogithub, or release-it.

It is intentionally not a versioning or publishing tool.

## Maintenance Status

- Latest version: **3.0.0**
- Last release: **2026-06-02**
- Maintained, but quiet: 3.0.0 was the first release in more than six years. It fixed dependency security advisories and dropped old Node.js versions without changing the CLI.
- Repository: <a href="https://github.com/MoOx/github-release-from-changelog" target="_blank" rel="noopener noreferrer">https://github.com/MoOx/github-release-from-changelog</a>

## Verdict

**Verdict: Situational**

Use it for npm projects that keep a hand-written changelog and want each version published as a GitHub Release. Choose a more active tool if you need regular updates or anything beyond that one step.

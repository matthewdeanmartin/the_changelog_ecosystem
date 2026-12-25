Title: auto (Intuit)
Seo_Title: auto (Intuit) release tool review
Seo_Description: auto review: Intuit’s release tool picks versions from pull request labels, not commits. What it does, what we could test, and how it compares to alternatives.
Date: 2026-12-25
Slug: intuit-auto
Ecosystem: Node
Tags: node, npm-cli, semantic-versioning, github-integration, github-releases, pull-request-labels, ci-cd, changelog-file, package-publishing, hands-on
Tool_URL: https://www.npmjs.com/package/auto
Tool_Version: 11.3.6
Tool_Status: active
Experiment: examples/node/auto/
Summary: Release tool from Intuit that uses GitHub pull request labels, rather than commit messages, to choose versions and write changelogs.

## Overview

`auto` asks for a label on each pull request instead of a special commit message. Labels such as `major`, `minor` and `patch` decide the version, and pull request titles become the changelog. Contributors never have to learn a commit format.

The main command, `auto shipit`, looks at where it is running. On the main branch it makes a release; on a pull request in CI it can publish a temporary "canary" version for testing.

**This review is only partly hands-on.** `auto` needs a real GitHub repository with labelled pull requests, so we could not run a full release in our offline test.

## Installation

```bash
npm install --save-dev auto
npx auto init
npx auto create-labels
```

## Configuration

```json
{
  "plugins": ["npm"],
  "owner": "example",
  "repo": "tipcalc"
}
```

Plugins cover npm and other package managers, chat announcements and more.

## Hands-on Findings

[Our experiment](https://github.com/matthewdeanmartin/the_changelog_ecosystem/tree/main/examples/node/auto) checked what works without GitHub access. The answer is very little: even a dry run of the changelog needs a token.

```text
$ auto changelog --dry-run
✖  error     No GitHub was found. Make sure it is available on process.env.GH_TOKEN.
```

With an invalid token, it failed when it called the GitHub API. You cannot preview a release offline, as you can with most tools on this site.

## Limitations

- **GitHub is required** for every useful command.
- **A forgotten label defaults to a patch release**, according to its own help text. Use `auto pr-check` to require one.
- **Development has slowed.** The last release was in November 2025, with only a few commits in 2026.
- **It releases without a review step** once a pull request is merged.

## Alternatives

- [Release Drafter]({filename}release-drafter.md) also uses labels, and leaves a draft for you to publish.
- [GitHub's generated release notes]({filename}github-automatically-generated-release-notes.md) group pull requests by label with no extra tool.
- [Changesets]({filename}changesets.md) puts the version decision in a file, not a label.

## Maintenance Status

- Latest version: **11.3.6**
- Last release: **2025-11-14**
- GitHub stars: **2,498**
- Maintained at a slow pace; not archived.
- Repository: [intuit/auto](https://github.com/intuit/auto)

## Verdict

**Verdict: Situational**

Worth considering if your team lives in GitHub pull requests, dislikes commit conventions, and wants canary builds. If you only want notes grouped by label, Release Drafter or GitHub's own feature is simpler.

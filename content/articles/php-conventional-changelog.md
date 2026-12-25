Title: php-conventional-changelog
Seo_Description: php-conventional-changelog review: we ran 1.20.0 to bump composer.json, tag and write a changelog from commits. Real output, one surprise, and alternatives.
Date: 2026-12-25
Slug: php-conventional-changelog
Ecosystem: PHP
Tags: conventional-commits, php, cli, semantic-versioning, changelog-file, git-tags, hands-on
Tool_URL: https://packagist.org/packages/marcocesarato/php-conventional-changelog
Tool_Version: 1.20.0
Tool_Status: active
Experiment: examples/php/php-conventional-changelog/
Summary: Composer package that writes a changelog from Conventional Commits, updates composer.json, commits and tags. No Node.js required.

## Overview

`php-conventional-changelog` lets a PHP project generate a changelog and cut a release without adding Node.js. It reads [Conventional Commits]({filename}conventional-commits-trailers-release-notes.md), picks the next version, updates `composer.json` and `CHANGELOG.md`, then commits and tags.

## Installation

```bash
composer require --dev marcocesarato/php-conventional-changelog
```

The project also provides a GitHub Action.

## Configuration

None is required. A `.changelog` PHP file can change types, headings and hooks. Composer scripts make it convenient:

```json
{
  "scripts": {
    "changelog": "conventional-changelog",
    "release": "conventional-changelog --commit"
  }
}
```

## Hands-on Findings

[Our experiment](https://github.com/matthewdeanmartin/the_changelog_ecosystem/tree/main/examples/php/php-conventional-changelog) ran `conventional-changelog --commit` with no configuration. It released 1.1.0, then 2.0.0 for a `feat!` commit, and updated `composer.json` both times:

```markdown
## [2.0.0](https://github.com/example/tipcalc/compare/v1.1.0...v2.0.0) (2026-12-25)

### ⚠ BREAKING CHANGES

* Split the bill unevenly by weight ([619e27](https://github.com/example/tipcalc/commit/619e2772f7c5fee76ccfe189495b906def3dc948))

---

## [1.1.0](https://github.com/example/tipcalc/compare/v1.0.0...v1.1.0) (2026-12-25)

### Features

* Split the bill evenly among diners ([38b5bf](https://github.com/example/tipcalc/commit/38b5bfbada65d705ec2736b6cc77917f110dce08))
```

The defaults are good: breaking changes have their own section, chores are left out, and the comparison links are correct.

## Limitations

- **It can release nothing.** After a single `chore:` commit, it tagged 2.0.1 with no changes listed, even with `--no-change-without-commits`. Check for user-facing commits before running it on a schedule.
- **Badly formed commits are dropped silently.**
- **Scopes become extra headings.** One scoped fix added an "Output" subheading, which gets noisy with many scopes.
- **It does not create GitHub releases.** You push the tag and publish the notes yourself.
- **It is licensed under GPL-3.0.** That is rarely a problem for a development tool, but check your company's policy.

## Alternatives

- [git-cliff]({filename}git-cliff.md) works in any language, with much more control over the output.
- [release-please]({filename}release-please.md) supports PHP and opens a release pull request.
- [Sampo]({filename}sampo.md) lists Packagist support and uses reviewed change files.

## Maintenance Status

- Latest version: **1.20.0**
- Last release: **2026-12-04**
- GitHub stars: **252**
- Appears actively maintained.
- Repository: [marcocesarato/php-conventional-changelog](https://github.com/marcocesarato/php-conventional-changelog)

## Verdict

**Verdict: Recommended with caveats**

The most natural choice for a PHP team that writes Conventional Commits and wants everything installed through Composer. Guard against empty releases if you automate it.

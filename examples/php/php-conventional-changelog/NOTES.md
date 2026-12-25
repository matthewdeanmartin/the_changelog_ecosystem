# php-conventional-changelog experiment notes

Status: complete

- Base image: `php:8.4-cli`
- Run date: 2026-12-25
- Review: `content/articles/php-conventional-changelog.md`

## Findings

- **It can release nothing.** After a single `chore:` commit, it tagged 2.0.1 with no changes listed, even with `--no-change-without-commits`. Check for user-facing commits before running it on a schedule.
- **Badly formed commits are dropped silently.**
- **Scopes become extra headings.** One scoped fix added an "Output" subheading, which gets noisy with many scopes.
- **It does not create GitHub releases.** You push the tag and publish the notes yourself.
- **It is licensed under GPL-3.0.** That is rarely a problem for a development tool, but check your company's policy.

## Transcript

````text
==================== STAGE 1: v1.0.0 code, NO changelog ====================

(no CHANGELOG.md)

==================== STAGE 2: configure the tool ====================

versions : * 1.20.0

==================== STAGE 3: a feature, a fix and a non-conventional commit ====================

==================== STAGE 4a: minor release ====================

$ conventional-changelog --commit

conventional-changelog 1.20.0
=============================

Checking environment requirements
 ✓ Commands executions enabled
 ✓ Git detected correctly
 ✓ Git version detected: 2.47.3
 ✓ Valid git worktree directory: /work/app
 ✓ Valid git remote repository url: https://github.com/example/tipcalc

Generating changelog

Summary
-------

 * 1 New features
 * 1 Bugs and issues resolution

 [OK] Changelog generated!

 > Changelog file: CHANGELOG.md

 [OK] Release committed!

 [OK] Release tagged with success! New version: v1.1.0

----- CHANGELOG.md -----
<!-- BEGIN HEADER -->
# Changelog

All notable changes to this project will be documented in this file.
<!-- END HEADER -->

## [1.1.0](https://github.com/example/tipcalc/compare/v1.0.0...v1.1.0) (2026-12-25)

### Features

* Split the bill evenly among diners ([38b5bf](https://github.com/example/tipcalc/commit/38b5bfbada65d705ec2736b6cc77917f110dce08))

### Bug Fixes

##### Output

* Round totals to the cent ([1a1a9a](https://github.com/example/tipcalc/commit/1a1a9a1e14964ab0a162d94fc3893ba7e05e3825))

---

------------------------

==================== STAGE 4b: breaking change, major release ====================

$ conventional-changelog --commit

conventional-changelog 1.20.0
=============================

Checking environment requirements
 ✓ Commands executions enabled
 ✓ Git detected correctly
 ✓ Git version detected: 2.47.3
 ✓ Valid git worktree directory: /work/app
 ✓ Valid git remote repository url: https://github.com/example/tipcalc

Generating changelog

Summary
-------

 * 1 Code changes that potentially causes other components to fail

 [OK] Changelog generated!

 > Changelog file: CHANGELOG.md

 [OK] Release committed!

 [OK] Release tagged with success! New version: v2.0.0

----- CHANGELOG.md -----
<!-- BEGIN HEADER -->
# Changelog

All notable changes to this project will be documented in this file.
<!-- END HEADER -->

## [2.0.0](https://github.com/example/tipcalc/compare/v1.1.0...v2.0.0) (2026-12-25)

### ⚠ BREAKING CHANGES

* Split the bill unevenly by weight ([619e27](https://github.com/example/tipcalc/commit/619e2772f7c5fee76ccfe189495b906def3dc948))

---

## [1.1.0](https://github.com/example/tipcalc/compare/v1.0.0...v1.1.0) (2026-12-25)

### Features

* Split the bill evenly among diners ([38b5bf](https://github.com/example/tipcalc/commit/38b5bfbada65d705ec2736b6cc77917f110dce08))

### Bug Fixes

##### Output

* Round totals to the cent ([1a1a9a](https://github.com/example/tipcalc/commit/1a1a9a1e14964ab0a162d94fc3893ba7e05e3825))

---

------------------------
{
    "name": "example/tipcalc",
    "version": "2.0.0",
    "description": "Tip calculator"
}96be46d chore(release): 2.0.0
619e277 feat!: split the bill unevenly by weight
036bd79 chore(release): 1.1.0
58010da tidy up wording
$ conventional-changelog --commit --no-change-without-commits

conventional-changelog 1.20.0
=============================

Checking environment requirements
 ✓ Commands executions enabled
 ✓ Git detected correctly
 ✓ Git version detected: 2.47.3
 ✓ Valid git worktree directory: /work/app
 ✓ Valid git remote repository url: https://github.com/example/tipcalc

Generating changelog

Summary
-------

 [OK] Changelog generated!

 > Changelog file: CHANGELOG.md

 [OK] Release committed!

 [OK] Release tagged with success! New version: v2.0.1

    "version": "2.0.1",

==================== DONE: copying artifacts to out/ ====================

v1.0.0
v1.1.0
v2.0.0
v2.0.1
````

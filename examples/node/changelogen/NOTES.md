# changelogen experiment notes

Status: complete

- Base image: `node:24-slim`
- Run date: 2026-12-25
- Review: `content/articles/changelogen.md`

## Findings

- **It printed the author's email address.** Offline, contributors appeared with their Git email. Use `--noAuthors` if that matters to you.
- **Breaking changes appear twice**, once under "Enhancements" and again under "Breaking Changes".
- **Chores are included by default.**
- **Badly formed commits are dropped silently.**
- **No release dates** appear in the headings.
- **Releases are slow.** Version 0.6.2 is from July 2025. Fixes were merged in September 2026 but had not been released when we checked.

## Transcript

````text
==================== STAGE 1: v1.0.0 code, NO changelog ====================

(no CHANGELOG.md)

==================== STAGE 2: configure the tool ====================

`-- changelogen@0.6.2

==================== STAGE 3: a feature, a fix and a non-conventional commit ====================

==================== STAGE 4a: minor release ====================

$ changelogen
[info] Generating changelog for v1.0.0...main
[log]

## v1.0.0...main

[compare changes](https://github.com/example/tipcalc/compare/v1.0.0...main)

### 🚀 Enhancements

- Split the bill evenly among diners ([7536408](https://github.com/example/tipcalc/commit/7536408))

### 🩹 Fixes

- **output:** Round totals to the cent ([b65ffb6](https://github.com/example/tipcalc/commit/b65ffb6))

### 🏡 Chore

- Configure release tooling ([19d5bd5](https://github.com/example/tipcalc/commit/19d5bd5))

### ❤️ Contributors

- Experiment Bot <bot@example.invalid>

$ changelogen --release --no-push --no-github
[info] Generating changelog for v1.0.0...main
[info] Bumping npm package version from `1.0.0` to `1.1.0` (minor)
[info] Creating  /work/app/CHANGELOG.md
----- CHANGELOG.md -----
# Changelog

## v1.1.0

[compare changes](https://github.com/example/tipcalc/compare/v1.0.0...v1.1.0)

### 🚀 Enhancements

- Split the bill evenly among diners ([7536408](https://github.com/example/tipcalc/commit/7536408))

### 🩹 Fixes

- **output:** Round totals to the cent ([b65ffb6](https://github.com/example/tipcalc/commit/b65ffb6))

### 🏡 Chore

- Configure release tooling ([19d5bd5](https://github.com/example/tipcalc/commit/19d5bd5))

### ❤️ Contributors

- Experiment Bot <bot@example.invalid>

------------------------

==================== STAGE 4b: breaking change, major release ====================

$ changelogen --release --no-push --no-github
[info] Generating changelog for v1.1.0...main
[info] Bumping npm package version from `1.1.0` to `2.0.0` (major)
[info] Updating /work/app/CHANGELOG.md
----- CHANGELOG.md -----
# Changelog

## v2.0.0

[compare changes](https://github.com/example/tipcalc/compare/v1.1.0...v2.0.0)

### 🚀 Enhancements

- ⚠️  Split the bill unevenly by weight ([a247d22](https://github.com/example/tipcalc/commit/a247d22))

#### ⚠️ Breaking Changes

- ⚠️  Split the bill unevenly by weight ([a247d22](https://github.com/example/tipcalc/commit/a247d22))

### ❤️ Contributors

- Experiment Bot <bot@example.invalid>

## v1.1.0

[compare changes](https://github.com/example/tipcalc/compare/v1.0.0...v1.1.0)

### 🚀 Enhancements

- Split the bill evenly among diners ([7536408](https://github.com/example/tipcalc/commit/7536408))

### 🩹 Fixes

- **output:** Round totals to the cent ([b65ffb6](https://github.com/example/tipcalc/commit/b65ffb6))

### 🏡 Chore

- Configure release tooling ([19d5bd5](https://github.com/example/tipcalc/commit/19d5bd5))

### ❤️ Contributors

- Experiment Bot <bot@example.invalid>

------------------------
  "version": "2.0.0",
e327f8f chore(release): v2.0.0
a247d22 feat!: split the bill unevenly by weight
2ac1c3d chore(release): v1.1.0
de49790 tidy up wording

==================== DONE: copying artifacts to out/ ====================

v1.0.0
v1.1.0
v2.0.0
````

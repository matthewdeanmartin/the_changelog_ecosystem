Title: JReleaser
Seo_Description: JReleaser review: we generated release notes with 1.27.0 from Conventional Commits. Real output, why it needs a token even for a changelog, and alternatives.
Date: 2026-12-25
Slug: jreleaser
Ecosystem: Java
Tags: java, release-automation, conventional-commits, release-notes, github-releases, gitlab-release, package-publishing, cli, hands-on
Tool_URL: https://jreleaser.org
Tool_Version: 1.27.0
Tool_Status: active
Experiment: examples/java/jreleaser/
Summary: Release automation for Java and other languages: release notes, GitHub/GitLab releases, signing, package managers and announcements.

## Overview

JReleaser takes files you have already built and gets them to users. It writes release notes, creates the GitHub, GitLab or Codeberg release, signs files, updates package managers such as Homebrew, Scoop and SDKMAN!, deploys to Maven Central, and posts announcements. It is the closest thing the Java world has to [GoReleaser]({filename}goreleaser.md), and it handles other languages too.

The changelog is one small part of it.

## Installation

Use the standalone command, or the Maven, Gradle and Ant integrations.

```bash
sdk install jreleaser
jreleaser init --format yml
```

## Configuration

The changelog part of our `jreleaser.yml`:

```yaml
project:
  name: tipcalc
  version: 1.1.0
release:
  github:
    owner: example
    name: tipcalc
    changelog:
      formatted: ALWAYS
      preset: conventional-commits
      contributors:
        enabled: false
```

## Hands-on Findings

[Our experiment](https://github.com/matthewdeanmartin/the_changelog_ecosystem/tree/main/examples/java/jreleaser) ran `jreleaser changelog` on a small repository:

```markdown
## Changelog

## 🚀 Features
- a3967e7 split the bill evenly among diners

## 🐛 Fixes
- 0c55177 **output**: round totals to the cent

## 🧰 Tasks
- f75997e configure jreleaser

---
- 9549f6f tidy up wording
```

Unlike most tools we tested, it kept the commit that did not follow the rules, in a separate group at the end. A `feat!` commit was marked with 🚨.

`jreleaser full-release --dry-run` walks through every stage and says what it skipped, which makes a large tool easier to understand.

## Limitations

- **It wants a token even for a local changelog.** `jreleaser changelog` failed until we set `JRELEASER_GITHUB_TOKEN`. A dummy value was enough.
- **It writes release notes, not `CHANGELOG.md`.** The result goes to `out/jreleaser/release/`. The documentation describes an `append` option for keeping a full file, which we did not test.
- **You choose the version.** We had to set it by hand for each release.
- **There is a lot to learn.** That is reasonable for what it does, but too much if you only need notes.

## Alternatives

- [git-changelog-maven-plugin]({filename}git-changelog-maven-plugin.md) only generates changelogs.
- [org.jetbrains.changelog]({filename}org-jetbrains-changelog.md) manages a hand-written changelog in Gradle.
- [GoReleaser]({filename}goreleaser.md) is the better fit for Go projects.

## Maintenance Status

- Latest version: **1.27.0**
- Last release: **2026-10-31**
- GitHub stars: **1,251**
- Appears actively maintained.
- Repository: [jreleaser/jreleaser](https://github.com/jreleaser/jreleaser)

## Verdict

**Verdict: Recommended with caveats**

The first tool to look at when a Java project ships through several channels. Do not adopt it for the changelog alone.

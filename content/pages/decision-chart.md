Title: Compare by language
Seo_Title: Which changelog tool? Compared by language and workflow
Date: 2026-06-02
Modified: 2026-12-25
Slug: decision-chart
sortorder: 4
Wide: true
Dek: Pick your language, then how you want to write your notes.
Summary: Find a changelog tool by language and workflow: generated from commits, collected from small note files, or written by hand.

| Language | From commit messages | From a file per change | Written by hand |
|---|---|---|---|
| **Python** | [Commitizen]({filename}../articles/commitizen.md), [python-semantic-release]({filename}../articles/python-semantic-release.md) | [towncrier]({filename}../articles/towncrier.md), [scriv]({filename}../articles/scriv.md), [reno]({filename}../articles/reno.md) | [keepachangelog-manager-fork]({filename}../articles/keepachangelog-manager.md), [python-kacl]({filename}../articles/python-kacl.md) |
| **JavaScript** | [semantic-release]({filename}../articles/semantic-release.md), [release-it]({filename}../articles/release-it.md), [commit-and-tag-version]({filename}../articles/commit-and-tag-version.md), [changelogen]({filename}../articles/changelogen.md) | [Changesets]({filename}../articles/changesets.md), [Bumpy]({filename}../articles/bumpy.md) | — |
| **Rust** | [git-cliff]({filename}../articles/git-cliff.md), [release-plz]({filename}../articles/release-plz.md), [cocogitto]({filename}../articles/cocogitto.md) | [Sampo]({filename}../articles/sampo.md), [Knope]({filename}../articles/knope.md) | — |
| **Go** | [GoReleaser]({filename}../articles/goreleaser.md) | [Changie]({filename}../articles/changie.md) | — |
| **Java** | [JReleaser]({filename}../articles/jreleaser.md), [git-changelog-maven-plugin]({filename}../articles/git-changelog-maven-plugin.md) | [logchange]({filename}../articles/logchange.md) | [org.jetbrains.changelog]({filename}../articles/org-jetbrains-changelog.md), [Spotless Changelog]({filename}../articles/com-diffplug-spotless-changelog.md) |
| **.NET** | [versionize]({filename}../articles/versionize.md), [dotnet-releaser]({filename}../articles/dotnet-releaser.md) | — | — |
| **PHP** | [php-conventional-changelog]({filename}../articles/php-conventional-changelog.md) | [Sampo]({filename}../articles/sampo.md) | — |
| **Any language** | [git-cliff]({filename}../articles/git-cliff.md), [release-please]({filename}../articles/release-please.md), [cocogitto]({filename}../articles/cocogitto.md) | [Changie]({filename}../articles/changie.md), [Knope]({filename}../articles/knope.md) | [keepachangelog-manager-fork]({filename}../articles/keepachangelog-manager.md) |

## Which column is yours?

**From commit messages.** The least work per change. It only reads well if everyone writes careful commits, usually in the [Conventional Commits]({filename}../articles/conventional-commits-trailers-release-notes.md) style.

**From a file per change.** Each pull request adds a small note, and the tool combines them at release time. Notes are better and never conflict, but people have to remember to write them.

**Written by hand.** You edit `CHANGELOG.md` directly, and the tool checks it and handles the release. This suits small teams that care about wording.

## No strict commits?

Some tools work from ordinary history instead. [auto-changelog]({filename}../articles/auto-changelog.md) uses tags and commits, [github_changelog_generator]({filename}../articles/github-changelog-generator.md) uses issues and pull requests, and [Release Drafter]({filename}../articles/release-drafter.md) uses pull request labels.

Still not sure? Answer three questions in the [decision helper]({filename}decision-helper.md).

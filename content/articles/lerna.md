Title: Lerna
Seo_Description: Lerna review: we ran lerna version 10.1.3 on an npm monorepo. By default it released a feat! breaking change as a patch. Real output and the one-line fix.
Date: 2026-12-25
Slug: lerna
Ecosystem: Node
Tags: monorepo, node, npm-cli, conventional-commits, semantic-versioning, changelog-file, package-publishing, hands-on
Tool_URL: https://www.npmjs.com/package/lerna
Tool_Version: 10.1.3
Tool_Status: active
Experiment: examples/node/lerna/
Summary: The original JavaScript monorepo publisher. Still maintained, but its default commit preset ignores `!` and can release breaking changes as patches.

## Overview

Lerna made JavaScript monorepos popular. Today it is maintained by the Nx team and uses Nx to run tasks. The parts that matter here are `lerna version`, which bumps, writes changelogs, commits and tags, and `lerna publish`, which sends packages to npm.

## Installation

```bash
npm install --save-dev lerna
```

## Configuration

Changelogs are off until you enable Conventional Commits. This is the configuration we recommend after testing:

```json
{
  "version": "independent",
  "command": {
    "version": {
      "conventionalCommits": true,
      "changelogPreset": "conventionalcommits"
    }
  }
}
```

The preset needs one more package: `npm install --save-dev conventional-changelog-conventionalcommits`. The next section explains why it matters.

## Hands-on Findings

[Our experiment](https://github.com/matthewdeanmartin/the_changelog_ecosystem/tree/main/examples/node/lerna) uses a `core` package and a `cli` package that depends on it. A feature in `core` gave a sensible result: `core` 1.1.0, `cli` 1.0.1, and the dependency range updated to `^1.1.0`.

### A breaking change released as a patch

Then we committed `feat(core)!: split the bill unevenly by weight`. With Lerna's default preset:

```text
Changes:
 - @tipcalc/cli: 1.0.1 => 1.0.2
 - @tipcalc/core: 1.1.0 => 1.1.1
```

That is a breaking change shipped as a patch release. The changelog did not mention it either:

```markdown
## 1.1.1 (2026-12-25)

**Note:** Version bump only for package @tipcalc/core
```

The default `angular` preset does not understand the `!` shorthand, and Lerna gave no warning. We confirmed two fixes:

| Setup | Result |
|-------|--------|
| Default preset, `feat!:` | Patch (wrong) |
| Default preset, `BREAKING CHANGE:` footer | Major |
| `conventionalcommits` preset, `feat!:` | Major, with a "⚠ BREAKING CHANGES" section |

## Limitations

- **The default preset is dangerous** for teams that write `feat!:`. Change it before your first release.
- **Dependents get empty entries.** The `cli` changelog said only "Version bump only for package", without naming the dependency that changed.
- **It brings Nx with it** as a dependency.
- **There is no release pull request.** `lerna version` bumps and tags directly.

## Alternatives

- [Changesets]({filename}changesets.md) records the bump in a reviewed file, which avoids this kind of mistake.
- [Nx Release]({filename}nx-release.md) comes from the same team and handled `feat!` correctly by default.
- [Bumpy]({filename}bumpy.md) is a newer file-based option.

## Maintenance Status

- Latest version: **10.1.3**
- Last release: **2026-11-19**
- GitHub stars: **36,020**
- Appears actively maintained.
- Repository: [lerna/lerna](https://github.com/lerna/lerna)

## Verdict

**Verdict: Situational**

Fine to keep if you already use it, once you set the `conventionalcommits` preset. For a new monorepo, choose Changesets or, if you use Nx, Nx Release.

Title: Bumpy
Seo_Title: Bumpy review: a Changesets alternative
Seo_Description: Bumpy review: we tested the 2026 Changesets alternative, version 1.19.0, on an npm monorepo. Real output, migration from Changesets, and when to switch.
Date: 2026-12-25
Slug: bumpy
Ecosystem: Node
Tags: monorepo, node, npm-cli, news-fragments, file-based, semantic-versioning, changelog-file, package-publishing, release-pr, hands-on
Tool_URL: https://www.npmjs.com/package/@varlock/bumpy
Tool_Version: 1.19.0
Tool_Status: active
Experiment: examples/node/bumpy/
Summary: A 2026 alternative to Changesets for JavaScript monorepos, with built-in CI commands, custom publish targets and automatic migration.

## Overview

Bumpy is a file-based release tool from the makers of Varlock, first published in 2026. It works like [Changesets]({filename}changesets.md): each pull request includes a small Markdown file saying which packages change and by how much. At release time those files become version bumps and changelog entries.

Bumpy describes itself as a successor to Changesets. Its main differences are:

- **No separate GitHub App or Action.** `bumpy ci check` and `bumpy ci release` run directly in your workflow.
- **Custom publish commands per package**, for things like VS Code extensions or Docker images.
- **Configurable rules** for how a bump spreads to dependent packages.
- **It resolves `workspace:` and `catalog:` versions itself.**

## Installation

The package name is `@varlock/bumpy`. The plain `bumpy` package on npm is something else.

```bash
npm install --save-dev @varlock/bumpy
npx bumpy init
```

## Hands-on Findings

[Our experiment](https://github.com/matthewdeanmartin/the_changelog_ecosystem/tree/main/examples/node/bumpy) has a `core` package and a `cli` package that depends on it.

Adding a change needs no prompts, which suits scripts and coding agents:

```bash
bumpy add --packages "@tipcalc/core:minor" --message "Split the bill evenly among diners." --name even-split
```

A minor bump of `core` left `cli` alone, because `^1.0.0` still matched. A major bump did affect it, and `bumpy status` explained why:

```text
Major
  @tipcalc/core: 1.1.0 → 2.0.0 (packages/core)
Patch
  @tipcalc/cli: 1.0.0 → 1.0.1 ← dependency bump (packages/cli)
```

The resulting changelog:

```markdown
## 2.0.0
<sub>2026-12-25</sub>

- *(major)* Split the bill by per-person weight. The output format changed.

## 1.1.0
<sub>2026-12-25</sub>

- *(minor)* Split the bill evenly among diners.
```

### Migrating from Changesets

`bumpy init` found our `.changeset/` folder, renamed it, converted the configuration and kept the pending change file. That took one command.

## Limitations

- **It is new.** The project started in April 2026 and has a small community next to Changesets.
- **It renames your `.changeset/` folder** when you run `init`. Try it on a branch.
- **It targets JavaScript workspaces.** Custom publish commands help with other files, but this is not a tool for a mixed Rust and Python repository.
- **Contributors must add a file** to each pull request, as with any tool of this kind.

## Bumpy or Changesets?

Changesets 3 fixed several problems Bumpy was created to solve, including forced major bumps for peer dependencies. Stay with Changesets if it works for you. Look at Bumpy if you want CI without an extra app, per-package publish commands, or finer control over dependent bumps.

## Alternatives

- [Changesets]({filename}changesets.md), the established choice.
- [Sampo]({filename}sampo.md) for repositories that mix languages.
- [Nx Release]({filename}nx-release.md) if you already use Nx.

## Maintenance Status

- Latest version: **1.19.0**
- Last release: **2026-10-29**
- GitHub stars: **156**
- Appears actively maintained.
- Repository: [dmno-dev/bumpy](https://github.com/dmno-dev/bumpy)

## Verdict

**Verdict: Situational**

Promising and well designed, and everything we tried worked. It is still less than a year old, so for most teams Changesets remains the safer default.

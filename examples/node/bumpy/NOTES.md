# bumpy experiment notes

Status: complete

- Base image: `node:24-slim`
- Run date: 2026-12-25
- Review: `content/articles/bumpy.md`

## Findings

- **It is new.** The project started in April 2026 and has a small community next to Changesets.
- **It renames your `.changeset/` folder** when you run `init`. Try it on a branch.
- **It targets JavaScript workspaces.** Custom publish commands help with other files, but this is not a tool for a mixed Rust and Python repository.
- **Contributors must add a file** to each pull request, as with any tool of this kind.

## Transcript

````text
==================== STAGE 1: two packages at 1.0.0, NO changelog ====================

added 2 packages in 387ms
$ bumpy init
┌   bumpy init
done Initialized .bumpy/ directory
  Created .bumpy/_config.json
  Created .bumpy/README.md
│
◆  Install @varlock/bumpy as a dev dependency?
│  ● Yes / ○ No
└
{
  "$schema": "../node_modules/@varlock/bumpy/config-schema.json",
  "baseBranch": "main",
  "changelog": "default"
}

==================== STAGE 2: feature in core only ====================

$ bumpy check
info No changed files detected.
$ bumpy add --packages @tipcalc/core:minor --message Split the bill evenly among diners. --name even-split
done 🐸 Created bump file: .bumpy/even-split.md
  @tipcalc/core: minor
---
"@tipcalc/core": minor
---

Split the bill evenly among diners.
$ bumpy check
info No changed files detected.
$ bumpy status
1 bump file(s) pending

Minor
  @tipcalc/core: 1.0.0 → 1.1.0 (packages/core)

$ bumpy version --commit
=> Applying version bumps:
  @tipcalc/core: 1.0.0 → 1.1.0
done 🐸 Updated 1 package(s)
  Deleted 1 bump file(s)
=> Updating lockfile (npm install --package-lock-only)...
  Lockfile updated
done Created git commit
----- packages/core/CHANGELOG.md -----
# Changelog

## 1.1.0
<sub>2026-12-25</sub>

- *(minor)* Split the bill evenly among diners.
------------------------
(no packages/cli/CHANGELOG.md)
packages/cli/package.json:  "version": "1.0.0",
packages/core/package.json:  "version": "1.1.0",
packages/cli/package.json:    "@tipcalc/core": "^1.0.0"

==================== STAGE 3: breaking change in core ====================

done 🐸 Created bump file: .bumpy/uneven.md
  @tipcalc/core: major
$ bumpy status
1 bump file(s) pending

Major
  @tipcalc/core: 1.1.0 → 2.0.0 (packages/core)

Patch
  @tipcalc/cli: 1.0.0 → 1.0.1 ← dependency bump (packages/cli)

$ bumpy version --commit
=> Applying version bumps:
  @tipcalc/cli: 1.0.0 → 1.0.1 (dep)
  @tipcalc/core: 1.1.0 → 2.0.0
done 🐸 Updated 2 package(s)
  Deleted 1 bump file(s)
=> Updating lockfile (npm install --package-lock-only)...
  Lockfile updated
done Created git commit
----- packages/core/CHANGELOG.md -----
# Changelog

## 2.0.0
<sub>2026-12-25</sub>

- *(major)* Split the bill by per-person weight. The output format changed.

## 1.1.0
<sub>2026-12-25</sub>

- *(minor)* Split the bill evenly among diners.
------------------------
----- packages/cli/CHANGELOG.md -----
# Changelog

## 1.0.1
<sub>2026-12-25</sub>

- *(patch)* Updated dependency `@tipcalc/core` v2.0.0
------------------------
packages/cli/package.json:  "version": "1.0.1",
packages/core/package.json:  "version": "2.0.0",
packages/cli/package.json:    "@tipcalc/core": "^2.0.0"
$ bumpy publish --dry-run
Dry run — would publish:
  @tipcalc/cli@1.0.1
  @tipcalc/core@2.0.0

warn   No npm authentication detected. Publishing will likely fail.
warn   Options:
warn     • Trusted publishing (OIDC): add `id-token: write` permission + npm >= 11.5.1
warn     • Token auth: set NPM_TOKEN or NODE_AUTH_TOKEN environment variable
warn     • Manual: add `actions/setup-node` with `registry-url` to your workflow
=> Publishing @tipcalc/core@2.0.0
  Packing with: npm pack --json
  Would publish with: npm publish <tarball> --access public
  Would create tag: @tipcalc/core@2.0.0
done   Published @tipcalc/core@2.0.0
=> Publishing @tipcalc/cli@1.0.1
  Packing with: npm pack --json
  Would publish with: npm publish <tarball> --access public
  Would create tag: @tipcalc/cli@1.0.1
done   Published @tipcalc/cli@1.0.1
done 🐸 Published 2 package(s)
  gh CLI not found — skipping GitHub releases

==================== STAGE 4: migrating from Changesets ====================

$ bumpy init
┌   bumpy init
=> 🦋 Detected .changeset/ directory — migrating to .bumpy/ 🐸
  Renamed .changeset/ → .bumpy/
  Migrated config.json → _config.json
  Migrated fields: baseBranch, changelog
  Replaced README.md
  Kept 1 pending bump file(s)
│
◆  Install @varlock/bumpy as a dev dependency?
│  ● Yes / ○ No
└
.:
.bumpy
.git
package.json
packages

.bumpy:
README.md
_config.json
pending.md

==================== DONE: copying artifacts to out/ ====================
````

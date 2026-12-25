# changesets experiment notes

Status: complete

- Base image: `node:24-slim`
- Run date: 2026-12-25
- Review: `content/articles/changesets.md`

## Findings

- **People must remember the file.** Check for one in CI, or changes will ship without notes.
- **Headings have no dates**, and the default format shows bare commit hashes that are not links.
- **`init` failed without a terminal** in our container. In scripts, write the config file directly.
- **It is built for npm.** Other package types need extra work.

## Transcript

````text
tool under test:
3.2.0

==================== STAGE 1: v1.0.0 code, NO changelog ====================

program output:
Bill: $80.00  Tip (18%): $14.40  Total: $94.40
(no CHANGELOG.md yet)

==================== STAGE 2: changeset init — set up .changeset/ config ====================

🦋 changeset v3.2.0

A new Changeset configuration is being initialized...

◆  Should the GitHub integration be used for changelogs?
○ Yes / ● No

Warning: Detected unsettled top-level await at file:///usr/local/lib/node_modules/@changesets/cli/bin.js:9
await import("@changesets/cli");
^

(exit 13)
--- .changeset/config.json ---
{ "changelog": "@changesets/cli/changelog", "commit": false, "access": "public", "baseBranch": "main" }
(no CHANGELOG.md yet)

==================== STAGE 3: add v2 changeset, implement even split ====================

--- changeset status ---
🦋 changeset v3.2.0

Packages to be bumped:
- minor
  - tipcalc
--- changeset version (bumps package.json + writes CHANGELOG.md) ---
🦋 changeset v3.2.0

All files have been updated. Review them and commit at your leisure
----- CHANGELOG.md -----
# tipcalc

## 1.1.0

### Minor Changes

- 7ae525a: Split the bill evenly among a fixed number of diners
------------------------

==================== STAGE 4a: commit v2.0.0 release ====================

----- CHANGELOG.md -----
# tipcalc

## 1.1.0

### Minor Changes

- 7ae525a: Split the bill evenly among a fixed number of diners
------------------------

==================== STAGE 4b: add v3 changeset (major), version, release ====================

🦋 changeset v3.2.0

All files have been updated. Review them and commit at your leisure
----- CHANGELOG.md -----
# tipcalc

## 2.0.0

### Major Changes

- aabe2b7: Split the bill unevenly by per-person weight; output format changed

## 1.1.0

### Minor Changes

- 7ae525a: Split the bill evenly among a fixed number of diners
------------------------

==================== BONUS: changeset status after all releases ====================

🦋 changeset v3.2.0

Packages to be bumped:
--- changeset version with nothing pending ---
🦋 changeset v3.2.0

No unreleased changesets found.
🦋 Exited with code 1

(exit 1)
--- changeset version --allow-no-changes ---
🦋 changeset v3.2.0

No unreleased changesets found.

==================== MONOREPO: changeset add --minor, dependent bumps, publish-plan ====================

🦋 changeset v3.2.0

Summary of changesets:
major:  @tipcalc/core
◇  NOTE ───────────────────────────────────────────────────────────────────╮
│                                                                          │
│  All packages that depend on these whose required versions will be       │
│  incompatible will also be patch bumped when this changeset is applied.  │
│                                                                          │
╰──────────────────────────────────────────────────────────────────────────╯
◇  IMPORTANT ────────────────────────────────────────────────────────────────╮
│                                                                            │
│  This Changeset includes a major change and we STRONGLY recommend adding   │
│  more information to the changeset:                                        │
│    WHAT the breaking change is                                             │
│    WHY the change was made                                                 │
│    HOW a consumer should update their code                                 │
│                                                                            │
╰────────────────────────────────────────────────────────────────────────────╯

Changeset added - you can now commit it!
.changeset/long-ears-lay.md
---
"@tipcalc/core": major
---

Split the bill by per-person weight.
🦋 changeset v3.2.0

Packages to be bumped:
- major
  - @tipcalc/core

- patch
  - @tipcalc/cli
  - @tipcalc/plugin
🦋 changeset v3.2.0

All files have been updated. Review them and commit at your leisure
packages/cli/package.json:{ "name": "@tipcalc/cli", "version": "1.0.1", "dependencies": { "@tipcalc/core": "^2.0.0" } }
packages/core/package.json:{ "name": "@tipcalc/core", "version": "2.0.0" }
packages/plugin/package.json:{ "name": "@tipcalc/plugin", "version": "1.0.1", "peerDependencies": { "@tipcalc/core": "^2.0.0" } }
packages/cli/package.json:{ "name": "@tipcalc/cli", "version": "1.0.1", "dependencies": { "@tipcalc/core": "^2.0.0" } }
packages/plugin/package.json:{ "name": "@tipcalc/plugin", "version": "1.0.1", "peerDependencies": { "@tipcalc/core": "^2.0.0" } }
# @tipcalc/plugin

## 1.0.1

### Patch Changes

- Updated dependencies
  - @tipcalc/core@2.0.0
🦋 changeset v3.2.0

Package @tipcalc/cli was not found in the registry.

Package @tipcalc/core was not found in the registry.

Package @tipcalc/plugin was not found in the registry.

These packages will be published as they were not found in the registry:
@tipcalc/cli@1.0.1
@tipcalc/core@2.0.0
@tipcalc/plugin@1.0.1
0 packages are already published.

Packages to publish:
- @tipcalc/core@2.0.0 (latest)
- @tipcalc/cli@1.0.1 (latest)
- @tipcalc/plugin@1.0.1 (latest)

==================== DONE — copying artifacts to out/ ====================

Artifacts in /work/out:
total 24
drwxrwxrwx 1 root root 4096 Dec 25 13:30 .
drwxr-xr-x 1 root root 4096 Dec 25 13:32 ..
-rw-r--r-- 1 root root  213 Dec 25 13:32 CHANGELOG.md
-rwxrwxrwx 1 root root   72 Dec 25 13:32 build.log
-rw-r--r-- 1 root root  383 Dec 25 13:32 git-log.txt
-rw-r--r-- 1 root root   21 Dec 25 13:32 git-tags.txt
-rwxrwxrwx 1 root root 5866 Dec 25 13:32 run.log
-rw-r--r-- 1 root root 5866 Dec 25 13:32 transcript.txt
````

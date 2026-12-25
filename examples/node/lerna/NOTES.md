# lerna experiment notes

Status: complete

- Base image: `node:24-slim`
- Run date: 2026-12-25
- Review: `content/articles/lerna.md`

## Findings

- **The default preset is dangerous** for teams that write `feat!:`. Change it before your first release.
- **Dependents get empty entries.** The `cli` changelog said only "Version bump only for package", without naming the dependency that changed.
- **It brings Nx with it** as a dependency.
- **There is no release pull request.** `lerna version` bumps and tags directly.

## Transcript

````text
==================== STAGE 1: two packages at 1.0.0, NO changelog ====================

npm warn install-scripts   nx@24.2.1 (postinstall: node -e "try{require('./dist/bin/post-install')}catch(e){}")
npm warn install-scripts
npm warn install-scripts Run `npm install-scripts ls` to review, or `npm install-scripts approve <pkg>` to allow.
$ npx lerna --version
10.1.3

==================== STAGE 2: feature in core only ====================

$ npx lerna changed
lerna notice cli v10.1.3
lerna info versioning independent
lerna info ci enabled
lerna info Looking for changed packages since @tipcalc/cli@1.0.0
@tipcalc/cli
@tipcalc/core
lerna success found 2 packages ready to publish
$ npx lerna version --no-push --yes
lerna notice cli v10.1.3
lerna info versioning independent
lerna info ci enabled
lerna info Looking for changed packages since @tipcalc/cli@1.0.0
lerna info getChangelogConfig Successfully resolved preset "conventional-changelog-angular"

Changes:
 - @tipcalc/cli: 1.0.0 => 1.0.1
 - @tipcalc/core: 1.0.0 => 1.1.0

lerna info auto-confirmed
lerna info execute Skipping git push
lerna info execute Skipping releases
lerna success version finished
----- packages/core/CHANGELOG.md -----
# Change Log

All notable changes to this project will be documented in this file.
See [Conventional Commits](https://conventionalcommits.org) for commit guidelines.

# [1.1.0](https://github.com/example/tipcalc/compare/%40tipcalc%2Fcore%401.0.0...%40tipcalc%2Fcore%401.1.0) (2026-12-25)

### Features

* **core:** split the bill evenly among diners ([ecad662](https://github.com/example/tipcalc/commit/ecad662058d0a4a986257f651d00fa10a8ebb365))
------------------------
----- packages/cli/CHANGELOG.md -----
# Change Log

All notable changes to this project will be documented in this file.
See [Conventional Commits](https://conventionalcommits.org) for commit guidelines.

## [1.0.1](https://github.com/example/tipcalc/compare/%40tipcalc%2Fcli%401.0.0...%40tipcalc%2Fcli%401.0.1) (2026-12-25)

**Note:** Version bump only for package @tipcalc/cli
------------------------
packages/cli/package.json:  "version": "1.0.1",
packages/core/package.json:  "version": "1.1.0",
packages/cli/package.json:    "@tipcalc/core": "^1.1.0"

==================== STAGE 3: breaking change in core ====================

$ npx lerna version --no-push --yes
lerna notice cli v10.1.3
lerna info versioning independent
lerna info ci enabled
lerna info Looking for changed packages since @tipcalc/cli@1.0.1
lerna info getChangelogConfig Successfully resolved preset "conventional-changelog-angular"

Changes:
 - @tipcalc/cli: 1.0.1 => 1.0.2
 - @tipcalc/core: 1.1.0 => 1.1.1

lerna info auto-confirmed
lerna info execute Skipping git push
lerna info execute Skipping releases
lerna success version finished
----- packages/core/CHANGELOG.md -----
# Change Log

All notable changes to this project will be documented in this file.
See [Conventional Commits](https://conventionalcommits.org) for commit guidelines.

## [1.1.1](https://github.com/example/tipcalc/compare/%40tipcalc%2Fcore%401.1.0...%40tipcalc%2Fcore%401.1.1) (2026-12-25)

**Note:** Version bump only for package @tipcalc/core

# [1.1.0](https://github.com/example/tipcalc/compare/%40tipcalc%2Fcore%401.0.0...%40tipcalc%2Fcore%401.1.0) (2026-12-25)

### Features

* **core:** split the bill evenly among diners ([ecad662](https://github.com/example/tipcalc/commit/ecad662058d0a4a986257f651d00fa10a8ebb365))
------------------------
----- packages/cli/CHANGELOG.md -----
# Change Log

All notable changes to this project will be documented in this file.
See [Conventional Commits](https://conventionalcommits.org) for commit guidelines.

## [1.0.2](https://github.com/example/tipcalc/compare/%40tipcalc%2Fcli%401.0.1...%40tipcalc%2Fcli%401.0.2) (2026-12-25)

**Note:** Version bump only for package @tipcalc/cli

## [1.0.1](https://github.com/example/tipcalc/compare/%40tipcalc%2Fcli%401.0.0...%40tipcalc%2Fcli%401.0.1) (2026-12-25)

**Note:** Version bump only for package @tipcalc/cli
------------------------
packages/cli/package.json:  "version": "1.0.2",
packages/core/package.json:  "version": "1.1.1",
packages/cli/package.json:    "@tipcalc/core": "^1.1.1"
eb2c2d8 chore(release): publish
891f501 feat(core)!: split the bill unevenly by weight
3aca943 chore(release): publish

==================== STAGE 4: the same kind of commit with a BREAKING CHANGE footer ====================

$ npx lerna version --no-push --yes
lerna notice cli v10.1.3
lerna info versioning independent
lerna info ci enabled
lerna info Looking for changed packages since @tipcalc/cli@1.0.2
lerna info getChangelogConfig Successfully resolved preset "conventional-changelog-angular"

Changes:
 - @tipcalc/cli: 1.0.2 => 1.0.3
 - @tipcalc/core: 1.1.1 => 2.0.0

lerna info auto-confirmed
lerna info execute Skipping git push
lerna info execute Skipping releases
lerna success version finished
packages/cli/package.json:  "version": "1.0.3",
packages/core/package.json:  "version": "2.0.0",

==================== STAGE 5: feat! with the conventionalcommits preset ====================

npm warn install-scripts Run `npm install-scripts ls` to review, or `npm install-scripts approve <pkg>` to allow.
$ npx lerna version --no-push --yes
lerna notice cli v10.1.3
lerna info versioning independent
lerna info ci enabled
lerna info Looking for changed packages since @tipcalc/cli@1.0.3
lerna info getChangelogConfig Auto-prefixing conventional-changelog preset "conventionalcommits"
lerna info getChangelogConfig Successfully resolved preset "conventional-changelog-conventionalcommits"

Changes:
 - @tipcalc/cli: 1.0.3 => 1.0.4
 - @tipcalc/core: 2.0.0 => 3.0.0

lerna info auto-confirmed
lerna info execute Skipping git push
lerna info execute Skipping releases
lerna success version finished
# Change Log

All notable changes to this project will be documented in this file.
See [Conventional Commits](https://conventionalcommits.org) for commit guidelines.

## [3.0.0](https://github.com/example/tipcalc/compare/%40tipcalc%2Fcore%402.0.0...%40tipcalc%2Fcore%403.0.0) (2026-12-25)

### ⚠ BREAKING CHANGES

* **core:** rename the default export

### Features

* **core:** rename the default export ([7453c06](https://github.com/example/tipcalc/commit/7453c067cfa7120011b9494493e1b2951114bc6b))

# [2.0.0](https://github.com/example/tipcalc/compare/%40tipcalc%2Fcore%401.1.1...%40tipcalc%2Fcore%402.0.0) (2026-12-25)

### Features

packages/cli/package.json:  "version": "1.0.4",
packages/core/package.json:  "version": "3.0.0",

==================== DONE: copying artifacts to out/ ====================

@tipcalc/cli@1.0.0
@tipcalc/cli@1.0.1
@tipcalc/cli@1.0.2
@tipcalc/cli@1.0.3
@tipcalc/cli@1.0.4
@tipcalc/core@1.0.0
@tipcalc/core@1.1.0
@tipcalc/core@1.1.1
@tipcalc/core@2.0.0
@tipcalc/core@3.0.0
````

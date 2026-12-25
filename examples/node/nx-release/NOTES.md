# nx-release experiment notes

Status: complete

- Base image: `node:24-slim`
- Run date: 2026-12-25
- Review: `content/articles/nx-release.md`

## Findings

- **Major bumps can stop the release** until you update dependency ranges or change that setting.
- **You adopt Nx to get it.** It is a lot of tooling if you only want changelogs.
- **`--yes` and `--skip-publish` cannot be combined.** Use `--skip-publish` alone in scripts.
- **Shared versions are the default.** Decide on independent versions before your first release.

## Transcript

````text
==================== STAGE 1: two packages at 1.0.0, NO changelog ====================

npm warn install-scripts   nx@24.2.1 (postinstall: node -e "try{require('./dist/bin/post-install')}catch(e){}")
npm warn install-scripts
npm warn install-scripts Run `npm install-scripts ls` to review, or `npm install-scripts approve <pkg>` to allow.
$ npx nx --version
Nx Version:
- Local: v24.2.1
- Global: Not found

==================== STAGE 2: feature in core only ====================

$ npx nx release --dry-run --skip-publish

 NX   Running release version for project: @tipcalc/core

@tipcalc/core 🏷️  Resolved the current version as 1.0.0 from git tag "@tipcalc/core@1.0.0", based on releaseTag.pattern "{projectName}@{version}"
@tipcalc/core 📄 Resolved the specifier as "minor" using git history and the conventional commits standard
@tipcalc/core ❓ Applied semver relative bump "minor", derived from conventional commits data, to get new version 1.1.0
@tipcalc/core ✍️  New version 1.1.0 written to manifest: packages/core/package.json

 NX   Running release version for project: @tipcalc/cli

@tipcalc/cli 🏷️  Resolved the current version as 1.0.0 from git tag "@tipcalc/cli@1.0.0", based on releaseTag.pattern "{projectName}@{version}"
@tipcalc/cli 📄 Resolved the specifier as "patch" using git history and the conventional commits standard
@tipcalc/cli ❓ Applied semver relative bump "patch", because a dependency was bumped, to get new version 1.0.1
@tipcalc/cli ✍️  New version 1.0.1 written to manifest: packages/cli/package.json
@tipcalc/cli ❓ Applied semver relative bump "patch", derived from conventional commits data, to get new version 1.0.1
@tipcalc/cli ✍️  New version 1.0.1 written to manifest: packages/cli/package.json

UPDATE packages/core/package.json [dry-run]

    "name": "@tipcalc/core",
-   "version": "1.0.0",
+   "version": "1.1.0",
    "main": "index.js"

UPDATE packages/cli/package.json [dry-run]

    "name": "@tipcalc/cli",
-   "version": "1.0.0",
+   "version": "1.0.1",
    "main": "index.js",

 NX   Updating npm lock file

 NX   Staging changed files with git

 NX   Previewing an entry in packages/core/CHANGELOG.md for @tipcalc/core@1.1.0

CREATE packages/core/CHANGELOG.md [dry-run]
+ ## 1.1.0 (2026-12-25)
+
+ ### 🚀 Features
+
+ - **core:** split the bill evenly among diners ([5c161d2](https://github.com/example/tipcalc/commit/5c161d2))
+
+ ### ❤️ Thank You
+
+ - Experiment Bot

 NX   Previewing an entry in packages/cli/CHANGELOG.md for @tipcalc/cli@1.0.1

CREATE packages/cli/CHANGELOG.md [dry-run]
+ ## 1.0.1 (2026-12-25)
+
+ ### 🧱 Updated Dependencies
+
+ - Updated @tipcalc/core to 1.1.0

 NX   Staging changed files with git

 NX   Committing changes with git

 NX   Tagging commit with git

 NX   Skipped publishing packages.

NOTE: The "dryRun" flag means no changes were made.
$ npx nx release --skip-publish --git-push=false

 NX   Running release version for project: @tipcalc/core

@tipcalc/core 🏷️  Resolved the current version as 1.0.0 from git tag "@tipcalc/core@1.0.0", based on releaseTag.pattern "{projectName}@{version}"
@tipcalc/core 📄 Resolved the specifier as "minor" using git history and the conventional commits standard
@tipcalc/core ❓ Applied semver relative bump "minor", derived from conventional commits data, to get new version 1.1.0
@tipcalc/core ✍️  New version 1.1.0 written to manifest: packages/core/package.json

 NX   Running release version for project: @tipcalc/cli

@tipcalc/cli 🏷️  Resolved the current version as 1.0.0 from git tag "@tipcalc/cli@1.0.0", based on releaseTag.pattern "{projectName}@{version}"
@tipcalc/cli 📄 Resolved the specifier as "patch" using git history and the conventional commits standard
@tipcalc/cli ❓ Applied semver relative bump "patch", because a dependency was bumped, to get new version 1.0.1
@tipcalc/cli ✍️  New version 1.0.1 written to manifest: packages/cli/package.json
@tipcalc/cli ❓ Applied semver relative bump "patch", derived from conventional commits data, to get new version 1.0.1
@tipcalc/cli ✍️  New version 1.0.1 written to manifest: packages/cli/package.json

UPDATE packages/core/package.json

    "name": "@tipcalc/core",
-   "version": "1.0.0",
+   "version": "1.1.0",
    "main": "index.js"

UPDATE packages/cli/package.json

    "name": "@tipcalc/cli",
-   "version": "1.0.0",
+   "version": "1.0.1",
    "main": "index.js",

 NX   Updating npm lock file

npm warn install-scripts 1 package has install scripts not yet covered by allowScripts:
npm warn install-scripts   nx@24.2.1 (postinstall: node -e "try{require('./dist/bin/post-install')}catch(e){}")
npm warn install-scripts
npm warn install-scripts Run `npm install-scripts ls` to review, or `npm install-scripts approve <pkg>` to allow.

 NX   Staging changed files with git

 NX   Generating an entry in packages/core/CHANGELOG.md for @tipcalc/core@1.1.0

CREATE packages/core/CHANGELOG.md
+ ## 1.1.0 (2026-12-25)
+
+ ### 🚀 Features
+
+ - **core:** split the bill evenly among diners ([5c161d2](https://github.com/example/tipcalc/commit/5c161d2))
+
+ ### ❤️ Thank You
+
+ - Experiment Bot

 NX   Generating an entry in packages/cli/CHANGELOG.md for @tipcalc/cli@1.0.1

CREATE packages/cli/CHANGELOG.md
+ ## 1.0.1 (2026-12-25)
+
+ ### 🧱 Updated Dependencies
+
+ - Updated @tipcalc/core to 1.1.0

 NX   Staging changed files with git

 NX   Committing changes with git

 NX   Tagging commit with git

 NX   Skipped publishing packages.

----- packages/core/CHANGELOG.md -----
## 1.1.0 (2026-12-25)

### 🚀 Features

- **core:** split the bill evenly among diners ([5c161d2](https://github.com/example/tipcalc/commit/5c161d2))

### ❤️ Thank You

- Experiment Bot------------------------
----- packages/cli/CHANGELOG.md -----
## 1.0.1 (2026-12-25)

### 🧱 Updated Dependencies

- Updated @tipcalc/core to 1.1.0------------------------
packages/cli/package.json:  "version": "1.0.1",
packages/core/package.json:  "version": "1.1.0",
packages/cli/package.json:    "@tipcalc/core": "^1.0.0"

==================== STAGE 3: breaking change in core ====================

$ npx nx release --skip-publish --git-push=false

 NX   Running release version for project: @tipcalc/core

@tipcalc/core 🏷️  Resolved the current version as 1.1.0 from git tag "@tipcalc/core@1.1.0", based on releaseTag.pattern "{projectName}@{version}"
@tipcalc/core 📄 Resolved the specifier as "major" using git history and the conventional commits standard
@tipcalc/core ❓ Applied semver relative bump "major", derived from conventional commits data, to get new version 2.0.0
@tipcalc/core ✍️  New version 2.0.0 written to manifest: packages/core/package.json

 NX   Running release version for project: @tipcalc/cli

@tipcalc/cli 🏷️  Resolved the current version as 1.0.1 from git tag "@tipcalc/cli@1.0.1", based on releaseTag.pattern "{projectName}@{version}"
@tipcalc/cli 📄 Resolved the specifier as "patch" using git history and the conventional commits standard
@tipcalc/cli ❓ Applied semver relative bump "patch", because a dependency was bumped, to get new version 1.0.2
@tipcalc/cli ✍️  New version 1.0.2 written to manifest: packages/cli/package.json
@tipcalc/cli ❓ Applied semver relative bump "patch", derived from conventional commits data, to get new version 1.0.2
@tipcalc/cli ✍️  New version 1.0.2 written to manifest: packages/cli/package.json

 NX   "preserveMatchingDependencyRanges" is enabled for "dependencies" and the new version "^2.0.0" is outside the current range for "@tipcalc/core" in manifest "packages/cli/package.json". Please update the range before releasing.

Pass --verbose to see the stacktrace.

(exit 1)
----- packages/core/CHANGELOG.md -----
## 1.1.0 (2026-12-25)

### 🚀 Features

- **core:** split the bill evenly among diners ([5c161d2](https://github.com/example/tipcalc/commit/5c161d2))

### ❤️ Thank You

- Experiment Bot------------------------
----- packages/cli/CHANGELOG.md -----
## 1.0.1 (2026-12-25)

### 🧱 Updated Dependencies

- Updated @tipcalc/core to 1.1.0------------------------
packages/cli/package.json:  "version": "1.0.1",
packages/core/package.json:  "version": "1.1.0",
packages/cli/package.json:    "@tipcalc/core": "^1.0.0"
349e0d7 feat(core)!: split the bill unevenly by weight
3f81c54 chore(release): publish
5c161d2 feat(core): split the bill evenly among diners

==================== STAGE 4: let Nx rewrite the out-of-range dependency ====================

$ npx nx release --skip-publish --git-push=false

 NX   Running release version for project: @tipcalc/core

@tipcalc/core 🏷️  Resolved the current version as 1.1.0 from git tag "@tipcalc/core@1.1.0", based on releaseTag.pattern "{projectName}@{version}"
@tipcalc/core 📄 Resolved the specifier as "major" using git history and the conventional commits standard
@tipcalc/core ❓ Applied semver relative bump "major", derived from conventional commits data, to get new version 2.0.0
@tipcalc/core ✍️  New version 2.0.0 written to manifest: packages/core/package.json

 NX   Running release version for project: @tipcalc/cli

@tipcalc/cli 🏷️  Resolved the current version as 1.0.1 from git tag "@tipcalc/cli@1.0.1", based on releaseTag.pattern "{projectName}@{version}"
@tipcalc/cli 📄 Resolved the specifier as "patch" using git history and the conventional commits standard
@tipcalc/cli ❓ Applied semver relative bump "patch", because a dependency was bumped, to get new version 1.0.2
@tipcalc/cli ✍️  New version 1.0.2 written to manifest: packages/cli/package.json
@tipcalc/cli ❓ Applied semver relative bump "patch", derived from conventional commits data, to get new version 1.0.2
@tipcalc/cli ✍️  New version 1.0.2 written to manifest: packages/cli/package.json
@tipcalc/cli ✍️  Updated 1 dependency in manifest: packages/cli/package.json

UPDATE packages/core/package.json

    "name": "@tipcalc/core",
-   "version": "1.1.0",
+   "version": "2.0.0",
    "main": "index.js"

UPDATE packages/cli/package.json

    "name": "@tipcalc/cli",
-   "version": "1.0.1",
+   "version": "1.0.2",
    "main": "index.js",

    "dependencies": {
-     "@tipcalc/core": "^1.0.0"
+     "@tipcalc/core": "^2.0.0"
    }

 NX   Updating npm lock file

npm warn install-scripts 1 package has install scripts not yet covered by allowScripts:
npm warn install-scripts   nx@24.2.1 (postinstall: node -e "try{require('./dist/bin/post-install')}catch(e){}")
npm warn install-scripts
npm warn install-scripts Run `npm install-scripts ls` to review, or `npm install-scripts approve <pkg>` to allow.

 NX   Staging changed files with git

 NX   Generating an entry in packages/core/CHANGELOG.md for @tipcalc/core@2.0.0

UPDATE packages/core/CHANGELOG.md

+ # 2.0.0 (2026-12-25)
+
+ ### 🚀 Features
+
+ - ⚠️  **core:** split the bill unevenly by weight ([349e0d7](https://github.com/example/tipcalc/commit/349e0d7))
+
+ ### ⚠️  Breaking Changes
+
+ - **core:** split the bill unevenly by weight  ([349e0d7](https://github.com/example/tipcalc/commit/349e0d7))
+
+ ### ❤️ Thank You
+
+ - Experiment Bot
+
  ## 1.1.0 (2026-12-25)

  ### 🚀 Features

 NX   Generating an entry in packages/cli/CHANGELOG.md for @tipcalc/cli@1.0.2

UPDATE packages/cli/CHANGELOG.md

+ ## 1.0.2 (2026-12-25)
+
+ ### 🧱 Updated Dependencies
+
+ - Updated @tipcalc/core to 2.0.0
+
  ## 1.0.1 (2026-12-25)

  ### 🧱 Updated Dependencies

 NX   Staging changed files with git

 NX   Committing changes with git

 NX   Tagging commit with git

 NX   Skipped publishing packages.

----- packages/core/CHANGELOG.md -----
# 2.0.0 (2026-12-25)

### 🚀 Features

- ⚠️  **core:** split the bill unevenly by weight ([349e0d7](https://github.com/example/tipcalc/commit/349e0d7))

### ⚠️  Breaking Changes

- **core:** split the bill unevenly by weight  ([349e0d7](https://github.com/example/tipcalc/commit/349e0d7))

### ❤️ Thank You

- Experiment Bot

## 1.1.0 (2026-12-25)

### 🚀 Features

- **core:** split the bill evenly among diners ([5c161d2](https://github.com/example/tipcalc/commit/5c161d2))

### ❤️ Thank You

- Experiment Bot------------------------
----- packages/cli/CHANGELOG.md -----
## 1.0.2 (2026-12-25)

### 🧱 Updated Dependencies

- Updated @tipcalc/core to 2.0.0

## 1.0.1 (2026-12-25)

### 🧱 Updated Dependencies

- Updated @tipcalc/core to 1.1.0------------------------
packages/cli/package.json:  "version": "1.0.2",
packages/core/package.json:  "version": "2.0.0",
packages/cli/package.json:    "@tipcalc/core": "^2.0.0"

==================== DONE: copying artifacts to out/ ====================

@tipcalc/cli@1.0.0
@tipcalc/cli@1.0.1
@tipcalc/cli@1.0.2
@tipcalc/core@1.0.0
@tipcalc/core@1.1.0
@tipcalc/core@2.0.0
````

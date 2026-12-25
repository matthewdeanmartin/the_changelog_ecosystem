# jreleaser experiment notes

Status: complete

- Base image: `eclipse-temurin:21-jdk`
- Run date: 2026-12-25
- Review: `content/articles/jreleaser.md`

## Findings

- **It wants a token even for a local changelog.** `jreleaser changelog` failed until we set `JRELEASER_GITHUB_TOKEN`. A dummy value was enough.
- **It writes release notes, not `CHANGELOG.md`.** The result goes to `out/jreleaser/release/`. The documentation describes an `append` option for keeping a full file, which we did not test.
- **You choose the version.** We had to set it by hand for each release.
- **There is a lot to learn.** That is reasonable for what it does, but too much if you only need notes.

## Transcript

````text
==================== STAGE 1: v1.0.0 code, NO changelog ====================

$ jreleaser --version
------------------------------------------------------------
jreleaser 1.27.0
------------------------------------------------------------
Build time:   2026-10-31 08:37:24Z
Revision:     5c0aa952d47977a2ace7fae9399e44909d8131a4
JVM:          21.0.13.1 (Eclipse Adoptium 21.0.13.1+2-LTS)
------------------------------------------------------------

==================== STAGE 2: configuration ====================

==================== STAGE 3: changelog for v1.1.0 ====================

$ jreleaser changelog
jreleaser 1.27.0. Consider becoming a sponsor at https://opencollective.com/jreleaser
[INFO]  JReleaser 1.27.0
[INFO]  Configuring with jreleaser.yml
[INFO]    - basedir set to /work/app
[INFO]    - outputdir set to /work/app/out/jreleaser
[INFO]  Reading configuration
[INFO]  git-root-search set to false
[INFO]  Loading variables from /root/.jreleaser/config.properties
[WARN]  Variables source /root/.jreleaser/config.properties does not exist
[INFO]  Validating configuration
[INFO]  Strict mode set to false
[INFO]  Reproducible set to false
[ERROR] == JReleaser ==
[ERROR] release.github.token must not be blank. Configure a value using the CLI yaml DSL, or define a System property jreleaser.github.token, or define a JRELEASER_GITHUB_TOKEN environment variable, or define a key/value pair in /root/.jreleaser/config.properties with a key named JRELEASER_GITHUB_TOKEN
[ERROR] Look for more details at /work/app/out/jreleaser/trace.log
JReleaser has not been properly configured.
release.github.token must not be blank. Configure a value using the CLI yaml DSL, or define a System property jreleaser.github.token, or define a JRELEASER_GITHUB_TOKEN environment variable, or define a key/value pair in /root/.jreleaser/config.properties with a key named JRELEASER_GITHUB_TOKEN

(exit 1)
--- with a dummy token ---
$ jreleaser changelog
jreleaser 1.27.0. Consider becoming a sponsor at https://opencollective.com/jreleaser
[INFO]  JReleaser 1.27.0
[INFO]  Configuring with jreleaser.yml
[INFO]    - basedir set to /work/app
[INFO]    - outputdir set to /work/app/out/jreleaser
[INFO]  Reading configuration
[INFO]  git-root-search set to false
[INFO]  Loading variables from /root/.jreleaser/config.properties
[WARN]  Variables source /root/.jreleaser/config.properties does not exist
[INFO]  Validating configuration
[INFO]  Strict mode set to false
[INFO]  Reproducible set to false
[INFO]  Project version set to 1.1.0
[INFO]  Release is not snapshot
[INFO]  Timestamp is 2026-12-25T13:32:12.659650898Z
[INFO]  HEAD is at 9549f6f
[INFO]  Platform is linux-x86_64
[INFO]  yolo set to false
[INFO]  dry-run set to false
[INFO]  Generating changelog
[INFO]  Storing changelog: out/jreleaser/release/CHANGELOG.md
[INFO]  Writing output properties to out/jreleaser/output.properties
[INFO]  JReleaser succeeded after 0.089 s
----- out/jreleaser/release/CHANGELOG.md -----
## Changelog

## 🚀 Features
- a3967e7 split the bill evenly among diners

## 🐛 Fixes
- 0c55177 **output**: round totals to the cent

## 🧰 Tasks
- f75997e configure jreleaser

---
- 9549f6f tidy up wording------------------------
$ jreleaser full-release --dry-run
jreleaser 1.27.0. Consider becoming a sponsor at https://opencollective.com/jreleaser
[INFO]  JReleaser 1.27.0
[INFO]  Configuring with jreleaser.yml
[INFO]    - basedir set to /work/app
[INFO]    - outputdir set to /work/app/out/jreleaser
[INFO]  Reading configuration
[INFO]  git-root-search set to false
[INFO]  Loading variables from /root/.jreleaser/config.properties
[WARN]  Variables source /root/.jreleaser/config.properties does not exist
[INFO]  Validating configuration
[INFO]  Strict mode set to false
[INFO]  Reproducible set to false
[INFO]  Project version set to 1.1.0
[INFO]  Release is not snapshot
[INFO]  Timestamp is 2026-12-25T13:32:14.796658341Z
[INFO]  HEAD is at 9549f6f
[INFO]  Platform is linux-x86_64
[INFO]  yolo set to false
[INFO]  dry-run set to true
[INFO]  Generating changelog
[INFO]  Storing changelog: out/jreleaser/release/CHANGELOG.md
[INFO]  Calculating checksums for distributions and files
[INFO]    [checksum] No files configured for checksum. Skipping
[INFO]  Cataloging artifacts
[INFO]    Cataloging is not enabled. Skipping
[INFO]  Signing distributions and files
[INFO]    [sign] Signing is not enabled. Skipping
[INFO]  Deploying Maven artifacts
[INFO]    [maven] Deploying is not enabled. Skipping
[INFO]  Uploading distributions and files
[INFO]    [upload] Uploading is not enabled. Skipping
[INFO]  Releasing to https://github.com/example/tipcalc@main
[INFO]  Announcing release
[INFO]    [announce] Announcing is not enabled. Skipping
[INFO]  Writing output properties to out/jreleaser/output.properties
[INFO]  JReleaser succeeded after 0.705 s

==================== STAGE 4: breaking change, v2.0.0 ====================

$ jreleaser changelog
[INFO]  JReleaser 1.27.0
[INFO]  Configuring with jreleaser.yml
[INFO]    - basedir set to /work/app
[INFO]    - outputdir set to /work/app/out/jreleaser
[INFO]  Reading configuration
[INFO]  git-root-search set to false
[INFO]  Loading variables from /root/.jreleaser/config.properties
[WARN]  Variables source /root/.jreleaser/config.properties does not exist
[INFO]  Validating configuration
[INFO]  Strict mode set to false
[INFO]  Reproducible set to false
[INFO]  Project version set to 2.0.0
[INFO]  Release is not snapshot
[INFO]  Timestamp is 2026-12-25T13:32:18.162074696Z
[INFO]  HEAD is at 7b1a9ef
[INFO]  Platform is linux-x86_64
[INFO]  yolo set to false
[INFO]  dry-run set to false
[INFO]  Generating changelog
[INFO]  Storing changelog: out/jreleaser/release/CHANGELOG.md
[INFO]  Writing output properties to out/jreleaser/output.properties
[INFO]  JReleaser succeeded after 0.107 s
----- out/jreleaser/release/CHANGELOG.md -----
## Changelog

## 🚀 Features
- 7b1a9ef 🚨 split the bill unevenly by weight------------------------
(no CHANGELOG.md)

==================== DONE: copying artifacts to out/ ====================

?? out/
v1.0.0
v1.1.0
````

# auto experiment notes

Status: complete

- Base image: `node:24-slim`
- Run date: 2026-12-25
- Review: `content/articles/intuit-auto.md`

## Findings

- **GitHub is required** for every useful command.
- **A forgotten label defaults to a patch release**, according to its own help text. Use `auto pr-check` to require one.
- **Development has slowed.** The last release was in November 2025, with only a few commits in 2026.
- **It releases without a review step** once a pull request is merged.

## Transcript

````text
==================== STAGE 1: v1.0.0 code, NO changelog ====================

$ auto --version
v11.3.6

==================== STAGE 2: what works without GitHub access? ====================

$ auto --help

      _________
     /\       /\                   _______ _     _ _______  _____
    /  \_____/  \                  |_____| |     |    |    |     |
   /   /     \   \                 |     | |_____|    |    |_____|
  /___/ \▔▔\  \___\
  \   \  \_/  /   /     ______ _______        _______ _______ _______ _______
   \   \     /   /     |_____/ |______ |      |______ |_____| |______ |______
    \   ▔▔▔▔▔   /      |    \_ |______ |_____ |______ |     | ______| |______
     \         /
      ▔▔▔▔▔▔▔▔▔

auto

  Generate releases based on semantic version labels on pull requests, and
  other pull request automation tools.

Synopsis

  $ auto <command> <options>

Setup Command

  init            Interactive setup for minimum working configuration.
  info            Determine the environment, check if auto is set up correctly,
                  and list plugins.
  create-labels   Create your project's labels on github. If labels exist it
                  will update them.

Pull Request Interaction Commands

  label       Get the labels for a pull request. Doesn't do much, but the
              return value lets you write you own scripts based off of the PR
              labels!
  comment     Comment on a pull request with a markdown message. Each comment
              has a context, and each context only has one comment.
  pr-check    Check that a pull request has a SemVer label and run all pr-check
              plugins.
  pr-status   Set the status on a PR commit
  pr-body     Update the body of a PR with a message. Appends to PR and will
              not overwrite user content. Each comment has a context, and each
              context only has one comment.

Release Commands

  version     Calculate a semantic version bump for the given changes.
              Requires all PRs to have labels for the change type.
              If a PR does not have a label associated with it, it will default
              to `patch` or whatever you configure the default label to.

              NOTE: This does not change the version of your project or
              anything in your repo. It just returns `patch`, `minor`, or
              `major`.
  changelog   Prepend release notes to `CHANGELOG.md`, create one if it doesn't
              exist, and commit the changes.
  release     Create a GitHub release for a tag. Defaults to last tag in
              branch.

              > NOTE: The tag must already be pushed to GitHub. If it isn't
              GitHub will create a tag pointing to the "to" option value.
  shipit      Context aware publishing.

              1. call from base branch -> latest version released (LATEST)
              2. call from prerelease branch -> prerelease version released
              (NEXT)
              3. call from PR in CI -> canary version released (CANARY)
              4. call locally when not on base/prerelease branch -> canary
              version released (CANARY)
  latest      Run the full `auto` release pipeline. Force a release to latest
              and bypass `shipit` safeguards.
  canary      Make a canary release of the project. Useful on PRs. If ran
              locally, `canary` will release a canary version for your current
              git HEAD. This is ran automatically from "shipit".

              1. In PR: 1.2.3-canary.123.0 + add version to PR body
              2. Locally: 1.2.3-canary.1810cfd
  next        Make a release for your "prerelease" release line. This is ran
              automatically by "shipit" in a prerelease branch.

              1. Creates a prerelease on package management platform
              2. Creates a "Pre Release" on GitHub releases page
              3. If ran from a PR build in a CI, posts the prerelease's full
              releases notes and expected version of the prerelease

              Calling the `next` command from a prerelease branch will publish
              a prerelease for just that branch, otherwise it will publish to
              the default prerelease branch.

Global Options

  -V, --version         Display auto's version
  -v, --verbose         Show some more logs. Pass -vv for very verbose logs.
  --repo string         The repo to set the status on. Defaults to looking in
                        the package definition for the platform
  --owner string        The owner of the GitHub repo. Defaults to reading from
                        the package definition for the platform
  --github-api string   GitHub API to use
  --plugins string[]    Plugins to load auto with. (defaults to just npm)
  -h, --help            Display the help output

$ auto shipit --dry-run
✖  error     No GitHub was found. Make sure it is available on process.env.GH_TOKEN.
Error: GitHub token not found!
    at Auto.loadConfig (/usr/local/lib/node_modules/auto/node_modules/@auto-it/core/dist/auto.js:288:19)
    at async execute (/usr/local/lib/node_modules/auto/dist/run.js:20:9)
    at async Object.runCli (/usr/local/lib/node_modules/auto/dist/run.js:128:5)
(exit 1)
$ auto changelog --dry-run
✖  error     No GitHub was found. Make sure it is available on process.env.GH_TOKEN.
Error: GitHub token not found!
    at Auto.loadConfig (/usr/local/lib/node_modules/auto/node_modules/@auto-it/core/dist/auto.js:288:19)
    at async execute (/usr/local/lib/node_modules/auto/dist/run.js:20:9)
    at async Object.runCli (/usr/local/lib/node_modules/auto/dist/run.js:128:5)
(exit 1)
$ env GH_TOKEN=invalid auto changelog --dry-run
(node:215) [DEP0190] DeprecationWarning: Passing args to a child process with shell option true can lead to security vulnerabilities, as the arguments are not escaped, only concatenated.
(Use `node --trace-deprecation ...` to show where the warning was created)
RequestError [HttpError]: Bad credentials
    at /usr/local/lib/node_modules/auto/node_modules/@octokit/request/dist-node/index.js:86:21
    at process.processTicksAndRejections (node:internal/process/task_queues:104:5)
    at async Job.doExecute (/usr/local/lib/node_modules/auto/node_modules/bottleneck/light.js:405:18) {
  (HTTP 401 response dump trimmed)
(exit 1)
$ env GH_TOKEN=invalid auto version --from v1.0.0
(node:302) [DEP0190] DeprecationWarning: Passing args to a child process with shell option true can lead to security vulnerabilities, as the arguments are not escaped, only concatenated.
(Use `node --trace-deprecation ...` to show where the warning was created)
RequestError [HttpError]: Bad credentials
    at /usr/local/lib/node_modules/auto/node_modules/@octokit/request/dist-node/index.js:86:21
    at process.processTicksAndRejections (node:internal/process/task_queues:104:5)
    at async Job.doExecute (/usr/local/lib/node_modules/auto/node_modules/bottleneck/light.js:405:18) {
  (HTTP 401 response dump trimmed)
(exit 1)

==================== DONE: copying artifacts to out/ ====================

v1.0.0
````

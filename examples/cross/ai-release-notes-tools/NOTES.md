# ai-release-notes-tools experiment notes

Status: complete

- Base image: `node:24-trixie-slim`
- Run date: 2026-12-25
- Review: `content/articles/ai-release-notes-tools.md`

## Transcript

````text
==================== STAGE 1: history to summarise (no AI key is supplied) ====================

==================== STAGE 2: changelog-bot without AI ====================

$ changelog-bot --help
Options:
  --help                  Show help                                    [boolean]
  --version               Show version number                          [boolean]
  --config                                                              [string]
  --repo-path                                                           [string]
  --changelog-path                                                      [string]
  --base-branch                                                         [string]
  --provider          [string] [choices: "openai", "anthropic", "gemini", "xai"]
  --release-tag                                                         [string]
  --release-name                                                        [string]
  --release-body                                                        [string]
  --language                                                            [string]
  --instructions                                                        [string]
  --instructions-file                                                   [string]
  --output                  [string] [choices: "pull-request", "file", "stdout"]
  --audience                                   [string] [choices: "all", "user"]
  --heading-link-style    Link style for the generated version heading
                              [string] [choices: "reference", "inline", "plain"]
  --full-changelog        Show the Full Changelog comparison line (use
                          --no-full-changelog to hide it)
  --check                                                              [boolean]
  --dry-run                                                            [boolean]
  --dry-run-json-report                                                [boolean]
  --fail-on-llm-error                                                  [boolean]
  --require-provider                                                   [boolean]
  --ai                                                                 [boolean]
  --why                   Optionally extract best-effort WHY notes     [boolean]
  --why-engine            WHY engine (jev is experimental)
                                                [string] [choices: "llm", "jev"]
  --why-max-prs                                                         [number]
  --why-max-chars-per-pr                                                [number]
  --why-confidence                   [string] [choices: "low", "medium", "high"]
  --why-label                                                           [string]
$ changelog-bot --release-tag v1.1.0 --release-name 1.1.0 --no-ai --dry-run
==== DRY RUN (no PR) ====
Provider: openai
Model: gpt-4o-mini
AI used: false
Fallback reasons: AI disabled by --no-ai
Prompt customization: requested=false, applied=false, sources=none, chars=0/16000, encoding=utf8
Prompt customization file: not_provided
Prompt customization reason: not requested
Metadata lookups: total=4, successful=0, degraded=4
Metadata fallback reasons: Commit ceb0840: commit pulls not found (404); Commit c30519d: commit pulls not found (404); Commit 200df45: commit pulls not found (404); Release v1.1.0: release notes not found (404)
Release outcome: release

## [v1.1.0] - 2026-12-25

### Added

- split the bill evenly among diners

### Fixed

- round totals to the cent

### Docs

- tidy up wording

[v1.1.0]: https://github.com/example/tipcalc/compare/v1.0.0...v1.1.0
**Full Changelog**: https://github.com/example/tipcalc/compare/v1.0.0...v1.1.0

$ changelog-bot --release-tag v1.1.0 --release-name 1.1.0 --no-ai --dry-run
==== DRY RUN (no PR) ====
Provider: openai
Model: gpt-4o-mini
AI used: false
Fallback reasons: AI disabled by --no-ai
Prompt customization: requested=false, applied=false, sources=none, chars=0/16000, encoding=utf8
Prompt customization file: not_provided
Prompt customization reason: not requested
Metadata lookups: total=4, successful=0, degraded=4
Metadata fallback reasons: Commit ceb0840: commit pulls not found (404); Commit c30519d: commit pulls not found (404); Commit 200df45: commit pulls not found (404); Release v1.1.0: release notes not found (404)
Release outcome: release

# Changelog

## [v1.1.0] - 2026-12-25

### Added

- split the bill evenly among diners

### Fixed

- round totals to the cent

### Docs

- tidy up wording

[v1.1.0]: https://github.com/example/tipcalc/compare/v1.0.0...v1.1.0
**Full Changelog**: https://github.com/example/tipcalc/compare/v1.0.0...v1.1.0

==================== STAGE 3: communique without a key ====================

$ communique --version
communique 1.11.0
$ communique --help
communique 1.11.0
Editorialized release notes powered by AI

Usage: communique [OPTIONS] <COMMAND>

Commands:
  completion  Generate a self-contained shell completion script
  generate    Generate release notes for a git tag
  init        Generate a communique.toml config file in the repo root
  publish     Publish an edited JSON draft without invoking an LLM
  sponsors    Show the companies sponsoring communique and the jdx.dev open
              source tools
  help        Print this message or the help of the given subcommand(s)

Flags:
  -v, --verbose          Enable verbose logging output
  -q, --quiet            Suppress progress output
  -c, --config <CONFIG>  Path to config file (default: communique.toml in repo
                         root)
  -h, --help             Print help
  -V, --version          Print version
$ communique init
Wrote /work/app/communique.toml
----- communique.toml -----
# Extra instructions appended to the system prompt.
# Use this to customize tone, style, or project-specific conventions.
#system_extra = ""

# Extra context included in every user prompt.
# Useful for project descriptions or recurring context.
#context = ""

[defaults]
#model = "claude-opus-5-5"
#max_tokens = 16384
#repo = "owner/repo"
#forge = "github"  # or "gitlab"; auto-detected from the git remote or GitLab CI
#forge_url = ""    # self-managed GitLab only, e.g. "https://gitlab.example.com"
#provider = "anthropic"
#base_url = ""
#openai_api = "auto"        # or "chat-completions" / "responses"
#openai_reasoning = "auto"  # or "always" / "never" for deployment names
#emoji = true
#verify_links = true
#match_style = true
#prefetch_prs = true  # false leaves the model to fetch PR descriptions one by one
------------------------
$ communique generate v1.1.0 --dry-run
  Discovering repository...
Error:   × LLM API error: ANTHROPIC_API_KEY not set (alternatively, configure
  │ workload identity federation with ANTHROPIC_FEDERATION_RULE_ID and
  │ ANTHROPIC_ORGANIZATION_ID)

(exit 1)

==================== DONE: copying artifacts to out/ ====================

?? CHANGELOG.md
?? communique.toml
v1.0.0
v1.1.0
````

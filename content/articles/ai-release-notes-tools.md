Title: AI Release Notes Tools Compared
Seo_Title: AI release notes tools compared: communique, changelog-bot, Copilot
Seo_Description: We compare three open-source AI release notes tools: communique, changelog-bot and GitHub’s copilot-release-notes. What each sends, needs and does without AI.
Date: 2026-12-25
Slug: ai-release-notes-tools
Ecosystem: Cross
Tags: ai, release-notes, github-integration, github-releases, cross, cli, hands-on
Experiment: examples/cross/ai-release-notes-tools/
Summary: A comparison of communique, changelog-bot and copilot-release-notes: what each needs, how it guards against mistakes, and when AI-written notes are worth it.

## The Short Version

| | communique | changelog-bot | copilot-release-notes |
|---|---|---|---|
| Made by | jdx (author of mise) | necoz-oss | GitHub |
| Runs as | Command line, any CI | Command line, GitHub Action | GitHub Action only |
| AI provider | Anthropic, OpenAI or any compatible server | OpenAI, Anthropic, Gemini or xAI | GitHub Copilot |
| Works without AI | No | Yes | No |
| Can use a local model | Yes | Not documented in its README | No |
| Writes to | `CHANGELOG.md`, GitHub release, file | Pull request, file, terminal | Action outputs |
| Version we looked at | 1.11.0 | 0.14.1 | 1.0.3 |

**What we tested:** we ran communique and changelog-bot in [a container](https://github.com/matthewdeanmartin/the_changelog_ecosystem/tree/main/examples/cross/ai-release-notes-tools) without an AI key. We did **not** generate notes with a model, so this page does not judge writing quality. Details of copilot-release-notes come from its documentation.

## Before You Use Any of Them

These tools send your commits, pull request text and sometimes code to an AI provider. Check that this is allowed for your project.

Models also make mistakes. They can invent a reason for a change or miss a breaking one. Keep a person between the draft and the published release.

## communique

[communique](https://github.com/jdx/communique) aims for release notes that read like an editor wrote them. The model can look at files and diffs, not just commit titles, and the tool checks links before publishing.

Its best idea is the draft step. You save an editable draft, change what you like, then publish it without calling the model again:

```bash
communique generate v1.2.0 --draft release.json --review-report review.md
communique publish release.json
```

It can use an OpenAI-compatible server on your own machine, which keeps your code private.

In our test it refused to start without a key, even with `--dry-run`:

```text
Error:   × LLM API error: ANTHROPIC_API_KEY not set
```

## changelog-bot

[changelog-bot](https://github.com/necoz-oss/changelog-bot) treats AI as optional. With `--no-ai` it produced a proper entry from our commits:

```markdown
## [v1.1.0] - 2026-12-25

### Added

- split the bill evenly among diners

### Fixed

- round totals to the cent

### Docs

- tidy up wording
```

"tidy up wording" was a code change, so "Docs" is a wrong guess by its keyword rules. Even without AI, review the result.

It fell back to the same kind of rules when no key was set, instead of failing. Add `--require-provider` if you want an error. By default it opens a pull request, which gives you a natural place to review.

The project is still 0.x and recommends pinning an exact version.

## copilot-release-notes

[copilot-release-notes](https://github.com/github/copilot-release-notes) is maintained by GitHub's CLI and Desktop team. It reads every pull request merged between two tags, including the diffs.

- **It flags doubt.** Entries the model is unsure about are returned separately for a person to check.
- **It follows your style** from `.github/release-notes-instructions.md`.
- **It needs a Copilot license** and a personal access token for a licensed user.

## Which One?

- **You want polished notes and will edit them:** communique.
- **You want a safe default, with AI as an extra:** changelog-bot.
- **Your organisation already pays for Copilot:** copilot-release-notes.
- **You are not sure you need AI:** you may not. [GitHub's generated notes]({filename}github-automatically-generated-release-notes.md), [git-cliff]({filename}git-cliff.md) and [Release Drafter]({filename}release-drafter.md) are free, predictable and keep your code where it is.

## Maintenance Status

| Tool | First published | Latest release | GitHub stars |
|---|---|---|---|
| communique | February 2026 | 2026-12-07 | 143 |
| changelog-bot | October 2025 | 2026-12-22 | 54 |
| copilot-release-notes | March 2026 | 2026-08-10 | 31 |

All three are young. Expect options and output to change.

## Verdict

**Verdict: Situational**

AI is useful for turning a long list of pull requests into something people will read. It does not replace knowing what changed. Start with a tool that produces a draft, and keep the final edit for yourself.

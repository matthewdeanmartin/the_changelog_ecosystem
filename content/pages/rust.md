Title: Rust Changelog and Release Tools
Date: 2026-05-31
Slug: rust
sortorder: 11
Summary: Compare 7 changelog and release management tools for Rust, including cargo-release, cocogitto, git-cliff.

## Recommended (4)
- **[cargo-release](../reviews/cargo-release/)** — Cargo subcommand for crate release automation; commonly combined with git-cliff or cargo-dist for changelog/release pipelines.
- **[cocogitto](../reviews/cocogitto/)** — Conventional Commits toolbox that checks commits, bumps versions and generates changelogs for any language.
- **[git-cliff](../reviews/git-cliff/)** — Highly customizable changelog generator from git history
- **[release-plz](../reviews/release-plz/)** — Rust crate release automation that updates changelogs with git-cliff, bumps Cargo.toml versions, publishes crates, and creates releases.
## Situational (2)
- **[cargo-dist](../reviews/cargo-dist/)** — Rust release distribution tool that generates CI and publishes artifacts/installers to GitHub Releases; often paired with changelog generators.
- **[cargo-smart-release](../reviews/cargo-smart-release/)** — Cargo subcommand for smarter Rust workspace releases, including changelog scaffolding and release simulation.
## Not Recommended (1)
- **[changelog-rs](../reviews/changelog-rs/)** — Changelog management tool in Rust

# The Change Log Ecosystem

[This is a static site with reviews of all the changlog tools](https://matthewdeanmartin.github.io/the_changelog_ecosystem/)

I forked keepachangelog-manager (now named keepachangelog-manager-fork) and realized it is undiscoverable.

If happen to be looking for a changelog/release manager tool consider it if

- You like keepachangelog 1.1.0 as your format standard
- You use semantic version, pep 440, or calver as your version standard
- You don't already have another preferred version bumper
- You prefer Markdown for your templating language
- You use Github or Gitlab as your Release page.

Otherwise, browse this site and pick one of the other tools.

I create this site with a mix of Sonnet, Codex, etc. This is slopumentation, but with quality checks.

## Roadmap

- Get tooling list and metadata from package repositories - DONE
- Write templated articles/reviews based on metadata - DONE
- LLM fill in nontemplated parts with web searched info - DONE
- Build script with non-content quality checks - DONE
- Validate all tools with an example project - TODO
- Update review with feedback from use, add links back to examples - TODO

## Contributing

Here is the contributor's website. I plan to better separate out how to add one more tool + review vs rebuilding the
whole site.
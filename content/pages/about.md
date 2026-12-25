Title: About
Seo_Title: About this site
Date: 2026-05-31
Slug: about
sortorder: 3
Dek: Who runs this site, how the reviews are done, and a conflict of interest.
Summary: Who runs The Changelog Ecosystem, how changelog tools are tested and reviewed, and the conflict of interest to know about.

## Why this exists

I maintain a changelog tool, [keepachangelog-manager-fork]({filename}../articles/keepachangelog-manager.md). While working on it I kept asking how it compared with everything else, and there was no good place to find out. So I made one.

It is also a way for people to find my tool.

## Conflict of interest

I review my own tool here. That review says so at the top and lists its limitations and alternatives. The verdict is still my own opinion of my own work, so compare it with the others before you choose.

## How reviews are done

Most tools are put through the same small project in a Docker container: three releases, including a breaking change. The [experiments](https://github.com/matthewdeanmartin/the_changelog_ecosystem/tree/main/examples) are public, so you can run them yourself.

- A review marked *hands-on* in its tags includes results from a real run.
- Other reviews are based on documentation. They are less reliable.
- Each review shows the version we looked at. The latest version is listed next to it when it is different.

Much of the text is drafted with AI. [AI credits]({filename}ai.md) has the details.

## What the verdicts mean

| Verdict | Meaning |
|---|---|
| Recommended | A good default for the job it does, sometimes with caveats |
| Situational | Useful if your needs match, or too new to be a default |
| Not recommended | Broken, abandoned, or replaced by something better |

## What is covered

Tools that write, check, or publish changelogs and release notes. Hosted products for customer announcements are a different thing, and are left out.

## Found a mistake?

Reviews and guides have a "Suggest a correction" link at the bottom. You can also [open an issue](https://github.com/matthewdeanmartin/the_changelog_ecosystem/issues).

Made by [Matthew Martin](https://github.com/matthewdeanmartin).

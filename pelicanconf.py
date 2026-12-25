import json
import re
import sys
import tomllib
from datetime import datetime
from pathlib import Path

import markdown
from markdown.extensions.toc import slugify

ROOT = Path(__file__).parent
sys.path.insert(0, str(ROOT))
from generate_pages import (  # noqa: E402
    ECOSYSTEM_LABELS,
    SKIPPED_ECOSYSTEM_PAGES,
    _rating_bucket,
    load_tool_ratings,
)

AUTHOR = 'The Changelog Ecosystem'
SITENAME = 'The Changelog Ecosystem'
SITESUBTITLE = 'Changelog and release tools, reviewed.'
REPO_URL = 'https://github.com/matthewdeanmartin/the_changelog_ecosystem'
SITEURL = ''
CURRENTYEAR = datetime.now().year
GENERATED_DATE = datetime.now().strftime('%Y-%m-%d')

PATH = 'content'
STATIC_PATHS = ['extra']
EXTRA_PATH_METADATA = {
    'extra/favicon.svg': {'path': 'favicon.svg'},
    'extra/preview.png': {'path': 'preview.png'},
}

TIMEZONE = 'UTC'

DEFAULT_LANG = 'en'

FEED_ALL_ATOM = None
CATEGORY_FEED_ATOM = None
TRANSLATION_FEED_ATOM = None
AUTHOR_FEED_ATOM = None
AUTHOR_FEED_RSS = None

LINKS = ()
SOCIAL = ()

DEFAULT_PAGINATION = 10

def _sort_by_sortorder(pages):
    return sorted(pages, key=lambda p: int(getattr(p, 'sortorder', 99)))

def _headings(content):
    """(id, text) for each h2, for the 'On this page' list."""
    return [
        (match[1], re.sub(r'<[^>]+>', '', match[2]))
        for match in re.finditer(r'<h2 id="([^"]+)">(.*?)</h2>', content or '')
    ]


def _latest_first(articles):
    by_title = sorted(articles, key=lambda a: a.title.lower())
    return sorted(by_title, key=lambda a: getattr(a, 'modified', a.date), reverse=True)


JINJA_FILTERS = {
    'sort_by_sortorder': _sort_by_sortorder,
    'headings': _headings,
    'latest_first': _latest_first,
}

def _heading_id(text, separator):
    """An id to link to, starting with a letter even for '1. Some heading'."""
    return re.sub(r'^[^a-z]+', '', slugify(text, separator)) or 'section'


MARKDOWN = {
    'extension_configs': {
        'markdown.extensions.codehilite': {'css_class': 'highlight'},
        'markdown.extensions.extra': {},
        'markdown.extensions.meta': {},
        'markdown.extensions.toc': {'slugify': _heading_id},
    },
    'output_format': 'html5',
}

# ── Data shared with the templates ───────────────────────────────────────────

VERDICT_LABELS = {
    'recommended': 'Recommended',
    'situational': 'Situational',
    'not_recommended': 'Not recommended',
}


def _load_tools():
    """Tools by review slug. Pages covering several tools are left out."""
    ratings = load_tool_ratings()
    by_slug = {}
    for tool in json.loads((ROOT / 'data' / 'tools.json').read_text(encoding='utf-8')):
        if tool.get('review_slug') and tool.get('gha_tier') in (None, 1):
            by_slug.setdefault(tool['review_slug'], []).append(
                {**tool, 'verdict': _rating_bucket(tool, ratings)}
            )
    return {slug: tools[0] for slug, tools in by_slug.items() if len(tools) == 1}


TOOLS = _load_tools()
TOOL_COUNT = sum(
    tool.get('ecosystem') != 'github-action'
    for tool in json.loads((ROOT / 'data' / 'tools.json').read_text(encoding='utf-8'))
)

LANGUAGES = [
    (key, label)
    for key, label in ECOSYSTEM_LABELS.items()
    if key not in SKIPPED_ECOSYSTEM_PAGES | {'c', 'github-action'}
]

# Guides in menu order: page slug, label, and the reviews that belong with it.
GUIDES = [
    ('changelog-schema-tooling', 'Changelog files',
     ['keep-a-changelog', 'keepachangelog', 'keepachangelog-manager', 'changelog-file-schemas',
      'changelog-validation-boundaries']),
    ('commit-schema-trailers-tags', 'Commit messages',
     ['conventional-commits-trailers-release-notes', 'gitmoji-emoji-commit-taxonomies',
      'git-trailers-release-metadata', 'git-tag-schemas-for-releases', 'conventional-changelog', 'git-cliff']),
    ('change-classification', 'Classifying changes',
     ['gnu-gnits-historical-change-logs', 'change-taxonomies-across-tools', 'keep-a-changelog', 'towncrier',
      'scriv', 'reno']),
    ('version-schema-tooling', 'Version numbers',
     ['semantic-versioning-changelog-workflows', 'version-schema-survey', 'version-bump-decision-rules',
      'version-validation-release-pipelines', 'semantic-release', 'release-please', 'gitversion',
      'nerdbank-gitversioning']),
    ('markup-template-docs-integration', 'Templates and docs',
     ['changelog-rendering-template-engines', 'docs-integration-boundaries', 'git-cliff', 'git-chglog',
      'towncrier', 'reno']),
    ('release-surfaces', 'Where releases appear',
     ['release-pages-and-registry-surfaces', 'github-automatically-generated-release-notes',
      'gitlab-changelogs', 'glab-release', 'release-cli']),
    ('task-tracking', 'Task files',
     ['todo-md-gfm-task-lists', 'portable-task-formats', 'task-fragments-to-changelog']),
]


def _load_changelog():
    text = (ROOT / 'CHANGELOG.md').read_text(encoding='utf-8')
    releases = []
    for section in re.split(r'^## ', text, flags=re.MULTILINE)[1:]:
        heading, _, body = section.partition('\n')
        match = re.fullmatch(r'\[([^\]]+)\](?: - (\d{4}-\d\d-\d\d))?', heading.strip())
        if not match:
            raise ValueError(f'Unexpected changelog heading: {heading}')
        if body.strip():
            releases.append({'name': match[1], 'date': match[2], 'html': markdown.markdown(body)})
    return releases


CHANGELOG = _load_changelog()
CREDITS = tomllib.loads((ROOT / 'data' / 'credits.toml').read_text(encoding='utf-8'))

DISPLAY_PAGES_ON_MENU = False
DISPLAY_CATEGORIES_ON_MENU = False

THEME = 'themes/simple-pages'

PAGE_URL = '{slug}/'
PAGE_SAVE_AS = '{slug}/index.html'
ARTICLE_URL = 'reviews/{slug}/'
ARTICLE_SAVE_AS = 'reviews/{slug}/index.html'

# content/pages/home.md is the front page, so there is no 'index' template here.
DIRECT_TEMPLATES = ['tags', 'sitemap', '404', 'humans', 'llms']
HUMANS_SAVE_AS = 'humans.txt'
LLMS_SAVE_AS = 'llms.txt'
# Templates list every article, so paginating only publishes duplicate pages.
PAGINATED_TEMPLATES = {}
SITEMAP_SAVE_AS = 'sitemap.xml'
ARCHIVES_SAVE_AS = ''
AUTHOR_SAVE_AS = ''
AUTHORS_SAVE_AS = ''
CATEGORY_SAVE_AS = ''
CATEGORIES_SAVE_AS = ''
TAG_URL = 'tag/{slug}/'
TAG_SAVE_AS = 'tag/{slug}/index.html'
TAGS_SAVE_AS = 'tags/index.html'

# commitizen experiment notes

Status: complete

- Base image: `python:3.13-slim`
- Run date: 2026-12-25
- Review: `content/articles/commitizen.md`

## Findings

- **Breaking changes are not marked.** In the default changelog, our `feat!` commit appears under "Feat" like any other feature. Only the version number hints that it breaks anything.
- **Badly formed commits vanish quietly.** "tidy up wording" was left out of the changelog without a warning. Use `cz check` if you need to catch those.
- **Nothing to release is an error.** `cz bump` exits with code 21 when no commit qualifies, so CI has to handle that case.
- **The changelog is only as good as the commits.** There is no step for editing entries before release.

## Transcript

````text
==================== STAGE 1: v1.0.0 code, NO changelog ====================

(no CHANGELOG.md)

==================== STAGE 2: configure the tool ====================

commitizen 4.21.1

==================== STAGE 3: a feature, a fix and a non-conventional commit ====================

==================== STAGE 4a: minor release ====================

$ cz bump --get-next
1.1.0
$ cz bump --changelog --yes
bump: version 1.0.0 → 1.1.0
tag to create: v1.1.0
increment detected: MINOR

[main b12f515] bump: version 1.0.0 → 1.1.0
 2 files changed, 16 insertions(+), 1 deletion(-)
 create mode 100644 CHANGELOG.md

Done!
----- CHANGELOG.md -----
## v1.1.0 (2026-12-25)

### Feat

- split the bill evenly among diners

### Fix

- **output**: round totals to the cent

## v1.0.0 (2026-12-25)

### Feat

- compute tip for a single bill
------------------------

==================== STAGE 4b: breaking change, major release ====================

$ cz bump --changelog --yes
bump: version 1.1.0 → 2.0.0
tag to create: v2.0.0
increment detected: MAJOR

[main 8a138da] bump: version 1.1.0 → 2.0.0
 2 files changed, 7 insertions(+), 1 deletion(-)

Done!
----- CHANGELOG.md -----
## v2.0.0 (2026-12-25)

### Feat

- split the bill unevenly by weight

## v1.1.0 (2026-12-25)

### Feat

- split the bill evenly among diners

### Fix

- **output**: round totals to the cent

## v1.0.0 (2026-12-25)

### Feat

- compute tip for a single bill
------------------------

==================== EXTRA: message checks and nothing to release ====================

$ cz check --message tidy up wording
commit validation: failed!
please enter a commit message in the commitizen format.
commit "": "tidy up wording
"pattern: (?s)(build|bump|chore|ci|docs|feat|fix|perf|refactor|revert|style|test)(\(\S+\))?!?: ([^\n\r]+)((\n\n.*)|(\s*))?$
(exit 14)
$ cz check --message fix: valid message
Commit validation: successful!
version = "2.0.0"
version_provider = "pep621"
8a138da bump: version 1.1.0 → 2.0.0
3bd248d feat!: split the bill unevenly by weight
b12f515 bump: version 1.0.0 → 1.1.0
$ cz bump --yes
bump: version 2.0.0 → 2.0.0
tag to create: v2.0.0

[NO_COMMITS_TO_BUMP]
The commits found are not eligible to be bumped
(exit 21)

==================== DONE: copying artifacts to out/ ====================

v1.0.0
v1.1.0
v2.0.0
````

---
id: p0f-52-index-counts-for-html
title: cleanup.sh checks the line count of any text file an INDEX lists, not only .md
phase: 0
agent: implementer
status: done
modules: [factory/scripts/cleanup.sh, factory/scripts/tests/board-scripts.sh]
depends_on: []
repo: knowledge-repo
severity: High
source: p3-13 pre-flight, 2026-12-23. cleanup.sh reports 76 drift findings of the form "line N of design/app/direction-1/INDEX.md has a count that is no number, or names no document" for rows such as "| [a01-public-home.html](a01-public-home.html) | HTML, 6 views | 248 |".
created: 2026-12-23
review_round: 1
review_lines: 1
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T21:41:02+0530
branch: 
---

# p0f-52 — cleanup.sh checks the line count of any text file an INDEX lists, not only .md

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Rule 4 asks for exact line counts in every INDEX, and the Phase 3 design folders list 38 HTML mockups each,
with their real `wc -l` count. `cleanup.sh`'s `line_counts` only takes a `.md` link or name as the row's
document, so every HTML row with a number is reported as "names no document". The check that should
prove those counts can't read them, and a gate that needs "no INDEX drift" (p3-13 AC4) can't pass. The
fix: any text file the row links or names is the row's document, and its count is checked like a `.md`'s.

## Acceptance criteria

- [x] AC1 — A row whose document is a link to, or a bare name of, a text file (`.md`, `.html`, `.css`, `.js`,
  `.json`, `.txt`, `.py`, `.sh`, `.swift`, `.yml`, `.yaml`, `.csv`, `.svg`) has its count checked against
  `wc -l`: a right count is silent, a wrong one is reported as "<file> has N lines, not M". A link with an
  anchor (`a07.html#s-empty`) names the file before the `#`.
- [x] AC2 — Nothing else changes: a row with no file is still "names no document"; a web link is still no
  document; a dash or `n/a` is still skipped; a fenced table is still an example. Every existing test passes.
- [x] AC3 — Test first: the new tests in `factory/scripts/tests/board-scripts.sh` fail on the old
  `cleanup.sh` and pass on the new one, and the card's log says so.

## Files to load

| File | Why |
|---|---|
| `factory/scripts/cleanup.sh` §6 index drift (`line_counts`) | the code to change |
| `factory/scripts/tests/board-scripts.sh` (the `cleanup` drift block) | where the tests go |

## Out of scope

- Any other drift rule; what counts as a document for "is not listed".
- The design INDEX files themselves.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-23, 1 item fixed (two new tests passed on the old code too; added row-level checks that fail on it).

## Review

- Round 1: PASS (0 Critical, 0 High, 1 Medium, 4 Low), reviewer-code, 2026-12-23, pinned 1abbb24
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | cleanup.sh:180 | a link with a title, `[a](a.md "title")`, no longer counts as a document: false "names no document" drift (none on the board today) |
  | 2 | Low | cleanup.sh:180,194 | the extension list is written twice |
  | 3 | Low | board-scripts.sh:641,643 | two of the new checks also pass on the old code; only the row checks fail on it |
  | 4 | Low | cleanup.sh:194 | a bare text-file name in an earlier cell now beats a .md link in a later one |
  | 5 | Low | cleanup.sh:172 | the edited comment line is ~130 characters |
  Full suite 522 ok, 0 FAIL; old cleanup.sh fails exactly the 4 new row checks; only design/app/direction-1..3 rows change, 76 false findings gone.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from the p3-13 pre-flight. Blocks p3-13 AC4.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: `line_counts` takes as a row's document a link to, or a bare name of, any text file (md html css js json txt py sh swift yml yaml csv svg); an anchor ends the name. Tests 52 (7 checks) added to board-scripts.sh. Old cleanup.sh: 4 failures (52 AC1 anchor, HTML row, bare-name row, wrong HTML count), output /private/tmp/claude-501/s/379745701382/scratchpad/p0f52-old2.txt. New: 0 failures, whole suite, /private/tmp/claude-501/s/379745701382/scratchpad/p0f52-new.txt. On the real board the 76 "names no document" findings are gone; it now reads the HTML rows and finds 38 real off-by-one counts in direction-1/INDEX.md (files with no final newline), sent to `p3-05-direction-1-money-admin-screens.m3-sample-sheet`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: PASS; findings filed as `p0f-53-index-counts-leftovers`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)

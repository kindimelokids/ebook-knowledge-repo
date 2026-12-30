---
id: p0f-53-index-counts-leftovers
title: cleanup.sh line counts, the leftovers of p0f-52
phase: 0
agent: implementer
status: done
modules: [factory/scripts/cleanup.sh, factory/scripts/tests/board-scripts.sh]
depends_on: []
milestone: side
repo: knowledge-repo
severity: Medium
source: p0f-52 round-1 PASS (1 Medium, 4 Low), 2026-12-23
created: 2026-12-23
review_round: 2
review_lines: 1
claimed_by: s-Prashants-MacBook-Pro-0e0fb9a0
claimed_at: 2026-12-31T01:37:21+0530
branch: 
---

# p0f-53-index-counts-leftovers — cleanup.sh line counts, the leftovers of p0f-52

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p0f-52` passed with one Medium and four Lows (quoted on its done card, Round 1). Rule 6 makes each a card. Nothing on the board trips them today.

## Acceptance criteria

- [x] AC1 — A link with a title (`[a](a.md "title")`, `[a](<a b.md> "t")`) is the row's document, as before p0f-52; a test shows it.
- [x] AC2 — The text-file extensions are written once and used by both the link and the bare-name rule.
- [x] AC3 — The two weak 52 checks are either removed or made to fail on the pre-p0f-52 code.
- [x] AC4 — The earlier-cell rule is either kept and stated in the `line_counts` comment, or a `.md` link wins as before; a test shows which.
- [x] AC5 — The `line_counts` comment is wrapped; the whole suite passes.

## Files to load

| File | Why |
|---|---|
| `factory/scripts/cleanup.sh` §6 (`line_counts`) | the code |
| `factory/scripts/tests/board-scripts.sh` (tests 52) | the tests |
| `projects/ebook-generator/board/done/p0f-52-index-counts-for-html.md` | the findings |

## Out of scope

- Any other drift rule.

## Pre-flight

- AC1: `target()` strips a link title; tests "53 AC1" (3 checks, 2 fail on the old code). AC2: one `ext` awk variable for both rules. AC3: the two weak 52 checks removed (the row checks stay). AC4: earlier-cell rule kept, stated in the `line_counts` comment; test "53 AC4". AC5: comment wrapped; board-scripts.sh 944 ok, 0 FAIL; merge-card.sh 270 ok, 0 FAIL; dry-run.sh exit 0.
- Round 1 fixes (tests only): AC4 table now `| File | Link | Lines |`, both orders pinned; strong checks for a wrong document name (M2, folded by coordinator exception). Mutants checked on the 52/53 block: anchor-kept, bare-mangled, link-wins, right-to-left each fail at least one check. Rerun under /bin/bash: board-scripts.sh 949 ok, 0 FAIL; merge-card.sh 270 ok; dry-run.sh exit 0.
- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 0 items fixed.

## Review

- Round 1: FAIL
  ````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/scripts/tests/board-scripts.sh:866,869 | The "53 AC4" test asserts nothing. The INDEX it builds has a 2-column header (`\| File \| Lines \|`) but the row is `` \| `site.css` \| [b.md](b.md) \| 3 \| `` (3 cells). The Lines cell is therefore `[b.md](b.md)`, not a number. `line_counts` prints `? 8` for that row whatever the document rule is. The check `silent "b.md has 1 lines, not 3"` can never fail. AC4 says "a test shows which"; the rule is stated in the comment, but no test pins it. | Mutant "a link in any cell beats a bare name" (a second loop looking for a link first): the whole 52/53 block still passes, 0 FAIL. Mutant "scan cells right to left": same, 0 FAIL. The rule can be reversed with a green suite. On a correct table (`\| File \| Link \| Lines \|`) the current code gives `3 site.css`, and the link-wins mutant gives `3 b.md`. |
| 2 | Medium | factory/scripts/tests/board-scripts.sh:853-860 (the removed `silent "a07.html"` and `silent "site.css"`) | AC3 allows removal, but it loses coverage. The remaining row checks only look for `line N of …`, which is the "names no document" message. They cannot see a wrong document name, which shows up as "X does not exist" or "X has N lines". Only the two removed checks caught that. | Mutant: target regex keeps the anchor (`[^)>]+\.(ext)[^)>]*[>)]`). Row 6 then names `a07.html#s-empty`, which gives a false "does not exist" finding. Every other 52/53 check still passes. Mutant: bare rule returns `s "x"`. It gives a false "site.cssx does not exist". Every other check still passes. Only the removed weak checks fail on these. |

Notes:
- Full tier; commits caa7180a (tests) and 35d35cc0 (cleanup.sh).
- AC1, AC2 and AC5 hold. AC4's behaviour and comment are correct; only its test is vacuous (finding 1).
- Real board: old and new `line_counts` give identical output for all 264 INDEX rows, 0 `?` rows; no new false findings.
- merge-card.sh 270 ok; dry-run.sh exit 0. board-scripts.sh not run in full; 52/53 checks replayed against the extracted awk.
- To fix finding 1: give the table a link column before `Lines`, assert a count on the bare file, and add a row with link and bare name in the other order.
  ````

- Round 2: PASS
  ````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| (none) | | | No Critical or High finding. Round 1 findings 1 (High) and 2 (Medium) are both resolved. | |

Notes:
- Scope: commit 1b591a63 changes only `factory/scripts/tests/board-scripts.sh`; `cleanup.sh` unchanged since round 1. The 52/53 block (lines 853-877) ran in a harness against the real `cleanup.sh` in a sandbox clone: 0 failures unmutated, all 14 checks pass.
- Round-1 mutants now caught: link-wins (2 AC4 checks), right-to-left (all 4 AC4 checks), anchor-kept ("52 AC1 no row names a document that is not there"), bare-mangled (that 52 check and an AC4 check). Extra mutant title-not-stripped fails both 53 AC1 checks.
- The new `silent` patterns are not vacuous: they match cleanup.sh's "is listed in ... but does not exist" and "has N lines, not M, in" messages, and failed under the relevant mutants.
- The AC4 test is no longer vacuous: `| File | Link | Lines |`, both cell orders pinned.
- No new gap; check count 944 + 5 = 949 matches the pre-flight.
  ````

- Closure: Passed (round 2 `VERDICT: PASS`, no findings; round 1 High 1 and Medium 2 fixed), 2026-12-31.

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p0f-52-index-counts-for-html`'s round-1 PASS.
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0: released to review/ (round 1). implemented; board-scripts 944 ok
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0: released to in-progress/. round 1 FAIL
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0: released to review/ (round 2). round 1 fixes
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0: released to done/. round 2 PASS

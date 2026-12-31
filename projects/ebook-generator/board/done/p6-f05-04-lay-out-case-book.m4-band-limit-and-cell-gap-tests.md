---
id: p6-f05-04-lay-out-case-book.m4-band-limit-and-cell-gap-tests
title: "Case book tests: pin the band's overflow limit and the gap between a numbered line's cells"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/test/render-case.test.ts, ebook-app/test/helpers/case-book.ts]
depends_on: [p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page]
milestone: side
repo: ebook-app
severity: Low
source: review of p6-f05-04-lay-out-case-book round 2, 2026-12-31 (findings 4 and 5)
claimed_by: s-Prashants-MacBook-Pro-77b1158a
claimed_at: 2026-12-31T08:44:07+0530
branch: card/p6-f05-04-lay-out-case-book.m4-band-limit-and-cell-gap-tests
created: 2026-12-31
review_round: 1
review_lines: 1
---

# p6-f05-04-lay-out-case-book.m4-band-limit-and-cell-gap-tests — Case book tests: pin the band's overflow limit and the gap between a numbered line's cells

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 2 findings 4 and 5 of `p6-f05-04-lay-out-case-book`: two tests that kill the two mutants the reviewer found alive. Tests only. Depends on `p6-f05-04-lay-out-case-book.f1-case-table-shape`, the split chain's last card.

## Acceptance criteria

- [x] AC1 — Finding 4 (Low), verbatim: "| 4 | Low | test/render-case.test.ts (round 1 High 2 test) | The overflow test only uses a title of about 184 characters (4 long lines), so it does not pin the band's limit. | Mutant: band threshold `size.height + 30pt`. All tests pass, and a title of about 100 to 145 characters (3 lines, needed 70.55 against 51.84) would be clipped with no mark. |"
  Done when a real-engine test renders a chapter title just past the band's two-line limit (about 100 to 145 English characters,
  3 lines of the long style) and asserts one overflow against the band's box; the mutant `size.height + 30pt` fails it.
- [x] AC2 — Finding 5 (Low), verbatim: "| 5 | Low | book.typ:584 (`numbered-line` cell join) | No test checks the gap between a line's cells. | Mutant `.join()` (no `h(step(theme, 1))`): every test passes, and the PDF would print "Amoxicillin500 mg…". |"
  Done when a real-engine test asserts a gap between a numbered line's cells (e.g. the dose run starts at least a space to the
  right of the drug run's end, or the extracted text has a space between them); the mutant `.join()` fails it.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f05-04-lay-out-case-book.md` | §Review: the round 2 verdict |
| `ebook-app/test/render-case.test.ts` | the tests to extend |
| `ebook-app/src/modules/render/adapters/typst/book.typ` (`band`, `numbered-line`) | what they pin |

## Out of scope

- Any change to `book.typ`: tests only.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-04-lay-out-case-book.m4-band-limit-and-cell-gap-tests at `d14d102` (base `612e258`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 2 file(s), 2 pass, 0 fail: `test/layout-case.test.ts` pass, `test/render-case.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/render-case.test.ts:423` real engine, m4 AC1: a chapter title just past the band's two lines (126 characters, three lines of the long style) is reported against the band's box (pass, d14d102) | yes |
  | AC2 | `test/render-case.test.ts:438` real engine, m4 AC2: a numbered line's cells are a space apart: the dose starts at least a space's width after the drug's end (pass, d14d102) | yes |

  ```
  pre-review p6-f05-04-lay-out-case-book.m4-band-limit-and-cell-gap-tests: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-28/p6-f05-04-lay-out-case-book.m4-band-limit-and-cell-gap-tests
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) no commit touches src/, so there is nothing the tests must precede
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 2 test file(s) are this card's: test/layout-case.test.ts test/render-case.test.ts
  PASS (t) test/layout-case.test.ts
  PASS (t) test/render-case.test.ts
  REVIEW light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f05-04-lay-out-case-book.m4-band-limit-and-cell-gap-tests: all checks passed
  ```
- Mutants, run against real Typst 0.15.1 with the case theme's fonts (book.typ restored after each; `git diff` empty):
  AC1: `needed > size.height + 30pt` in `band`: the AC1 test fails ("three lines are over the band's two: []", 0 !== 1), the AC2 test passes. Unmutated: a 126-character title gives one overflow, needed 70.55 pt against the box's 51.84 pt.
  AC2: `.join()` in `numbered-line`: the AC2 test fails (gap -7e-15 mm against a space of 0.926 mm), the AC1 test passes.
- Full suite: CI run https://github.com/kindimelokids/ebook-app/actions/runs/52892753281 on `d14d102`: Success. `tsc --noEmit` clean.
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | test/render-case.test.ts:~455 (AC2 `gap >= space - 0.001`) | The assertion ties the cell gap, which is a theme step (`step(theme,1)` = 3 mm), to the font's space width (0.926 mm in Georgia 10.5 pt). | Only if a font change makes a space wider than 3 mm does the test go red with no bug in the code. Not realistic, so it is no blocker. |
| 2 | Low | test/render-case.test.ts:~437 (AC1 `neededPt` window) | The window of +10 to +30 pt over the band holds only for exactly three lines (70.55 against 51.84). | A font or metric change that moves the title to 2 or 4 lines fails loudly (count 0, or needed about 90 pt). It fails rather than passing wrongly, so it is acceptable. |

Notes:
- Both tests pass under real Typst at d14d102 (2 pass, 0 skipped).
- Mutants: `size.height + 30pt` in band (book.typ:563) fails AC1 only; `.join()` in numbered-line (book.typ:592) fails AC2 only.
- AC2's measure is relative and has a wide margin (3 mm gap vs 0.93 mm space); the no-kerning assumption could only hide the mutant at ~0.9 mm kerning.
- No flake source; deterministic, one render per case.
````

Lows 1-2: no action; the reviewer judged both fail-loud, not false passes (coordinator 2026-12-31).

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: filed from `p6-f05-04-lay-out-case-book` round 2 finding(s) 4 and 5 (rule 6, code card; coordinator's instruction).
- 2026-12-31 s-Prashants-MacBook-Pro-77b1158a: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-77b1158a: pre-review at `d14d102`: OK, all checks passed; the card's tests 2 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-77b1158a: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-77b1158a: Closure: Passed (round 1 `VERDICT: PASS`, 2 Lows, no action). Branch head `d14d102` (CI Success: https://github.com/kindimelokids/ebook-app/actions/runs/52892753281); origin/master was already in it. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, `--ci` on that run, `--suite 'npx tsc --noEmit'`) as `7b9ad5b` on the app's master after two lost races (merge commits `6751286`, `ebfa163`, each green in CI); merge-commit CI run https://github.com/kindimelokids/ebook-app/actions/runs/52897851157. coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52897851157
- 2026-12-31 s-Prashants-MacBook-Pro-77b1158a: released to done/. round 1 PASS

---
id: p6-f03-04-compose-course-book.m2-module-map-row
title: "Module map row `layout`: compose takes the pictures"
phase: 6
agent: architect
reviewer: reviewer-architecture
status: done
severity: Low
modules: [projects/ebook-generator/architecture/module-map.md]
depends_on: [p6-f03-04-compose-course-book.m1-gathered, p6-f02-17-local-order-makes-the-book.m3-gathered]
milestone: side
repo: knowledge-repo
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-c24486af
claimed_at: 2026-12-30T23:56:41+0530
branch: 
review_round: 1
review_lines: 1
---

# p6-f03-04-compose-course-book.m2-module-map-row — Module map row `layout`: compose takes the pictures

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p6-f03-04-compose-course-book.m1-gathered` AC1, moved here by the coordinator on 2026-12-30: `module-map.md` was
held by `p6-f02-17-local-order-makes-the-book.m3-gathered`, so the m1 card could not edit it. Row 3 (`layout`) still
reads `compose(content, format) → RenderInput`; the code takes `compose(content, format, pictures?)`.

## Acceptance criteria

- [x] AC1 — Given `architecture/module-map.md` row 3, then it reads `compose(content, format, pictures?) → RenderInput`,
  matching `src/modules/layout/index.ts` at the app master after the m1 card's merge, and the file stays at most 300 lines.
- [x] AC2 — Given the `jobs` and `app` rows, then `jobs` names the exported `DEFAULT_POLLING_SECONDS` (the default
  `createJobs` polling interval) and `app` says compositions are kept on `globalThis` and that under `next dev` a
  reload stops every other kept one (p6-f02-17-local-order-makes-the-book.m3-gathered round 1 Low 1).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/architecture/module-map.md` §Modules row 3 | the row |

## Out of scope

Any row but `layout`, `jobs` and `app`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist, in `p6-f03-10-attempt-makes-book.m1-gathered`'s Pre-flight (2026-12-30).

## Review

- Folded into p6-f03-10-attempt-makes-book.m1-gathered, reviewed there in round 1 (PASS, 2026-12-30). Its AC1 evidence: the `layout` row reads `compose(content, format, pictures?)` (`src/modules/layout/index.ts:23`); AC2: the `jobs` row names `DEFAULT_POLLING_SECONDS` (`jobs/index.ts:3`), the `app` row says compositions are kept on `globalThis` and a dev reload stops every other kept one (`app/composition.ts:29-41, :142`). The reviewer: "the folded m2 card's AC1 and AC2 are met".
- Round 1: PASS, 2026-12-30 (the verdict of `p6-f03-10-attempt-makes-book.m1-gathered`, which reviewed this card's work)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | ebook-app src/modules/generation/fit.ts:64 (`pagesOver`), :70 (`canLose`) | AC6's new page model fixes the finding's input. But for chapters over 800 words it counts fewer pages lost per cut than the real theme loses. A cut that loses pages is then spread over more chapters, and the book drops far past N+1. The author has no evidence for "no regression" beyond the committed matrix, which passes. | I ran a real Typst 0.15.1 sweep of 48 books (N from 26 to 58; the suggested chapter count +1 and +2; writers exact, +30% and -30%), base 20cd46d against head d307b81. Worse at head: N=58 in 10 chapters, +30%: renders 69,59 at base and 69,49,57,60 at head, with 5 rewrites at base and 15 at head. N=42 in 7, +30%: 2 renders and 4 rewrites at base, 4 renders (50,37,41,43) and 10 rewrites at head. N=52 in 8, exact: 2 renders and 2 rewrites at base, 4 renders (56,50,51,52) and 5 rewrites at head. Better at head: N=34 in 6, exact: 5 renders and 7 rewrites, down to 3 and 3. N=46 in 9, +30%: failed at base after 6 renders, fits at head in 3. N=58 in 10, -30%: 4 renders down to 3. No book fails at head that fit at base. The cost is extra AI chapter writes, and fewer regenerations left for a chapter the checks then fail. |
| 2 | Medium | architecture/module-map.md:37 (row `jobs`, responsibility sentence) | The row's interface now says "no `step(name, fn)`", but its responsibility sentence still says `jobs` runs queues "with delays and resumable steps". | A planner who reads the responsibility sentence first, as `board/todo/p6-f05-09-attempt-makes-every-type.md:35` does ("a resumable `jobs.step`"), expects `jobs` to provide steps. That is the failure finding 5 was raised to stop. |
| 3 | Medium | board card front matter `modules:` | The board commit badb27f7 edits `architecture/account-deletion.md` (lines 38, 51, 111), and AC3 requires that edit, but `modules:` does not name the file. claim.sh's check for overlapping modules could not have protected it. | A card holding `account-deletion.md` could have been claimed at the same time. I checked: no card in in-progress/ or review/ holds it, and no other commit touched it in that window. No harm occurred. |
| 4 | Low | ebook-app test/generation.test.ts:913-1084 | The new tests are named after the parent card's criteria, not this card's. AC4 and AC5 tests are both named "AC4:". AC6, AC7 and AC8 tests are named "AC2:". Only the comments map them to AC4-AC8. | A reviewer or `pre-review.sh` looking for "AC6" by name finds nothing. The evidence table has to be trusted. |
| 5 | Low | architecture/module-map.md:57 (row `generation`) | The row now says it was read against `a7e123f`, but it still cites `9156ba0` in two places: "on `9156ba0` one attempt only" and "`endedReason` only `attempts-failed` on `9156ba0`". Both statements are still true at `a7e123f`. | A reader cannot tell whether those two statements were re-checked. Wording only. |

Notes:
- `tsc` exit 0 at d60ca97 and d307b81. At d60ca97: 120 pass, 2 fail (AC6, on behaviour). At d307b81: 122 pass, 0 fail; real-engine cases 83/83. CI run 52795835642: Success on d307b81.
- Mutants M4 and F20 killed. The edited "no regeneration left to spend" test is legitimate.
- Map rows for `generation`, `jobs`, `layout`, `app` match the code; the folded m2 card's AC1 and AC2 are met; module-map.md 299 lines. Dropping `jobs.step` is consistent with ADR 0002 D4 as qualified by known-issues.
- AC7 and AC10 recorded-not-fixed are allowed outcomes.
- Not verified: M1-M3, F3, F24; the 48-book sweep is a sample.
````


## Handoff log

- 2026-12-30 coordinator: filed from `p6-f03-04-compose-course-book.m1-gathered` AC1 (owner-delegated 2026-12-30: recommended option).
- 2026-12-30 coordinator: AC2 added from p6-f02-17...m3-gathered round 1 Low 1 (map drift, same file).
- coordinator 2026-12-30: folded into p6-f03-10-attempt-makes-book.m1-gathered (AC1 and AC2 done there, read against app master: `layout.compose(content, format, pictures?)`, `jobs` `DEFAULT_POLLING_SECONDS`, `app` compositions kept on `globalThis`, a dev reload stops every other kept one). The coordinator will close this card.
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: claimed to close; done in `p6-f03-10-attempt-makes-book.m1-gathered` (merged as `fb9681f`'s board work, rows in `module-map.md`). Closure: Passed (round 1 `VERDICT: PASS`, in that card).
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: released to review/ (round 1). folded into p6-f03-10...m1, reviewed there
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: released to done/. folded into p6-f03-10...m1

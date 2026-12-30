---
id: p6-f02-08-form-complete-and-pages.m2-chapter-part-reach
title: "Rendered words: the order.part.chapter reach check is met trivially by another sentence"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/test/rendered-words.test.ts, ebook-app/test/helpers/conditionals.ts]
depends_on: [p6-f02-08-form-complete-and-pages.m1-gathered]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-30T23:20:39+0530
branch: card/p6-f02-08-form-complete-and-pages.m2-chapter-part-reach
created: 2026-12-30
milestone: side
review_round: 1
review_lines: 1
---

# p6-f02-08-form-complete-and-pages.m2-chapter-part-reach — The `order.part.chapter` reach check is met trivially

Implementer effort: Sonnet medium. Reviewer: reviewer-code, Opus medium.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f02-08-form-complete-and-pages.m1-gathered` round 1, 2026-12-30, Low (a pre-existing weakness, not caused by that card), verbatim
from the reviewer: "`order.part.chapter`'s reach check is met trivially by "हर अध्याय में…" (possible Low follow-up)."

`order.part.chapter` is "अध्याय {n}" in Hindi. Its only fixed part is the word "अध्याय". The AC15 reach check in `test/rendered-words.test.ts`
("every conditional that draws words is reached") accepts any reading that holds that word, and a sentence such as "हर अध्याय में ..." on the
order's page holds it whether or not the part of a failed order is ever drawn. Concrete failure: a mutant that stops drawing the part
(`order.failed.part`'s "कहाँ: {part}।" with a chapter number) still passes AC15 for `order.part.chapter`.

## Acceptance criteria

- [ ] AC1 — The reach check for `order.part.chapter` is met only by a reading that shows the part as `order.failed.part` draws it (a chapter
  number after "अध्याय", under "कहाँ:"), not by the word alone. The way is the one `READS_AS_ALWAYS_DRAWN` in `test/helpers/conditionals.ts` took for
  `form.error.pages.min`, or a stricter pattern for the key; any keys of `KNOWN` whose only fixed part is one short common word get the same.
- [ ] AC2 — A mutant that removes the part from the failed order's page (`order-screen.tsx`, local only, restored) fails AC15; recorded on the card.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/test/rendered-words.test.ts`, `ebook-app/test/helpers/conditionals.ts` | the check and the list |
| `board/done/p6-f02-08-form-complete-and-pages.m1-gathered.md` (or `review/`) | §Review round 1, the note |

## Out of scope

- `src/`, `test/helpers/explore.ts`: a change there is a re-cut.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 1 item fixed (a tsc self-reference in the new test, fixed with an exported `Say` type).

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f02-08-form-complete-and-pages.m2-chapter-part-reach at `3058af1` (base `c6cbc2b`), 2026-12-30: OK, all checks passed. Review tier: light (effort medium): 0 changed source lines (at most 200), no payment, refund, deletion, auth or migration path.
  The card's tests (`pre-review.sh --tests`): 2 file(s), 2 pass, 0 fail: `test/conditionals.test.ts` pass, `test/rendered-words.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `SHOWN_AS` in `test/helpers/conditionals.ts` (`order.part.chapter` as `order.failed.part` draws it: "कहाँ: अध्याय \d+।"; also the six `order.stage.*`, three `order.mark.*` as a stage row, and `order.count` after a mark); used by `wasSeen` in `test/rendered-words.test.ts`; guard test "a key whose only fixed part is a short common word..." shows each pattern matches the drawn text and not "हर अध्याय में...", "आपकी किताब तैयार है" and other sentences; test first, failed (no export `SHOWN_AS`), then green | yes |
  | AC2 | Two local mutants, restored (`git checkout`), run with `--test-name-pattern='every conditional'`: (1) `order-screen.tsx` drops the part (`failureWords(...).slice(0, 3)`): FAILS, `state === 'ended' shows "order.failed.part"` and `"order.part.chapter"`, never seen; (2) `order-words.ts` draws the back-cover words in place of the chapter part: FAILS, `"order.part.chapter"`, never seen (`order.failed.part` still seen). Baseline passes (13 of 13 in the file). | yes |

  ```
  pre-review p6-f02-08-form-complete-and-pages.m2-chapter-part-reach: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-37/p6-f02-08-form-complete-and-pages.m2-chapter-part-reach
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) no commit touches src/, so there is nothing the tests must precede
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 2 test file(s) are this card's: test/conditionals.test.ts test/rendered-words.test.ts
  PASS (t) test/conditionals.test.ts
  PASS (t) test/rendered-words.test.ts
  REVIEW light (effort medium): 0 changed source lines (at most 200), no payment, refund, deletion, auth or migration path
  OK pre-review p6-f02-08-form-complete-and-pages.m2-chapter-part-reach: all checks passed
  ```
<!-- pre-review.sh: end -->

Full suite: GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/52808136708 (head `3058af1`): Success (tsc, npm test, build).

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| - | - | - | No Critical, High, Medium or Low findings. | - |

Notes:
- Light tier, test-only: 67 insertions, 2 deletions across `test/helpers/conditionals.ts` and `test/rendered-words.test.ts`, both declared modules. `test/conditionals.test.ts` and `test/rendered-words.test.ts` pass 14/14.
- AC1 met: `SHOWN_AS` gives `order.part.chapter` the pattern `कहाँ: अध्याय \d+।`; the guard test rejects "हर अध्याय में एक सवाल है।", "अध्याय 3 में" and "कहाँ: हर अध्याय में"; all 11 patterns are seen on the live page; a new key without a drawn example fails the guard.
- AC2 met against the base check (c6cbc2b): mutant A (part not drawn) — new check names both keys, old names only `order.failed.part`. Mutant B (back-cover words for a chapter) — new check fails, old check passes 1/1. Both reverted.
- Not checked: each of the other `SHOWN_AS` patterns mutated individually; CI run 52808136708 taken from the card.
````

- Closure: Passed (round 1 `VERDICT: PASS`, no findings), 2026-12-30. Merged by `merge-card.sh` as `45090ba` on the app's master (coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52808136708 at `3058af1`; the narrow suite was `tsc`, `test/conditionals.test.ts` and `test/rendered-words.test.ts`, 14 of 14).

## Handoff log

- 2026-12-30 implementer: filed from the round 1 note of `p6-f02-08-form-complete-and-pages.m1-gathered` (coordinator instruction), a Low.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: pre-review at `3058af1`: OK, all checks passed; the card's tests 2 pass, 0 fail; review tier light (effort medium).
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: released to done/. round 1 PASS

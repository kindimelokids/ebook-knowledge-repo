---
id: p6-f05-08-type-attempt-tests.f1-fit-direction-follows-askfor
title: Fix surviving finding — the how-to fit's direction check fails f03-10's askFor loop
phase: 6
agent: test-writer
reviewer: reviewer-code
status: done
modules: [ebook-app/tests/f05-types, ebook-app/tests/PENDING]
depends_on: []
repo: ebook-app
severity: High
parent: p6-f05-08-type-attempt-tests
depth: 1
source: review of p6-f05-08-type-attempt-tests round 2, 2027-01-02
created: 2027-01-02
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2027-01-02T05:12:43+0530
branch: card/p6-f05-08-type-attempt-tests.f1-fit-direction-follows-askfor
review_round: 1
review_lines: 1
---

# p6-f05-08-type-attempt-tests.f1-fit-direction-follows-askfor — fix surviving finding: fit-direction-follows-askfor

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p6-f05-08-type-attempt-tests`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | tests/f05-types/how-to-fit.test.ts:49 (also :50), as used by the "under N" tests at :88-90 | The check "when the book is over, a regenerated chapter's `feedback.targetWords` must be below the words it last wrote" (and the reverse when under) goes further than 09 AC4 and f03-10 AC2. f03-10's own loop (attempt.ts:206) sends `askFor(aim, asked)`, which corrects each target for the writer's bias. With a writer that writes short, a cut's corrected ask is larger than the words the chapter last wrote whenever the cut is under about 29%. | I ran a simulation with the real `wordTargets`, `wordsPerPage` and `askFor` from src/modules/generation/fit.ts on the suite's own page model (`HOWTO_WORDS_PER_PAGE` 250, the outline targets 851/854), for the English "under N" test (delta −2, writer ×0.71 on every write). Pages went 44, then 58 (over), then 51, which is inside N to N+2, so the book is valid. In the 58-page step, chapter 1 had written 1764 words and was asked for 1793. `checkWordFit` then fails with "a cut asks for fewer", even though the book landed and 09 AC4 ("uses f03-10 AC2's loop") is met word for word. 09 AC1 says the suite must pass unchanged, so a 09 that reuses f03-10's loop cannot pass. The simulation runs one chapter at a time. The real `writeAgain` groups chapters in runs of `k`, but the same `askFor` correction applies, so the inflated ask remains. |
>
> (From the same verdict's Notes, folded here by the coordinator's direction)
> - The `notEqual(target, lastAsked)` check would also fail f03-10's "ask once more for LEAST_CHAPTER_WORDS" branch; these fixtures cannot reach it (Low).

## Reproduction

```sh
# A throwaway sketch of p6-f05-09 whose how-to fit reuses the real wordTargets and askFor (src/modules/generation/fit.ts)
# on the suite's page model; then, in the card's worktree with the sketch in place:
node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 tests/f05-types/how-to-fit.test.ts
```

Observed 2027-01-02 (reviewer's simulation): the English under-N book goes 44 → 58 → 51 pages and lands, yet `checkWordFit` fails at `how-to-fit.test.ts:49` "a cut asks for fewer" (chapter 1 wrote 1764 words, asked 1793).

## Acceptance criteria

- [x] AC1 — Given a sketch whose how-to fit reuses the real `wordTargets` and `askFor`, when `how-to-fit.test.ts` runs on the
      reviewer's under-N case (44 → 58 → 51), then it passes: no check compares a chapter's new target with the words it last wrote,
      and a re-ask with the same target (f03-10's LEAST_CHAPTER_WORDS branch) is allowed.
- [x] AC2 — The **class** is addressed: every check of the how-to fit's words (`how-to-fit.test.ts`, `how-to-bias.test.ts`) is
      read against f03-10's loop (`askFor`, `wordTargets`, the LEAST_CHAPTER_WORDS re-ask); the suite keeps only what that loop
      always does: regeneration of named chapters with word targets, at most 2 each, 2 to 6 fit renders, the book landed or page-fit;
      a direction check only if that loop cannot break it (the sum of the regenerated chapters' targets against their last asks).
- [x] AC3 — The round 1 wrong sketches (a) render once and fail, (b) re-render the same book 6 times, still fail, recorded as
      `- Mutant:` lines.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/tests/f05-types/how-to-fit.test.ts`, `support.ts`, `VERIFY.md` | the defect |
| `ebook-app/src/modules/generation/fit.ts`, `attempt.ts` (read only) | f03-10's loop: `askFor`, `wordTargets`, `writeAgain` |
| `projects/ebook-generator/board/done/p6-f05-08-type-attempt-tests.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (§Code — a test-first card, and the shared items) on 2027-01-02, 0 items fixed. `tsc --noEmit` clean; `chain.sh --check-base` exit 0; `pre-review.sh` (a)-(e) PASS. CI run 345 Success on `0deb8dc` (https://github.com/kindimelokids/ebook-app/actions/runs/53218315530).

<!-- self-review: begin. Written once by pre-review.sh --write from factory/standards/review-lessons.md -->
Self-review (`factory/standards/review-lessons.md`): tick each class once checked, or say on its line why it cannot apply.
- [x] 1. A change to the code leaves its tests green (a mutant survives): For each behaviour you added, flip a condition, drop a guard, swap two arguments or return early in src, run your tests, restore; any mutant that survives gets a test ([Self-run mutants](#self-run-mutants)) Mutants below, on a throwaway how-to sketch of `p6-f05-09` whose fit is f03-10's (`wordTargets`, `wordsPerPage`, `askFor`, the LEAST_CHAPTER_WORDS re-ask, imported from `src/modules/generation/fit.ts`), scratch clone, never committed. A sketch allowing 7 regenerations a chapter survives: on these fixtures f03-10's loop lands before any chapter's third, so `:53` cannot see it (the check stays, as the coordinator asked)
- [x] 2. A test does not assert what its name says: Read each test beside its name: "X comes before Y" checks the order, not only that both appear; a test named for an AC asserts that AC's outcome The two test names lost "new" ("with word targets"); each asserts what it says
- [x] 3. A shape, name or URL clashes with the module map, surface map or a later card: Read the module-map and surface-map rows of every interface and route you touch, and the ACs of every todo card that depends on yours; match field names and URLs exactly (returnTo=, endedAt) and do not pin with strict equality a shape a later card must extend No shape changed; `p6-f05-09` AC4 ("uses f03-10 AC2's loop") is what the fix lets pass
- [x] 4. Figures measured on a stale base, not on today's master: Re-measure every figure your card states on today's master and the merged theme, not the numbers written in the card Numbers from today's `fit.ts` on the chain tip `1f0768d`: LEAST_CHAPTER_WORDS 490, START.wordsPerPage 580
- [x] 5. Layout checked by the text present, not by the page under real Typst: Render under real Typst and check positions, order and overflow marks; anything too big for its box is reported, never clipped silently No layout; `how-to-bias.test.ts` (real Typst) is unchanged and has no direction check
- [x] 6. Hindi or other non-Latin text set wrong: No letter-spacing on Devanagari, natural grammar, upright text; look at the rendered Hindi and Urdu, not only the Latin sample No Hindi text changed; the 2 Hindi how-to tests of the 4 pass on the sketch
- [x] 7. Count everything the card names: List every item, word, field and case the card names, read the schema for each field before deciding what to measure, and check your output covers each one The verdict names 2 checks (`:49`, `:50`) and its Notes 1 (`notEqual`, `:47`): all 3 removed
- [x] 8. Two texts disagree after the change: Search every file that states the rule or value you changed (grep its key words) and bring each one in line, or name it out of scope `VERIFY.md` invariant 7 and the file's head comment say the same; grep for "new word", "a cut asks", "direction" finds nothing else
- [x] 9. A fix covers one path and the class stays (half-fixed, or a fix that breaks something): After a fix, name the class of the defect and check every path that has it; re-run the tests the fix could break The class: a check of the how-to fit's words that f03-10's loop can break. Also tried, the sum of the regenerated chapters' targets against their last asks: f03-10 breaks it too (the first change's ask is uncorrected: a writer 29% short on a 3000-word chapter, one page more at 580 words, asks 2130 + 580 = 2710 < 3000 while the book is under N), so no direction check is kept. `how-to-bias.test.ts` checks only 2 fit renders and a regeneration
- [x] 10. An AC is ticked but not met: For each ticked AC, read its exact words against the evidence row; tick only what the evidence proves AC1-AC3 read against the rows below
- [x] 11. A claim the cited source does not support: Open each cited page and find the sentence that says it; otherwise tag the claim `UNVERIFIED` `askFor`, `wordTargets` and LEAST_CHAPTER_WORDS as in `fit.ts:10, :20, :131, :179` and `attempt.ts:266-271` on `1f0768d`
- [x] 12. A file outside the card's declared modules is changed: Before each commit, check the diff's paths against the card's `modules:` (`pre-review.sh` check a) `pre-review.sh` (a) PASS: only `tests/f05-types`
  Mutants, one line each: `- Mutant: <file:line> <change>, killed by <test file:line>`.
<!-- self-review: end -->

Self-run mutants (on the throwaway f03-10-loop how-to sketch; it passes all 4 of `how-to-fit.test.ts`, and failed `:49` before the fix: 44 → 58 → in range, "chapter 3, which wrote 1761 words, was asked for 1787: a cut asks for fewer"):
- Mutant: round 1 wrong sketch (a), render once and fail when outside, killed by `how-to-fit.test.ts:28` (2 of 4) and `:66` (2 of 4).
- Mutant: round 1 wrong sketch (b), the same book rendered 6 times with no chapter regenerated, killed by `how-to-fit.test.ts:41` (2 of 4) and `:66` (2 of 4).
- Mutant: sketch regenerates with no word target, killed by `how-to-fit.test.ts:45` (4 of 4).

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-08-type-attempt-tests.f1-fit-direction-follows-askfor at `0deb8dc` (base `1f0768d`), 2027-01-02: OK, all checks passed. Review tier: light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 0 file(s), 0 pass, 0 fail.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | The f03-10-loop sketch (`wordTargets`, `wordsPerPage`, `askFor` from `fit.ts`) passes `how-to-fit.test.ts` 4 of 4; before the fix it failed the English under-N test at `:49`, "the book had 58 pages, over 52, and chapter 3, which wrote 1761 words, was asked for 1787: a cut asks for fewer" (44 → 58 → in range, the reviewer's run). No check compares a target with the words last written; `notEqual(target, lastAsked)` is gone, so the LEAST_CHAPTER_WORDS re-ask passes | yes |
  | AC2 | The class: `how-to-fit.test.ts:22-55` keeps what f03-10's loop always does: 2 to 6 fit renders (`:28-29`), named chapters regenerated before each later fit render (`:41`), each with a word target (`:45`), at most 2 each (`:53`); the book lands (`:66`) or fails on page-fit with its last fit render outside (`:87`, `:96`). The sum-of-targets direction check is broken by f03-10 too (Self-review 9), so none is kept. `how-to-bias.test.ts:157-163` checks no direction (unchanged). VERIFY.md invariant 7 says the same | yes |
  | AC3 | Round 1 wrong sketches (a) and (b) fail 4 of 4 on the sketch (`- Mutant:` lines above); on today's code `how-to-fit.test.ts` fails 4 of 4, each "generation did not fit the how-to (p6-f05-09): the attempt failed at chapters (writer): a how-to has no part {kind: chapter, ...}" | yes |

  ```
  pre-review p6-f05-08-type-attempt-tests.f1-fit-direction-follows-askfor: origin/card/p6-f05-08-type-attempt-tests...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-31/p6-f05-08-type-attempt-tests.f1-fit-direction-follows-askfor
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) no commit touches src/, so there is nothing the tests must precede
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 0 test file(s) are this card's: none
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f05-types/how-to-bias.test.ts tests/f05-types/how-to-fit.test.ts tests/f05-types/pictures.test.ts tests/f05-types/whole-page-fit.test.ts
  PASS (t) no test file is this card's, so none ran
  REVIEW light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f05-08-type-attempt-tests.f1-fit-direction-follows-askfor: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1: PASS, 2027-01-02

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| none | | | No Critical or High finding. | |

Notes:
- Round 2 High fixed: the direction checks, the `lastWords`/`lastAsked` maps and `notEqual(target, lastAsked)` are gone; an f03-10-style `askFor` loop (including 44, 58, 51 under-N and the LEAST_CHAPTER_WORDS re-ask) passes by reading.
- Both round 1 wrong sketches still fail (`fits.length >= 2`; "came after no chapter was regenerated").
- Against 09 AC4: neither over-strict nor too loose; direction was never in AC4 or f03-10 AC2.
- how-to-fit.test.ts: 4 fail with the predicted missing-behaviour message; no import error.
- chain.sh --check-base exits 0 from the card's worktree; --may-merge exits 0.
````

- Round 2: not needed

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: created by split.sh from p6-f05-08-type-attempt-tests round 2 (depth 1).
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: pre-review at `0deb8dc`: OK, all checks passed; the card's tests 0 pass, 0 fail; review tier light (effort medium).
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: fix at `0deb8dc` on `card/p6-f05-08-type-attempt-tests.f1-fit-direction-follows-askfor`, branched from the chain tip `origin/card/p6-f05-08-type-attempt-tests` (`1f0768d`); `chain.sh --check-base` exit 0; CI run 345 Success (https://github.com/kindimelokids/ebook-app/actions/runs/53218315530). Expected failures today unchanged from the parent's handoff log (24 tests, 24 fail with the Typst variables set). Chain: merge only when `chain.sh --may-merge` exits 0 after this card's PASS.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 1). round 1: direction checks dropped, re-ask allowed; app 0deb8dc, CI run 345 Success
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: chain merged: `card/p6-f05-08-type-attempt-tests.f1-fit-direction-follows-askfor` (holds the tip `origin/card/p6-f05-08-type-attempt-tests`, `merge-base --is-ancestor` ok; `--may-merge` exit 0) into app master `fd637bd` by `merge-card.sh`, CI run of the merge commit Success (https://github.com/kindimelokids/ebook-app/actions/runs/53220838046); branch head CI run 347 Success (https://github.com/kindimelokids/ebook-app/actions/runs/53219589539).
- coordinator 2027-01-02: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/53220838046. The pre-check ran `test/package-scripts.test.ts` (34 pass), not `tests/f05-types/pictures.test.ts`: that suite is PENDING and fails by design until `p6-f05-09`, so it cannot pass a pre-check.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: released to done/. round 1 PASS; chain merged

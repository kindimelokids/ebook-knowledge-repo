---
id: p6-f02-08-form-complete-and-pages.m1-gathered
title: "Form complete and pages: a huge page count kept as Infinity, and the kept order's address lost at sign-in"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/orders/form-model.ts, ebook-app/src/app/new/page.tsx, ebook-app/test/orders-form-complete.test.ts, ebook-app/test/order-form-app.test.ts, ebook-app/test/rendered-words.test.ts, ebook-app/test/helpers/conditionals.ts]
depends_on: [p6-f02-08-form-complete-and-pages, p6-f02-17-local-order-makes-the-book]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-71328593
claimed_at: 2026-12-30T21:20:55+0530
branch: card/p6-f02-08-form-complete-and-pages.m1-gathered
created: 2026-12-30
milestone: side
review_round: 2
review_lines: 1
---

# p6-f02-08-form-complete-and-pages.m1-gathered — Form complete and pages: Lows 4 and 5 of round 1, Mediums 1 and 2 of round 2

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

Source: `p6-f02-08-form-complete-and-pages` round 1 (FAIL on High 1, fixed on that card), Lows 4 and 5, verbatim from the
reviewer. Findings 1 to 3 are fixed on that card.

## Acceptance criteria

- [ ] AC1 — Finding 4 (Low) — `src/modules/orders/form-model.ts:207-210` (`withPagesIn09`), `readPages` — Every page count that is a whole number is stored as `String(Number(text))`. 309 or more digits are kept as "Infinity". 17 or more digits lose precision: "12345678901234567890" is kept as "12345678901234567000". Concrete failure: Probe: 400 nines on a Hindi page are stored as "Infinity", and `/new?order=<id>` shows "Infinity" in the pages box. That is a Latin word, and not the count as entered. The input is unrealistic.
- [ ] AC2 — Finding 5 (Low) — `src/app/new/page.tsx:20` — A signed-out user is sent to `redirect('/sign-in?next=/new')`, which drops `?order=<id>`. Concrete failure: A user who follows the address of their kept order while signed out lands on an empty form after signing in. Today only the local stand-in exists; it matters once feature 01 adds real sign-in.
- [ ] AC3 — Round 2 finding 1 (Medium) — `test/order-form-app.test.ts` ("round 1 Medium 2: a type or a tier left out is named next to its tiles"); `src/modules/orders/order-form.tsx` (`typeError`, `tierError`) — The test leaves type and tier both missing. It then checks only that each tile group has some message and that the notice contains it. It never checks which message sits by which tiles. Concrete failure: Mutant: swap the two (`typeError = errorAt('tier')`, `tierError = errorAt('type')`). It passes `order-form-app`, `rendered-words` and `conditionals`. With the swap, a user who left only the type unset sees "Choose what kind of book you want." next to the tier tiles and nothing next to the type tiles. The notice still names the field, so AC1 holds. A regression here would at worst bring back a Medium-level defect, so this is Medium.
- [ ] AC4 — Round 2 finding 2 (Medium) — `test/rendered-words.test.ts` (AC15 "every conditional that draws words is reached", `wordsOf`); `test/helpers/conditionals.ts` (`props.error` row, `form.error.pages.min`) — With the placeholder loosening, `form.error.pages.min` becomes `/कम से कम[\s\S]*?पन्ने।/`. That pattern matches `form.pages.hint` ("कम से कम 24 पन्ने।"), and the hint is always shown on `/new`. So AC15's reach check for that entry is always met. `[\s\S]*?` also matches across every reading of every page joined together. Concrete failure: Mutant H: drop the "number boxes first" sort in `explore.ts`. The drive then never types a count before a tier, and AC15 still passes. Mutant H2 does the same and also adds " pages" to the Hindi no-range message. The rendered Latin check passes, because the drive no longer reaches that state. The direct tests still catch H2 (`order-form-app` en/hi equality and the `orders-form` unit tests), so the behaviour is covered elsewhere. Only the drive's coverage is overstated.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/src/modules/orders/form-model.ts` | AC1 |
| `ebook-app/src/app/new/page.tsx` | AC2 |
| `ebook-app/test/orders-form-complete.test.ts`, `ebook-app/test/order-form-app.test.ts`, `ebook-app/test/rendered-words.test.ts`, `ebook-app/test/helpers/conditionals.ts` | the tests |
| `board/done/p6-f02-08-form-complete-and-pages.md` (or `review/`) | §Review round 1, findings 4, 5 |

## Out of scope

- Findings 1 to 3 of round 1: fixed on `p6-f02-08-form-complete-and-pages`.
- A new test file or a helper not named in `modules:`: stop and re-cut.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 0 items fixed. Choices recorded as owner-delegated 2026-12-30: recommended option.

Branch `card/p6-f02-08-form-complete-and-pages.m1-gathered`, head `d898097` (commits: tests `6763e9d`, test fix `18191ab`, source `d898097`). Full suite: GitHub Actions run 58, https://github.com/kindimelokids/ebook-app/actions/runs/52787089605 result Success (read from the Actions HTML page). Locally only the card's own test files and `npx tsc --noEmit` (clean).

| AC | Evidence | Met |
|---|---|---|
| AC1 | `form-model.ts` `asKept` now keeps the digits entered (script digits to 0-9, leading zeros and the sign of nothing dropped) and no longer goes through `Number`. Test `orders-form-complete` "m1 AC1" (400 nines, 400 Devanagari nines, 20 digits, padded 20 digits, "-0"): failed on the old code (kept as "Infinity", the form then read as not-whole), passes now; with `orders-form` 46 of 46 pass. | yes |
| AC2 | `src/app/new/page.tsx` redirects to `/sign-in?next=` plus the encoded `/new?order=<id>` (id encoded once more; two ids or none give `/new`). Test `order-form-app` "m1 AC2" failed on the old code (`next` was `/new`), passes now; the whole file passes, 29 of 29. | yes |
| AC3 | `order-form-app` "round 1 Medium 2" now asserts each tile group's message equals `t('form.error.<field>')` in en and hi. Mutant (swap `typeError`/`tierError` in `order-form.tsx`): test fails with "en: the type tiles say another field's words"; source restored. | yes |
| AC4 | `rendered-words` AC15 reach check: per reading (not all pages joined); for `form.error.pages.min`, listed in the new `READS_AS_ALWAYS_DRAWN` (`helpers/conditionals.ts`) next to `form.pages.hint`, the words must stand on a page more than once (shown text plus the text of steps not shown). A second test checks the two keys still read the same. Mutant H (drop the number-boxes-first sort in `explore.ts`, local only, restored): AC15 fails with `form.error.pages.min` never seen; unmutated, `rendered-words` 12 of 12 pass. | yes |

Noted: the old reach check matched across readings; per reading, `form.make.standIn.body` needed spaces around its blanked names ignored (parts are trimmed). `pre-review.sh`: PASS (a) to (e), "OK pre-review ...: all checks passed".

Round 2 (after round 1 FAIL, High 1: `wholeDigits` backtracked quadratically): head `5ca77a6` (the High's test first, failing, in `7bd8fe7`, a fix of that test in `c3934b3`, source `d537f40`, then a normal merge of origin/master). Reproduction before: `asKept` on `"0".repeat(200_000) + "x"` took 52 s (new test failed). Change: `wholeDigits` checks with the linear `/^-?\d+$/` and strips the zeros in a loop; `-0` gives `0`, `-007` gives `-7`, script digits as before. Verification after: the same input takes under 100 ms (the test asserts it, also for `"-" + zeros + "5."` and zeros then a Devanagari digit and "x"); `orders-form-complete`, `orders-form`, `order-form-app`, `rendered-words`: 88 of 88 pass; `tsc` clean. Full suite: GitHub run 68, https://github.com/kindimelokids/ebook-app/actions/runs/52792295195, Success. Choice: owner-delegated 2026-12-30: recommended option.

`pre-review.sh` at 5ca77a6:
```
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit (6763e9d) precedes the first commit that touches src/ (d898097)
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
TESTS (t) 8 test file(s) are this card's: test/conditionals.test.ts test/order-form-app.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-form.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/rendered-words.test.ts
REVIEW full (effort high): auth, account, session or migration: the title
OK pre-review p6-f02-08-form-complete-and-pages.m1-gathered: all checks passed
```

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | `src/modules/orders/form-model.ts:117` (`wholeDigits`, called by `asKept`) | The new regex `/^(-?)0*(\d+)$/` backtracks in quadratic time. `0*` and `\d+` overlap, so a long run of zeros followed by a non-digit takes O(n²) steps. The old `readPages` regex `/^-?\d+$/` was linear. `asKept` runs on raw user input at `orders.ts:156` (`draft`) before any length check. `parseForm` caps nothing on `pages`, and `goOn` / `makeBook` pass it straight through. So the card added an unbounded-input slowdown on a server-action path. | Input `pages = "0".repeat(n) + "x"` (or `"-" + zeros + "5."`) sent to `goOn` by a signed-in user. I timed `asKept` directly: 10k zeros took 143 ms, 40k took 2.3 s, 80k took 9.1 s. The old regex took 0.2 ms at 80k. A 1 MB body (Next's default action limit) extrapolates to about 24 minutes of blocked Node event loop, for every user. The same 40k digits of 9s and no trailing junk took 6 ms, so only the zeros-then-junk shape triggers it. The card's tests use 400 digits, so none catches it. |

Notes:
- Diff `cbb7091..d898097`, declared files only; tests 6763e9d, 18191ab before source d898097. `tsc` clean; card test files green at head; `m1 AC1` and `m1 AC2` fail at 18191ab on behaviour. CI run 52787089605: Success on d898097.
- Mutants killed: `typeError`/`tierError` swap; the `explore.ts` sort drop; `problem-words.ts:7` returning `form.error.pages.whole`.
- No open redirect: `sign-in/page.tsx` never reads `next`; 12 hostile `?order=` probes all gave `/sign-in?next=` + an encoded `/new…`. Feature 01 must validate `next` when it reads it.
- `asKept` maps Devanagari, Bengali, Tamil, Telugu, Kannada, Malayalam, Arabic-Indic and Persian digits; agrees with `readPages` on what is whole.
- AC4 trim does not hide a missing `form.error.pages.min`. Pre-existing weakness: `order.part.chapter`'s reach check is met trivially by "हर अध्याय में…" (possible Low follow-up).
````

- Round 2:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| – | – | – | No Critical or High finding. | – |

Notes:
- Round 1 High 1 fixed at `form-model.ts:117-125`: linear `/^-?\d+$/` then a zero-stripping loop. Only `form-model.ts:67` and `:119` touch `pages`; `parseForm` has no regex on it; `digitsToAscii` is linear.
- Timing through the real exports: every hostile shape at 200k chars ran in 20-53 ms; 1 MB cases in 100-170 ms; scaling linear. The old regex took 2565 ms at 40k.
- Round 1 behaviour kept: `-0`→`0`, `-007`→`-7`, script digits, non-whole kept as entered; `readPages(asKept(x).pages)` equals `readPages(x)` in all probes.
- `tsc` clean; the card's four files 88/88. CI run 52792295195: Success on 5ca77a6 (1029 tests, 918 pass, 0 fail).
````

- Closure: Passed (round 2 `VERDICT: PASS`; round 1 FAIL on High 1, fixed), 2026-12-30. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`) as `f8c2f1e` on the app's master. coordinator 2026-12-30: narrow merge suite (tsc, `orders-form-complete`, `orders-form`: 47 pass, 0 fail); full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52798568586 (test #81, head 8109dcd). Low follow-up: `p6-f02-08-form-complete-and-pages.m2-chapter-part-reach`.

## Handoff log

- 2026-12-30 implementer: filed from `p6-f02-08-form-complete-and-pages` round 1 Lows 4 and 5 (coordinator instruction), verbatim.
- 2026-12-30 implementer: AC3 and AC4 added from `p6-f02-08-form-complete-and-pages` round 2 (PASS), Mediums 1 and 2, verbatim; `modules:` adds `test/order-form-app.test.ts`, `test/rendered-words.test.ts` and `test/helpers/conditionals.ts`, the files the findings name.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: side`. `depends_on` adds `p6-f02-17-local-order-makes-the-book`, the last A card on `src/app` and `orders`, so this hardening runs after A on them (collision check, `plans/milestones.md` §A); its Lows do not change A's behaviour. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-71328593: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-71328593 (implementer): done on `card/p6-f02-08-form-complete-and-pages.m1-gathered`, head `d898097`; GitHub run 58 Success (https://github.com/kindimelokids/ebook-app/actions/runs/52787089605). Choices (owner-delegated 2026-12-30: recommended option): AC1 fixed by keeping the entered digits in `asKept` and not touching `readPages`; AC2 encodes the whole `next`; AC4 counts the words (more than once) in the reach check, no edit to `explore.ts` (outside `modules:`), the drive already reaches the message in a step not shown. Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-71328593: released to review/ (round 1). implemented; GitHub run 58 Success
- 2026-12-30 s-Prashants-MacBook-Pro-71328593: released to in-progress/. round 1 FAIL: wholeDigits backtracks quadratically
- 2026-12-30 s-Prashants-MacBook-Pro-71328593 (implementer): round 1 FAIL fixed (High 1), head `5ca77a6`, run 68 Success; Low follow-up `p6-f02-08-form-complete-and-pages.m2-chapter-part-reach` filed in todo/. Released to review for round 2.
- 2026-12-30 s-Prashants-MacBook-Pro-71328593: released to review/ (round 2). round 1 High fixed; run 68 Success
- 2026-12-30 s-Prashants-MacBook-Pro-71328593: released to done/. round 2 PASS

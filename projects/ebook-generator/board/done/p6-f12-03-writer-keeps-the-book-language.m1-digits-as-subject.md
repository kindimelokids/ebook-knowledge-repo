---
id: p6-f12-03-writer-keeps-the-book-language.m1-digits-as-subject
title: "The writer keeps digits shown as the subject, inside “ ” or marked code, as written"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/writer, ebook-app/test/writer-language.test.ts]
depends_on: [p6-f12-03-writer-keeps-the-book-language]
milestone: D
repo: ebook-app
severity: Medium
source: review of p6-f12-03-writer-keeps-the-book-language round 1, 2027-01-02 (finding 1)
created: 2027-01-02
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2027-01-02T04:05:59+0530
branch: card/p6-f12-03-writer-keeps-the-book-language.m1-digits-as-subject
review_round: 1
review_lines: 1
---

# p6-f12-03-writer-keeps-the-book-language.m1-digits-as-subject — The writer keeps digits shown as the subject, inside “ ” or marked code, as written

## INDEX
1. [Goal](#goal)
2. [Findings, verbatim](#findings-verbatim)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

The writer turns every digit the AI writes in a script's own form into 0-9 (`p6-f12-03-writer-keeps-the-book-language`, feature-12 AC9). That also turns digits that are
the book's subject: a Hindi counting book's “१”, an MCQ about Devanagari numerals, and code inside ⟦ ⟧. **Decision:** digits inside “ ” (U+201C … U+201D) or inside ⟦ ⟧ marked code are the subject and stay as written; every other digit `\p{Nd}` outside 0-9 becomes 0-9. Owner-delegated 2027-01-02: recommended option, reversible, listed for the owner's gate (`specs/features/known-issues-f12.md` §p6-f12-03 round 1, finding 1).
Test-first: commit the failing tests before the code.

## Findings, verbatim

Round 1 verdict of `p6-f12-03-writer-keeps-the-book-language` (PASS, in its §Review), row copied word for word:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/writer/digits.ts:11-29 (the rule itself is spec AC9 and f12 plan writer rule (c)) | Every `\p{Nd}` digit in every Text becomes 0-9. That includes digits shown as the subject, digits inside “ ” and digits inside marked code. The code does what the plan says. The gap is in AC9, which makes no exception for digits that are the subject. | I checked this on the fake. A Hindi counting book's paragraph `हिंदी अंक “१” को एक और “२” को दो पढ़ते हैं।` comes back as `“1” को एक … “2” को दो`. The MCQ "दो का हिंदी अंक कौन-सा है?" gets options `1,2,3,4`, so its answer is meaningless. Marked code `⟦int("४२")⟧` becomes `int("42")`, although the marking line says to write code exactly. So no Hindi or English book can ever show a Devanagari numeral. Only the owner can change this: it needs an AC9 or known-issues-f12 entry. |

## Acceptance criteria

- [ ] AC1 — Given a Hindi chapter whose paragraph reads `हिंदी अंक “१” को एक और “२” को दो पढ़ते हैं।`, when the writer takes the answer, then
  the paragraph comes back byte for byte; a digit in the same Text outside the “ ” (`अध्याय ३`) still becomes `3`.
- [ ] AC2 — Given MCQ options written inside “ ” (`“१”`, `“२”`, `“३”`, `“४”`), then they come back as written; given marked code
  `⟦int("४२")⟧`, then after the marks are taken off it reads `int("४२")`, and in a Latin-script book, where nothing is marked, digits
  inside “ ” stay too.
- [ ] AC3 — A “ with no closing ” in its Text keeps nothing: its digits become 0-9 as before; the pairing is stated in the code's
  comment (the nearest ” after a “, in one Text), and AC3 and AC4 of `p6-f12-03-writer-keeps-the-book-language` still pass unchanged.
- [ ] AC4 — The decision above is recorded on this card's handoff log and in `known-issues-f12.md`, and the tests of
  `test/writer-language.test.ts`, `test/writer.test.ts`, `-case`, `-how-to` and `-picture` pass.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `projects/ebook-generator/board/done/p6-f12-03-writer-keeps-the-book-language.md` §Review, §Pre-flight | the verdict, and how the digit step and the prompt lines were built |
| `projects/ebook-generator/plans/feature-12-languages.md` §Languages interface (row writer rules), §Risks (rows 2, 3, 21) | the rules this card narrows |
| `projects/ebook-generator/specs/features/known-issues-f12.md` §p6-f12-03 round 1, finding 1 | the decision |
| `projects/ebook-generator/specs/features/feature-12-languages.md` §Acceptance criteria (AC9, AC22a) | the rule narrowed |

## Out of scope

- Masking in `validator`'s `language` check → `p6-f12-02`. Digits a user types → `languages`, `orders` (unchanged).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2027-01-02, 1 item fixed (a surviving mutant, M6 below: test added in `0a32b42`).

<!-- self-review: begin. Written once by pre-review.sh --write from factory/standards/review-lessons.md -->
Self-review (`factory/standards/review-lessons.md`): tick each class once checked, or say on its line why it cannot apply.
- [x] 1. A change to the code leaves its tests green (a mutant survives): For each behaviour you added, flip a condition, drop a guard, swap two arguments or return early in src, run your tests, restore; any mutant that survives gets a test ([Self-run mutants](#self-run-mutants))
- [x] 2. A test does not assert what its name says: Read each test beside its name: "X comes before Y" checks the order, not only that both appear; a test named for an AC asserts that AC's outcome
- [x] 3. A shape, name or URL clashes with the module map, surface map or a later card: Read the module-map and surface-map rows of every interface and route you touch, and the ACs of every todo card that depends on yours; match field names and URLs exactly (returnTo=, endedAt) and do not pin with strict equality a shape a later card must extend
- [x] 4. (no figure: the card states none; tests run on `1360e01`, today's master) Figures measured on a stale base, not on today's master: Re-measure every figure your card states on today's master and the merged theme, not the numbers written in the card
- [x] 5. (cannot apply: no layout or render change, `writer` only) Layout checked by the text present, not by the page under real Typst: Render under real Typst and check positions, order and overflow marks; anything too big for its box is reported, never clipped silently
- [x] 6. (cannot apply: no typesetting; the Hindi test strings are grammatical sentences) Hindi or other non-Latin text set wrong: No letter-spacing on Devanagari, natural grammar, upright text; look at the rendered Hindi and Urdu, not only the Latin sample
- [x] 7. Count everything the card names: List every item, word, field and case the card names, read the schema for each field before deciding what to measure, and check your output covers each one
- [x] 8. Two texts disagree after the change: Search every file that states the rule or value you changed (grep its key words) and bring each one in line, or name it out of scope
- [x] 9. A fix covers one path and the class stays (half-fixed, or a fix that breaks something): After a fix, name the class of the defect and check every path that has it; re-run the tests the fix could break
- [x] 10. An AC is ticked but not met: For each ticked AC, read its exact words against the evidence row; tick only what the evidence proves
- [x] 11. (no outside source cited; the rule cites known-issues-f12, whose entry says it) A claim the cited source does not support: Open each cited page and find the sentence that says it; otherwise tag the claim `UNVERIFIED`
- [x] 12. A file outside the card's declared modules is changed: Before each commit, check the diff's paths against the card's `modules:` (`pre-review.sh` check a)
  Mutants, one line each: `- Mutant: <file:line> <change>, killed by <test file:line>`.
<!-- self-review: end -->

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f12-03-writer-keeps-the-book-language.m1-digits-as-subject at `0a32b42` (base `1360e01`), 2027-01-02: OK, all checks passed. Review tier: light (effort medium): 13 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 28 file(s), 28 pass, 0 fail: `test/book-schema-2.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/library-being-made.test.ts` pass, `test/library-download-local.test.ts` pass, `test/library-link.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-order-words.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass, `test/writer-how-to.test.ts` pass, `test/writer-language.test.ts` pass, `test/writer-picture.test.ts` pass, `test/writer.test.ts` pass, `tests/f08-download/address.test.ts` pass, `tests/f08-download/invariants.test.ts` pass, `tests/f08-download/link.test.ts` pass, `tests/f08-download/who.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/writer-language.test.ts:308` m1 AC1: a Hindi counting paragraph 'हिंदी अंक “१” को एक और “२” को दो पढ़ते हैं।' comes back byte for byte (pass, e84e117); `test/writer-language.test.ts:315` m1 AC1: in the same Text, a digit outside the “ ” ('अध्याय ३', between two quoted digits) still becomes 3 (pass, e84e117) | yes |
  | AC2 | `test/writer-language.test.ts:322` m1 AC2: MCQ options written inside “ ” (“१”, “२”, “३”, “४”) come back as written, and the answer still names “२” (pass, e84e117); `test/writer-language.test.ts:331` m1 AC2: marked code ⟦int("४२")⟧ keeps its digits: once the marks are off it reads int("४२"), and the Text's other digit becomes 0-9 (pass, e84e117); `test/writer-language.test.ts:341` m1 AC2: in a Latin-script book, where nothing is marked, digits inside “ ” stay too; the others become 0-9 (pass, e84e117) | yes |
  | AC3 | `test/writer-language.test.ts:350` m1 AC3: a “ with no closing ” in its Text keeps nothing: its digits become 0-9 as before (pass, e84e117); `test/writer-language.test.ts:357` m1 AC3: a ⟦ with no closing ⟧ in its Text keeps nothing either: its digits become 0-9, and the writer takes the ⟦ off (pass, 0a32b42); `test/writer-language.test.ts:364` m1 AC3: the pairing is one Text's own: a “ in one paragraph and a ” in the next keep nothing, and a ” before any “ opens nothing (pass, e84e117); `test/writer-language.test.ts:373` m1 AC3: a “ is paired with the nearest ” after it: in '“१ “२” ३ ”' the first “ closes at the first ”, so ३ becomes 3 (pass, e84e117) | yes |
  | AC4 | Decision: this card's handoff log, line 2 (2027-01-02), and `specs/features/known-issues-f12.md` §p6-f12-03 round 1, finding 1, **Decision** (both committed by the coordinator before the claim); the comment in `src/modules/writer/digits.ts:10-13` cites it. Tests: `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1` run one file at a time on `9237e1d`: `test/writer-language.test.ts` 31/31, `test/writer.test.ts` 116/116, `test/writer-case.test.ts` 66/66, `test/writer-how-to.test.ts` 40/40, `test/writer-picture.test.ts` 43/43; on `0a32b42` `test/writer-language.test.ts` 32/32 and all 28 files above pass. `git diff origin/master -- test/writer.test.ts test/writer-case.test.ts test/writer-how-to.test.ts test/writer-picture.test.ts` is empty; `test/writer-language.test.ts` only gains lines (0 removed), so the f12-03 and f03-01.m2 tests run unchanged | yes |

  ```
  pre-review p6-f12-03-writer-keeps-the-book-language.m1-digits-as-subject: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-36/p6-f12-03-writer-keeps-the-book-language.m1-digits-as-subject
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (e84e117) precedes the first commit that touches src/ (9237e1d)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  WARN (m) the card changes code (src/ or factory/scripts/) and its Pre-flight lists no mutant: break your own code, then list each as '- Mutant: <file:line> <change>, killed by <test>' (factory/standards/review-lessons.md, Self-run mutants)
  TESTS (t) 28 test file(s) are this card's: test/book-schema-2.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/library-being-made.test.ts test/library-download-local.test.ts test/library-link.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-order-words.test.ts test/orders-topic-refusal.test.ts test/start-up-database.test.ts test/tsx-modules.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts test/writer-how-to.test.ts test/writer-language.test.ts test/writer-picture.test.ts test/writer.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts
  PASS (t) test/book-schema-2.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/library-being-made.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/library-link.test.ts
  PASS (t) test/orders-draft.test.ts
  PASS (t) test/orders-form-complete.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-order-words.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/worker-concurrency.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  PASS (t) test/writer-case.test.ts
  PASS (t) test/writer-how-to.test.ts
  PASS (t) test/writer-language.test.ts
  PASS (t) test/writer-picture.test.ts
  PASS (t) test/writer.test.ts
  PASS (t) tests/f08-download/address.test.ts
  PASS (t) tests/f08-download/invariants.test.ts
  PASS (t) tests/f08-download/link.test.ts
  PASS (t) tests/f08-download/who.test.ts
  REVIEW light (effort medium): 13 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f12-03-writer-keeps-the-book-language.m1-digits-as-subject: all checks passed
  ```
<!-- pre-review.sh: end -->

- Full suite: GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/53210702100 on `0a32b42` (tsc, `npm test`, build): Success.
  Locally only the card's files (one at a time, `--test-concurrency=1`), `npx tsc --noEmit` (exit 0) and pre-review's 28 files.
- Failing first: `e84e117` (tests only) run before the code: `test/writer-language.test.ts` 31 tests, 25 pass, 6 fail. The 6 are the
  kept digits (AC1 both, AC2 all three, AC3's nesting); the 2 new ones that passed are AC3's guards that an unpaired “ keeps nothing.
- Self-review mutants (each applied to `src/modules/writer/digits.ts` alone, `test/writer-language.test.ts` run, src restored):
- Mutant: `src/modules/writer/digits.ts:17` the “ ” alternative dropped, killed by `test/writer-language.test.ts:308`, `:315`, `:322`, `:341`, `:373` (5 fail)
- Mutant: `src/modules/writer/digits.ts:17` the ⟦ ⟧ alternative dropped, killed by `test/writer-language.test.ts:331` (1 fail)
- Mutant: `src/modules/writer/digits.ts:17` `“[^”]*”` to greedy `“.*”`, killed by `test/writer-language.test.ts:315`, `:341`, `:373` (3 fail)
- Mutant: `src/modules/writer/digits.ts:17` closer optional `“[^”]*”?` (an unpaired “ keeps), killed by `test/writer-language.test.ts:350`, `:364` (2 fail)
- Mutant: `src/modules/writer/digits.ts:17` either curly mark opens and closes `[“”][^“”]*[“”]`, killed by `test/writer-language.test.ts:373` (1 fail)
- Mutant: `src/modules/writer/digits.ts:17` closer optional `⟦[^⟧]*⟧?` (an unpaired ⟦ keeps), survived the first set; killed by `test/writer-language.test.ts:357` (1 fail; added in `0a32b42`)
- Mutant: `src/modules/writer/digits.ts:28` the kept span's digits turned anyway, killed by `test/writer-language.test.ts:308`, `:315`, `:322`, `:331`, `:341`, `:373` (6 fail)
- Mutant: `src/modules/writer/digits.ts:17` `⟦[^⟧]*⟧` to greedy `⟦.*⟧` (round 1 Medium 1, reviewer's survivor), killed by `test/writer-language.test.ts:380` (1 fail; added in `3e2de5b`)
- Mutant: `src/modules/writer/digits.ts:17` single curly quotes keep too, `([“‘][^”’]*[”’]` (round 1 Medium 2, reviewer's survivor), killed by `test/writer-language.test.ts:387` (1 fail; added in `3e2de5b`)
- Mutant: `src/modules/writer/digits.ts:17` a straight " also opens, `([“"][^”]*”` (round 1 Medium 2, reviewer's survivor), killed by `test/writer-language.test.ts:387` (1 fail; added in `3e2de5b`)
- Mutant: `src/modules/writer/digits.ts:17` a straight " also closes, `(“[^”"]*[”"]` (round 1 Medium 2, reviewer's survivor), killed by `test/writer-language.test.ts:387` (1 fail; added in `3e2de5b`)

- Round 1 folds (coordinator exception to rule 6, 2027-01-02: Mediums 1 and 2 fixed on this card after a PASS, tests only):

  | Finding | Reproduced? | Change | Verified by |
  |---|---|---|---|
  | M1 | yes: `⟦.*⟧` passed all 32 tests at `0a32b42` | test `test/writer-language.test.ts:380`: `⟦x = ५⟧ लिखें, फिर अध्याय ३ में ⟦print(x)⟧ देखें।` comes back `x = ५ लिखें, फिर अध्याय 3 में print(x) देखें।` | its `- Mutant:` line above: 1 fail; writer-language 34/34 on `3e2de5b` |
  | M2 | yes: the three quote mutants passed all 32 tests at `0a32b42` | test `test/writer-language.test.ts:387`: `‘२ रोटी लो’` gives `‘2 रोटी लो’`; `"३ केले"`, `"४"` give `"3 केले"`, `"4"`; `"५ आम”` and `“६ आम"` give `"5 आम”` and `“6 आम"` | its three `- Mutant:` lines above: 1 fail each |

- Choices a reviewer should see: (1) one regex, spans first: at each place the leftmost of “…”, ⟦…⟧ or a digit wins, so a ⟦ inside
  “ ” (or a “ inside ⟦ ⟧) is part of the outer span; (2) the step stays where f12-03 put it (in `ask`, before the checks and before
  `unmarked`), so ⟦ ⟧ are still there to pair; a Latin-script book's answer has no marks, and any ⟦ ⟧ in it would keep its digits too,
  as the decision reads; (3) no prompt line changed: AC9's text and the f12 plan's writer rule (c) are unchanged until the owner's
  gate reads the known-issues entry (it says so), and `index.ts:89`'s comment stays true (digits are not letters, so kept ones refuse nothing).
- Residual: a kept “४” in an English book needs a Devanagari digit in the English theme's fonts, which `validator`'s planned
  `characters` check (`p6-f12-02`, not on master yet) would read (known-issues-f12 §p5-08 round 1, finding 3, open for `p6-f04-11`);
  not this card's module. Not proved on a real model (no paid call).

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: PASS, 2027-01-02

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/writer/digits.ts:17 (no test in test/writer-language.test.ts) | The comment says a ⟦ closes at the nearest ⟧ after it, but no test checks this. My mutant `⟦[^⟧]*⟧` → `⟦.*⟧` (greedy) passes all of writer-language (32/32), writer (116), -case (66), -how-to (40) and -picture (43). | Under the mutant, the Hindi Python paragraph `⟦x = ५⟧ लिखें, फिर अध्याय ३ में ⟦print(x)⟧ देखें।` keeps `३` as Devanagari instead of `3`, and no test fails. The code as written gives `3`, which is correct. Medium rather than High: nothing is wrong today, no AC names the ⟦ pairing (AC3 names only “ ”), and under the mutant the result is a Devanagari digit in a Hindi book, which still renders. |
| 2 | Medium | src/modules/writer/digits.ts:17 | The decision keeps only U+201C/U+201D quotes, but no test checks that digits inside other quote marks still become 0-9. Three mutants survive writer-language and all four other writer files: `([“‘][^”’]*[”’]` (single curly quotes also keep digits), `([“"][^”]*”` (a straight " also opens) and `(“[^”"]*[”"]` (a straight " also closes). | Under the single-quote mutant, a Hindi inner quote `‘२ रोटी लो’` keeps `२`, and nothing fails. The code as written gives `2`, which is correct. |

Notes:
- Light tier; tests first (e84e117 before 9237e1d); not a chain card.
- writer-language 32/32, writer 116/116, writer-case 66/66, writer-how-to 40/40, writer-picture 43/43; tsc clean; CI 53210702100.
- AC1 to AC4 met.
- MCQ answers are integer indices and never touched. Nested quotes pair at the nearest ”. Straight and single curly quotes convert, as decided.
- Long quoted dialogue keeps its digits (`“मेरे पास ५ आम हैं…”`), which is the decision's literal wording; the owner's gate may want to know dialogue counts as subject.
- Pairing matches f03-01.m2's `withoutQuotes` and `MARKED`; kept digits cannot change letter counts.
- Mutants: 1 killed, 2 equivalent, 4 survived (findings 1-2).
````

- Closure: Passed (round 1 `VERDICT: PASS`, two Mediums, both missing tests), 2027-01-02. Mediums 1 and 2 folded on the card, tests only (coordinator exception to rule 6), in `3e2de5b`. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, `--ci`) as `fd929b9` on the app's master, branch head `3e2de5b` (head CI https://github.com/kindimelokids/ebook-app/actions/runs/53212312279, Success); merge commit CI https://github.com/kindimelokids/ebook-app/actions/runs/53213449214, Success. coordinator 2027-01-02: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/53213449214

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: filed from `p6-f12-03-writer-keeps-the-book-language` round 1 (PASS) under `review-loop.md` §Follow-up cards, as the coordinator directed. Not claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: decision recorded as directed: digits inside “ ” (U+201C … U+201D) or inside ⟦ ⟧ marked code are the subject and stay as written; every other digit `\p{Nd}` outside 0-9 becomes 0-9. Owner-delegated 2027-01-02: recommended option, reversible, listed for the owner's gate (`specs/features/known-issues-f12.md` §p6-f12-03 round 1, finding 1).
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: pre-review at `0a32b42`: OK, all checks passed; the card's tests 28 pass, 0 fail; review tier light (effort medium).
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: released to review/ (round 1). head 0a32b42, CI https://github.com/kindimelokids/ebook-app/actions/runs/53210702100 Success, tier light
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: released to done/. round 1 PASS; M1 M2 folded

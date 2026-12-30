---
id: p6-f02-18-author-name-on-the-form
title: "Ask for the author name on the order form, keep it with the draft, and refuse an order without one"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/app/new, ebook-app/src/modules/orders, ebook-app/src/modules/languages, ebook-app/test/orders-form-complete.test.ts, ebook-app/test/orders-draft.test.ts, ebook-app/test/orders-form.test.ts, ebook-app/test/order-form-app.test.ts, ebook-app/test/languages.test.ts, ebook-app/test/helpers/conditionals.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts, ebook-app/test/orders-not-offered-yet.test.ts, ebook-app/test/orders-topic-refusal.test.ts]
depends_on: [p6-f02-16-form-refuses-what-a-cannot-make, p6-f08-12-download-the-pdf-locally]
milestone: A
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-c8968afb
claimed_at: 2026-12-30T07:31:30+0530
branch: card/p6-f02-18-author-name-on-the-form
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p6-f02-18-author-name-on-the-form — The author name, asked on the order form

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Whose name is on the book (feature-02 D4, owner-delegated 2026-12-30: recommended option): the order form asks for an
"Author name", starting with the account's name, and the order keeps it. `p6-f02-17` passes it to `generation` as
`jobSpec.author`; `p6-f03-17` puts it in `cover.author`, which the cover, title page, copyright page (as holder) and
back cover show (feature-05 AC4-AC6, D8). Milestone A, beside the path: without it A's book has blank author lines and
"© 2027" with no holder (`p6-f03-10` round 1, finding 6).

## Why these dependencies

`p6-f02-16` and `p6-f08-12` (both done) are the last cards before this one on `orders`, `languages` and `src/app`.
`p6-f02-17` follows this card on the same modules and reads the author name it keeps. Nothing waits on `generation`:
the field is tested on the form and the draft alone.

## Acceptance criteria

- [ ] AC1 — Given the order form (`/new`), then it offers an "Author name" text field below the topic, in the topic
  field's style (design `a07` has no author field), its label from `languages` in English and Hindi; the draft keeps
  it as entered, trimmed of spaces at both ends, in the form `orders.draft` already stores (no migration), and the
  reopened order shows it. A draft stored before this card, with no author, reads as an empty author name.
- [ ] AC2 — Given a new order, then the author field starts empty, and a test shows it. Starting it with the
  account's name is `p6-f01-06` AC3's (C), from the name `p6-f01-02` keeps; this card reads nothing from `accounts`.
- [ ] AC3 (error) — Given an author name that is empty or only spaces, when the user goes on (the form's `goOn`;
  "Make my book" re-checks it in `p6-f02-17` AC1), then the form is refused and names the author field, as feature-02 AC3 names a missing topic,
  and the form keeps its fields; `orders` checks it, so a crafted request without an author is refused too.
- [ ] AC4 — Given English or Hindi as the page's language and a 360 px window, then the new field's words come from
  `languages` in both and the form's phone view has no sideways scroll, as `p6-f02-01` AC5.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC1, AC3), §Data in / data out, §Open questions (D4) | the field and its refusal |
| `projects/ebook-generator/board/done/p6-f02-08-form-complete-and-pages.md` §Acceptance criteria | how the form names a missing field and keeps a draft |
| `projects/ebook-generator/architecture/module-map.md` §Modules (row `orders`), §Boundary test (row "The order form's fields") | which module holds it |
| `projects/ebook-generator/design/app/direction-2/a07-order-form.html` (`#s-shape`) | the topic field's style |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | the feature's list; this card carries none of its entries |

## Out of scope

- Passing it in `jobSpec` → `p6-f02-17` AC1; putting it in `cover.author` → `p6-f03-17` AC1.
- The account's name: kept by `p6-f01-02` AC5, filled into the form by `p6-f01-06` AC3 (C).
- A length cap that fits the cover's author place (feature-07 Q7, "capped to what fits"; the number is `layout`'s, and
  no card gives it yet): not in A (`plans/milestones.md` §A, what A leaves out).
- The order record showing it → `p6-f02-12` AC1 (C).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (§Implementation card) on 2026-12-30, 1 item fixed
  (below: the `KNOWN` entry). Walked: full suite run; one test per AC, named after it; tests committed first (65ffccf
  before b3223ad); no bug fix, so no regression test; diff only in declared modules (pre-review (a)); `orders/index.ts`
  exports unchanged, `asKept`/`fromStored` internal to `orders`; the form keeps its fields on a refusal (AC3 test); no
  dead code (`withPagesIn09` replaced by `asKept`, `grep -rn withPagesIn09 src test tests` finds 0); no new dependency.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/order-form-app.test.ts:418` (field below the topic, `class="in"`, label "Author name"); `test/orders-form-complete.test.ts:224` (kept trimmed, `draftOf` shows it), `:235` (pre-card draft reads ''); `test/order-form-app.test.ts:334` (reopened order shows it, trimmed) | yes |
  | AC2 | `test/orders-form.test.ts:40` (`emptyForm().author === ''`); `test/order-form-app.test.ts:418` (`value=""` on `/new`), `:349` (unknown order opens with it empty); nothing read from `accounts` (`git diff origin/master -- src` has no `accounts`) | yes |
  | AC3 | `test/orders-form.test.ts:164` (`checkForm` names `author`), `:178` (`parseForm` refuses no author / not text); `test/orders-form-complete.test.ts:245` (`orders.draft` refuses '' and spaces, check not run, form kept); `test/order-form-app.test.ts:442` (en, hi: `goOn` refused, `[data-error=author]`, other fields kept, then goes on) | yes |
  | AC4 | `test/languages.test.ts:56` and `test/order-form-app.test.ts:432` (words from `languages`, Hindi Devanagari); `test/order-form-app.test.ts:144` (360 px, en and hi, the topic step with the new field: no sideways scroll); `test/rendered-words.test.ts` (no English word on the Hindi form in any state, incl. the author error) | yes |

- [x] 2026-12-30, `factory/scripts/pre-review.sh` on `card/p6-f02-18-author-name-on-the-form` at 7964f51 (base b15f7f7):

  ```
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit precedes the first commit that touches src/
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  OK pre-review p6-f02-18-author-name-on-the-form: all checks passed
  ```

  Full `npm test` 667 tests, 648 pass, 0 fail, 19 skipped (master's real-Typst render tests, an environment skip);
  `tsc --noEmit` 0; `next build` 0. Tests first: 65ffccf (11 unit/draft and 4 browser tests seen failing), then code
  b3223ad. 1 item fixed before release: a new `props.hint` entry in `KNOWN` broke `test/conditionals.test.ts` (KNOWN
  lists each conditional once), so the author hint joined the topic hint's entry (7964f51).

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: PASS, 2026-12-30 (a fresh `reviewer-code`, Opus 5.5 high). No findings.

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| - | - | - | No findings | - |

Notes: Reviewed card/p6-f02-18-author-name-on-the-form at 7964f51 (base b15f7f7). Diff: 5 src files and 8 test files, all inside the declared modules; nothing in accounts, generation, tests/f02-quote or tests/f02-pay. Trial merge onto origin/master b15f7f7: already up to date. npm test 667 tests, 647 pass, 0 fail, 20 skip; tsc 0; next build 0. Tests first: 65ffccf before b3223ad; 11 assertion failures on the old code. Mutants: 14 written, 14 killed. An old draft reads as ''; no migration. A blank or spaces-only author is refused in orders.draft and at goOn (en and hi), with the form kept; parseForm refuses a missing or non-string author. orders-not-offered-yet and orders-topic-refusal only gained an author fill, and nothing was loosened. The KNOWN merge is honest: the author field is a Field, so its hint shares the Field entry.
````
- Closure: Passed (round 1 `VERDICT: PASS`), 2026-12-30. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`) as `20b166c` on the app's master (suite 667: 647 pass, 20 skip, 0 fail).

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2 (planner, `p5-author-name-on-the-book`; owner-delegated 2026-12-30:
  recommended option): seeded for milestone A, beside the path, so `p6-f02-17` (step 5) stays the size it was. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2 (planner, `p5-author-name-on-the-book` round 1, coordinator decision 2026-12-30: fixed in the loop, a recorded exception to rule 6): finding 3: AC2 keeps only "starts empty"; the account's name stays `p6-f01-06` AC3's. Finding 2: AC3 is tested through `goOn`.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb: claimed.
- 2026-12-30 implementer (claimed, nothing written to the app; scope discipline, `implementer.md` §Scope discipline): the
  card's `modules:` miss two test files that a required author breaks, so the full suite cannot pass inside them.
  `test/orders-not-offered-yet.test.ts` (p6-f02-16) builds `FormState` with no `author` (a `tsc` error once the field is
  required) and expects `orders.draft(form())` to go on, which AC3 now refuses as `incomplete` (author missing);
  `test/orders-topic-refusal.test.ts` (p6-f02-05) has its own `askToGoOn` (line 80) that fills no author, so its browser
  tests that expect `form[data-order-id]` fail, and its `parseForm` test asserts `deepEqual(parseForm(ok), ok)` on a form
  with no author. No honest design avoids both: AC3 refuses a blank author at `goOn` and in `orders`. Re-cut: add both
  files to `modules:`. Also noted, not this card's to fix: the pending suites `tests/f02-quote` (`support.ts` `formOf`)
  and `tests/f02-pay` (`orders-pay.test.ts` `form`) draft forms with no author; their cards (`p6-f02-06`/`-09`,
  `p6-f02-07`/`-11`) will meet the refusal when they unpend them, and `tsc` reads them now. Released to `todo/`.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb: released to todo/. modules miss test/orders-not-offered-yet.test.ts and test/orders-topic-refusal.test.ts; planner re-cut
- 2026-12-30 coordinator (re-cut after the first claim stopped; owner-delegated: recommended option): `modules:` adds `test/orders-not-offered-yet.test.ts` (no other open card holds it) and `test/orders-topic-refusal.test.ts` (also held by `p6-f02-17`, which depends on this card, and `p6-f02-05…m1`, which depends on `f02-17`, so ordered). Update both to fill an author where a complete form is meant; do not weaken what they assert.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb (implementer, re-claimed after the re-cut, board 1f2f3a76): built on
  `card/p6-f02-18-author-name-on-the-form` (pushed), released to `review/`. `FormState.author` (string), `emptyForm`
  starts it empty; `checkForm` names `author` after `topic`; `parseForm` refuses a body with no author string as no
  form; `orders.draft` keeps it trimmed (`asKept`, which replaces `withPagesIn09`); `draftOf` reads a draft stored
  without one as '' (`fromStored`, no migration). Field below the topic, `className="in"`, label/hint/error from
  `languages` (en + hi). The p6-f02-05 and p6-f02-16 suites fill an author wherever they meant a complete form;
  nothing they assert was weakened (the `parseForm` bad list gained two cases). `tests/f02-quote` and `tests/f02-pay`
  left as they are, per the coordinator.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb: released to review/ (round 1). pre-review OK; npm test 648 pass 0 fail, tsc 0, build 0; branch at 7964f51
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb (implementer): round 1 PASS, no findings; merged as `20b166c`; released to `done/`.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb: released to done/. Passed: round 1 VERDICT: PASS

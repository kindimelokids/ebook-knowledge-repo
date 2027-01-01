---
id: p6-f05-07-lay-out-picture-book.f1-worksheet-item-text
title: "Every printed text of every Let's talk and play element, each worksheet item kind included, has a test that fails when it is dropped"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/layout, ebook-app/src/modules/render, ebook-app/test/layout-picture.test.ts, ebook-app/test/render-picture.test.ts, ebook-app/test/helpers/picture-book.ts]
depends_on: []
repo: ebook-app
severity: High
parent: p6-f05-07-lay-out-picture-book
depth: 1
source: review of p6-f05-07-lay-out-picture-book round 2, 2027-01-02
created: 2027-01-02
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2027-01-02T01:33:52+0530
branch: card/p6-f05-07-lay-out-picture-book.f1-worksheet-item-text
review_round: 2
review_lines: 1
---

# p6-f05-07-lay-out-picture-book.f1-worksheet-item-text — fix surviving finding: worksheet-item-text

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

Paste the reviewer's row and its concrete failure from `p6-f05-07-lay-out-picture-book`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | `src/modules/render/adapters/typst/book.typ` `picture-worksheet` (~1207-1226); `test/render-picture.test.ts:313` (writer's-shape test) | Round 1's High is only half fixed. The new `pictureGenerated` fixture has a choose item and a table, but no test asserts their printed text. The comment at :313 says "the choose item's options each after a ring", and the AC table says "every item", yet nothing checks either. I ran these mutants under real Typst and each left `render-picture` at 15/15: **N1** the choose item's option words dropped; **N2** the choose item's question dropped; **N3** the table's header row (its column names) dropped; **N4** the worksheet items numbered from 0. `layout-picture`'s AC17 test reads only the sample, which has draw and write items only, so it covers none of this either. | I rendered the writer's-shape English book with N1 to N3 applied. Page 22 shows item "2." as three empty rings, with no question and no "Red / Blue / Yellow". The table has no "Friend / How they helped" header. The book is still 26 pages, `overflows` is `[]`, and the suite is green. The writer's prompt asks for "write, choose, table or draw" items, so real books can contain these. It is the same defect round 1 raised: printed text dropped with the tests still green. |

Folded here, as a coordinator exception to rule 6 (2027-01-02), the round's other findings, verbatim:

> | 2 | Medium | `book.typ` `picture-lets-talk` / `src/modules/writer/picture-plan.ts:10` (M6 consequence) | M6's 26 pages means the writer's picture plan is one page short for every generated book that orders all four extras. The plan counts "Let's talk and play" as 3 pages (2.59 of a page, rounded up). In the writer's shape it takes 4: tips, worksheet, quiz and questions each end up on their own page. | An N=24 order with every extra: `picturePlan` plans 16 story pages for a 25-page book (N+1), and the renderer makes 26 (N+2). That is still inside the N to N+2 band, but with no slack left: any further growth costs f05-09 a fit render. This is a known input for f05-09, not a defect in this card's code. |

> | 3 | Low | `book.typ` `picture-worksheet` | Mutant N21, the sketch box never drawn (`if drawn` becomes `if false`), survives. It is the reverse of round 1's M7 (S). | A cosmetic regression would go unseen. It fits the existing `.m3-cosmetic-mutant-tests` card. |

M2 is recorded as a known input on `p6-f05-09-attempt-makes-every-type`'s handoff log (no code here); L3 is a test here (AC3).

## Reproduction

```sh
# in the card's worktree, real Typst 0.15.1 and the picture theme's fonts in RENDER_TYPST_PATH / RENDER_FONT_DIR
# apply one mutant at a time to src/modules/render/adapters/typst/book.typ `picture-worksheet`, then:
node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 test/render-picture.test.ts
# N1: the choose item's option words dropped   N2: the choose item's question dropped
# N3: the table's header row dropped           N4: the items numbered from 0
# N21: the sketch box never drawn (`if drawn` -> `if false`)
```

Observed 2027-01-02 (reviewer, round 2): with each of N1 to N4 and N21 applied, `render-picture` stays 15/15; page 22 of the
writer's-shape English book shows item "2." as three empty rings with no question and no "Red / Blue / Yellow", and the table has no
"Friend / How they helped" header.

## Acceptance criteria

- [x] AC1 — Given the writer's-shape book (`pictureGenerated`) rendered by the real engine, in English and in Hindi, then a test asserts
      every printed text of every worksheet item kind: the choose item's question and each option after its ring; the table's header
      row with each column name, its prefilled cells and its blank rows; each item's number, from 1 in order; the write item's label
      and its ring; the draw item's label. The reproduction's mutants N1, N2, N3 and N4 each fail `render-picture`.
- [x] AC2 — The **class** is addressed: every other printed text of Let's talk and play and the answer key (the section's heading and
      line, each extra's heading and line, each tip's heading, number and text, the worksheet's title and instructions, each quiz
      question, its number and its options, each question of the QnA and its writing lines' place, the key's headings, letters, reasons,
      questions and model answers) is walked in both languages and has an assertion; the walk is listed in the Pre-flight, element by
      element, with the test line for each.
- [x] AC3 — The sketch box is drawn beside the items when an item asks for a drawing, and not when none does (round 2, Low 3): mutant
      N21 fails a test.
- [x] AC4 — Each mutant (N1, N2, N3, N4, N21, and any the walk adds) is a `- Mutant:` line in the Pre-flight with the test that kills
      it; `test/render-picture.test.ts`'s comment in the writer's-shape test says only what the test asserts.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/render/adapters/typst/book.typ` (`picture-worksheet`, `picture-extra`, `picture-lets-talk`, `picture-answer-key`) | what is drawn |
| `ebook-app/test/render-picture.test.ts`, `ebook-app/test/helpers/picture-book.ts`, `ebook-app/test/helpers/pdf-runs.ts` (read only) | the tests and fixtures |
| `ebook-app/src/modules/writer/schemas.ts` (`pictureExtrasSchema`), `ebook-app/src/modules/writer/prompts/picture.ts` (read only) | the writer's shape |
| `projects/ebook-generator/board/done/p6-f05-07-lay-out-picture-book.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope: it closed by split, unmerged; this card's branch starts from its tip (`chain.sh --tip`).
- The cosmetic details in `.m3-cosmetic-mutant-tests` other than the sketch box (AC3).
- A fix to `book.typ` unless a test shows a printed text missing or wrong; then the fix is in this card's modules.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (two kinds: code and test) on 2027-01-02, 0 items fixed
      (no source change was needed: every printed text the walk asserts is drawn; the card adds tests only).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `test/render-picture.test.ts:415` (English, pages 21-25: the worksheet at :438-483, each kind: draw :450-454, choose :456-465, table :467-475 with its blank rows counted at :473-475 and each at least 10 mm high at :476-477, write :479-483, numbers :442-445) and `:570` (Hindi, pages 14-18: worksheet :591-605, blank rows counted at :600-603, each at least 10 mm high at :604), real Typst 0.15.1, both pass at `fa94882`; N1, N2, N3, N4 each fail both; round 1's X2 (one blank row fewer) and X2c (one more) each fail both at the blank-row count (`2 !== 3`, `4 !== 3`) | yes |
| AC2 | The walk below, element by element, each with its test lines; mutants N22-N37, X23, X11 and HS1 each killed | yes |
| AC3 | `test/render-picture.test.ts:452-454` and `:605` (a draw item: one white 0.9 x 1.8 in box, left of the items) and `test/render-picture.test.ts:636` (no draw item: no box, the numbers where the box was); N21 fails both f1 writer's-shape tests | yes |
| AC4 | The `- Mutant:` lines below (N1-N4, N21, N22-N37, X2, X2c, X23, X11, HS1, each with its killing test); the comment at `test/render-picture.test.ts:385-386` reads "(Every item's printed text: the f1 walk below.)" and the table's at `:466` "then exactly its blank rows before item 4" | yes |

**The walk (AC2)**, every printed text of Let's talk and play and the answer key, English (`:415`, pages 21-25) and Hindi (`:570`, pages 14-18). English texts are matched whole (`whole`, :214, a wrapped text over its lines); Hindi is read line by line, the PDF reader's repeat of a cluster left out (`repeated` :544: a run of no width where the next begins, ending the run before it) and no other letter merged, so a text's own repeated letters (मदद, पापा) must be drawn (`squash` :537 only drops spaces; `drawnAt` :554), each text after the one before it. The table's blank rows are counted by its row rules (`rowRules` :202).

| Element | English | Hindi |
|---|---|---|
| Section heading (30 pt), its line | :425-426 | :588 |
| Tips heading; each tip's number in its badge, its heading, its text, in order | :427-436 | :588-589 |
| Worksheet heading (`Worksheet: <title>`), instructions | :439-441 | :594 |
| Item numbers 1-4, in order, in one column, none 0 or 5 | :442-445 | :596-597 |
| Draw: label; sketch box (AC3) | :450-454 | :594, :605 |
| Choose: question; each option, in order, after its own ring | :456-465 | :594 (in order), :599 (rings) |
| Table: header row, each column left to right; prefilled row under its columns; blank rows | :467-475 (blank rows counted :473-475) | :594, :600-603 (counted) |
| Write: label; its ring | :479-483 | :594, :599 |
| Quiz heading, its line; each question's number, question, options; each option's letter in its ring | :486-504 (questions in order :493, options in order :498) | :608-615 |
| Questions heading, its line; each question's number, question, two writing lines | :507-516 | :618-621 |
| Key heading, group title, quiz heading, each letter with its reason; each question, numbered, over its model answer | :519-526 | :624-626 |
| Running head and page number of each page | :529-533 | :629-633 |

**pre-review** at `fa94882`: OK, all checks passed, 31 test files pass (with `p0f-70`'s handling the origin/master merges are not
read as the card's). The card changes one file, `test/render-picture.test.ts`, and no source line. Round 1's pre-review note (5 FAIL (a) from
the master merge) no longer applies. A run before it at `fa94882` logged 5 failing files: a `next dev` server an earlier pre-review of
mine, which I stopped mid-run, had left running in this worktree ("Another next dev server is already running"); I stopped that server
and re-ran, and all 31 pass.

<!-- self-review: begin. Written once by pre-review.sh --write from factory/standards/review-lessons.md -->
Self-review (`factory/standards/review-lessons.md`): tick each class once checked, or say on its line why it cannot apply.
- [x] 1. A change to the code leaves its tests green (a mutant survives): For each behaviour you added, flip a condition, drop a guard, swap two arguments or return early in src, run your tests, restore; any mutant that survives gets a test ([Self-run mutants](#self-run-mutants))
- [x] 2. A test does not assert what its name says: Read each test beside its name: "X comes before Y" checks the order, not only that both appear; a test named for an AC asserts that AC's outcome
- [x] 3. A shape, name or URL clashes with the module map, surface map or a later card: Read the module-map and surface-map rows of every interface and route you touch, and the ACs of every todo card that depends on yours; match field names and URLs exactly (returnTo=, endedAt) and do not pin with strict equality a shape a later card must extend
- [x] 4. Figures measured on a stale base, not on today's master: Re-measure every figure your card states on today's master and the merged theme, not the numbers written in the card
- [x] 5. Layout checked by the text present, not by the page under real Typst: Render under real Typst and check positions, order and overflow marks; anything too big for its box is reported, never clipped silently
- [x] 6. Hindi or other non-Latin text set wrong: No letter-spacing on Devanagari, natural grammar, upright text; look at the rendered Hindi and Urdu, not only the Latin sample
- [x] 7. Count everything the card names: List every item, word, field and case the card names, read the schema for each field before deciding what to measure, and check your output covers each one
- [x] 8. Two texts disagree after the change: Search every file that states the rule or value you changed (grep its key words) and bring each one in line, or name it out of scope
- [x] 9. A fix covers one path and the class stays (half-fixed, or a fix that breaks something): After a fix, name the class of the defect and check every path that has it; re-run the tests the fix could break
- [x] 10. An AC is ticked but not met: For each ticked AC, read its exact words against the evidence row; tick only what the evidence proves
- [x] 11. A claim the cited source does not support: Open each cited page and find the sentence that says it; otherwise tag the claim `UNVERIFIED`
- [x] 12. A file outside the card's declared modules is changed: Before each commit, check the diff's paths against the card's `modules:` (`pre-review.sh` check a)
  Mutants, one line each: `- Mutant: <file:line> <change>, killed by <test file:line>`.
  Notes: 3: the dependents (f05-08, f05-09, f03-05a, f12-04, `.m1`-`.m3`) depend on this card and read no test of it; 4: the pages (21-26 English, 14-19 Hindi) measured on `6ef05a0`, origin/master merged;
  5, 6: every assertion reads the PDF real Typst 0.15.1 made, positions and rings included; the Hindi walk reads the Devanagari as drawn, with no letter-spacing (the runs are clusters, upright Kohinoor);
  8: the comment at :385-386 was the one text that claimed a ring check; 11: no source is cited. 27 mutants (21 in round 1, X2, X2c, X23, X11, HS1 in round 2, T1 after it), each run on its own, the file restored after each, all killed:
- Mutant: `src/modules/render/adapters/typst/book.typ:1214` (N1) `span(theme, o)` dropped from the choose options (round 2 High), killed by `test/render-picture.test.ts`:461 ("Red" after "Which colour was the kite?") and :594 ("लाल")
- Mutant: `src/modules/render/adapters/typst/book.typ:1213` (N2) `span(theme, item.label)` dropped from the choose item (round 2 High), killed by `test/render-picture.test.ts`:456 and :594
- Mutant: `src/modules/render/adapters/typst/book.typ:1222` (N3) `table.header(...)` dropped (round 2 High), killed by `test/render-picture.test.ts`:469 (the table's header) and :594 ("कैसे मदद की")
- Mutant: `src/modules/render/adapters/typst/book.typ:1229` (N4) `str(k + 1)` to `str(k)`, items numbered from 0 (round 2 High), killed by `test/render-picture.test.ts`:443 and :596
- Mutant: `src/modules/render/adapters/typst/book.typ:1231` (N21) `if drawn {` to `if false {`, the sketch box never drawn (round 2 Low 3), killed by `test/render-picture.test.ts`:453 (one sketch box) and :605
- Mutant: `src/modules/render/adapters/typst/book.typ:1210` (N22) the write item's `ring(theme)` dropped, killed by `test/render-picture.test.ts`:482 (a ring after the write item's words) and :599
- Mutant: `src/modules/render/adapters/typst/book.typ:1210` (N23) the write item's label dropped, killed by `test/render-picture.test.ts`:479 and :594
- Mutant: `src/modules/render/adapters/typst/book.typ:1226` (N24) the draw item's label dropped to `[]`, killed by `test/render-picture.test.ts`:450 and :594
- Mutant: `src/modules/render/adapters/typst/book.typ:1223` (N25) the table's prefilled rows dropped, killed by `test/render-picture.test.ts`:472 (the prefilled row) and :594
- Mutant: `src/modules/render/adapters/typst/book.typ:1214` (N26) choose options in reverse (`item.options.rev()`), killed by `test/render-picture.test.ts`:461 ("Blue" after "Red") and :594
- Mutant: `src/modules/render/adapters/typst/book.typ:1214` (N27) the ring before each choose option dropped, killed by `test/render-picture.test.ts`:463 ("Red" after its ring) and :599
- Mutant: `src/modules/render/adapters/typst/book.typ:1256` (N28) the quiz ring's letter dropped (`ring(theme)`), killed by `test/render-picture.test.ts`:502 and :614
- Mutant: `src/modules/render/adapters/typst/book.typ:1263` (N29) one writing line under each question (`range(1)`), killed by `test/render-picture.test.ts`:515 and :621
- Mutant: `src/modules/render/adapters/typst/book.typ:1303` (N30) the key's model answer dropped, killed by `test/render-picture.test.ts`:525 and :624
- Mutant: `src/modules/render/adapters/typst/book.typ:1242` (N31) each extra's line (`e.lead`) dropped, killed by `test/render-picture.test.ts`:440, :487 and :594, :608
- Mutant: `src/modules/render/adapters/typst/book.typ:1274` (N32) the section's line (`part.lead`) dropped, killed by `test/render-picture.test.ts`:426 and :588
- Mutant: `src/modules/render/adapters/typst/book.typ:1247` (N33) each tip's text dropped, killed by `test/render-picture.test.ts`:431 and :588
- Mutant: `src/modules/render/adapters/typst/book.typ:1253` (N34) each quiz question dropped, killed by `test/render-picture.test.ts`:491 and :608
- Mutant: `src/modules/render/adapters/typst/book.typ:1261` (N35) each question of the QnA dropped, killed by `test/render-picture.test.ts`:511 and :618
- Mutant: `src/modules/render/adapters/typst/book.typ:1302` (N36) the key's numbered question dropped, killed by `test/render-picture.test.ts`:524 and :624
- Mutant: `src/modules/render/adapters/typst/book.typ:1196` (N37) the badge's number dropped (`[]`), killed by `test/render-picture.test.ts`:433 (tip 1's number in its badge) and :589
- Mutant: `src/modules/render/adapters/typst/book.typ:1224` (X2, round 1 High) `range(item.blankRows * n)` to `range((item.blankRows - 1) * n)`, one blank row fewer, killed by `test/render-picture.test.ts`:475 and :603 ("exactly 2 blank rows", 2 !== 3)
- Mutant: `src/modules/render/adapters/typst/book.typ:1224` (X2c, round 1 High) `range((item.blankRows + 1) * n)`, one blank row more, killed by `test/render-picture.test.ts`:475 and :603
- Mutant: `src/modules/render/adapters/typst/book.typ:1252` (X23) quiz questions in reverse (`e.questions.rev()`), killed by `test/render-picture.test.ts`:493 ("question 2 below question 1's options") and :608
- Mutant: `src/modules/render/adapters/typst/book.typ:1254` (X11) quiz options in reverse (`q.options.rev().enumerate()`), killed by `test/render-picture.test.ts`:498 ("a blue ball" after "a red kite") and :608
- Mutant: `src/modules/render/adapters/typst/book.typ:43` (HS1, round 1 Low 2) in Hindi spans only, "मदद" drawn "मद" and "पापा" "पा", killed by `test/render-picture.test.ts`:594 ("कैसे मदद की")
- Mutant: `src/modules/render/adapters/typst/book.typ:1224` (T1, round 2 Low 1) the blank cells' `block(height: step(theme, 3))` to `block(height: 0pt)`, each blank row 4.1 mm high, killed by `test/render-picture.test.ts`:477 and :604 ("blank row 1 is 4.1 mm high, at least 10 mm")
<!-- self-review: end -->

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-07-lay-out-picture-book.f1-worksheet-item-text at `fa94882` (base `8771a81`), 2027-01-02: OK, all checks passed. Review tier: light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 31 file(s), 31 pass, 0 fail: `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/layout-case.test.ts` pass, `test/layout-how-to.test.ts` pass, `test/layout-picture.test.ts` pass, `test/layout.test.ts` pass, `test/library-being-made.test.ts` pass, `test/library-download-local.test.ts` pass, `test/library-link.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-order-words.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/render-case.test.ts` pass, `test/render-how-to.test.ts` pass, `test/render-picture.test.ts` pass, `test/render.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass, `tests/f08-download/address.test.ts` pass, `tests/f08-download/invariants.test.ts` pass, `tests/f08-download/link.test.ts` pass, `tests/f08-download/who.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/render-picture.test.ts:409` real engine, f1 AC1, AC2, AC3: every printed text of Let's talk and play and the answer key, each worksheet item kind included, in the writer's shape (English) (pass, 904b4bb); `test/render-picture.test.ts:562` real engine, f1 AC1, AC2, AC3: every printed text of Let's talk and play and the answer key, each worksheet item kind included, in the writer's shape (Hindi) (pass, 904b4bb) | yes |
  | AC2 | `test/render-picture.test.ts:409` real engine, f1 AC1, AC2, AC3: every printed text of Let's talk and play and the answer key, each worksheet item kind included, in the writer's shape (English) (pass, 904b4bb); `test/render-picture.test.ts:562` real engine, f1 AC1, AC2, AC3: every printed text of Let's talk and play and the answer key, each worksheet item kind included, in the writer's shape (Hindi) (pass, 904b4bb) | yes |
  | AC3 | `test/render-picture.test.ts:409` real engine, f1 AC1, AC2, AC3: every printed text of Let's talk and play and the answer key, each worksheet item kind included, in the writer's shape (English) (pass, 904b4bb); `test/render-picture.test.ts:562` real engine, f1 AC1, AC2, AC3: every printed text of Let's talk and play and the answer key, each worksheet item kind included, in the writer's shape (Hindi) (pass, 904b4bb); `test/render-picture.test.ts:627` real engine, f1 AC3: a worksheet with no item to draw has no sketch box, its items where the box would be (pass, 904b4bb) | yes |
  | AC4 | the `- Mutant:` lines and the Pre-flight table above | yes |

  ```
  pre-review p6-f05-07-lay-out-picture-book.f1-worksheet-item-text: origin/card/p6-f05-07-lay-out-picture-book...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-31/p6-f05-07-lay-out-picture-book.f1-worksheet-item-text
  NOTE origin/master was merged (up to ede3326): the files and commits of that merge are not read as the card's
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) no commit touches src/, so there is nothing the tests must precede
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 31 test file(s) are this card's: test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/layout-case.test.ts test/layout-how-to.test.ts test/layout-picture.test.ts test/layout.test.ts test/library-being-made.test.ts test/library-download-local.test.ts test/library-link.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-order-words.test.ts test/orders-topic-refusal.test.ts test/render-case.test.ts test/render-how-to.test.ts test/render-picture.test.ts test/render.test.ts test/start-up-database.test.ts test/tsx-modules.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/startup.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/layout-case.test.ts
  PASS (t) test/layout-how-to.test.ts
  PASS (t) test/layout-picture.test.ts
  PASS (t) test/layout.test.ts
  PASS (t) test/library-being-made.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/library-link.test.ts
  PASS (t) test/orders-draft.test.ts
  PASS (t) test/orders-form-complete.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-order-words.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/render-case.test.ts
  PASS (t) test/render-how-to.test.ts
  PASS (t) test/render-picture.test.ts
  PASS (t) test/render.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/worker-concurrency.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  PASS (t) test/writer-case.test.ts
  PASS (t) tests/f08-download/address.test.ts
  PASS (t) tests/f08-download/invariants.test.ts
  PASS (t) tests/f08-download/link.test.ts
  PASS (t) tests/f08-download/who.test.ts
  REVIEW light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f05-07-lay-out-picture-book.f1-worksheet-item-text: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`.
- Round 1: FAIL, 2027-01-02

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | `test/render-picture.test.ts:464` (English f1 test; the walk row "Table ... blank rows", :458-464) | AC1 requires a test to assert the table's blank rows. The assertion is `cells[0].y - numbers[3].y > table.blankRows * inch(0.4)`, a lower bound that uses the wrong unit. Under real Typst each blank row adds 0.56 in, not 0.4 in. I measured the gap between the "Owl" row and item "4.": 0.547 in with 0 blank rows, 1.107 with 1, 1.667 with 2 and 2.227 with 3, against a threshold of 0.80 in for the fixture's 2 rows. So the check catches "no blank rows" and nothing else. Its own message, "2 blank rows before item 4", says more than it checks. The Hindi test does not check blank rows at all. | Mutant X2: at `book.typ` `picture-worksheet`, `range(item.blankRows * n)` becomes `range((item.blankRows - 1) * n)`. `render-picture` stays 18/18. A worksheet the writer ordered with 2 rows for the child to fill in prints 1, the book is still 26 pages and `overflows` is `[]`. One row too many (X2c, `+ 1`) also leaves 18/18. This is the defect the card exists to close (worksheet content lost with the suite green), for an element AC1 names. AC1 is ticked but this part of it is not met. |
| 2 | Low | `test/render-picture.test.ts:518` (`squash`) | The Hindi reading merges any repeated group of 1 to 3 code points, in the needle and in the page alike. So it cannot tell "मदद" from "मद" or "पापा" from "पा". 9 of the fixture's 50 Hindi texts are changed by `squash`. | Mutant HS1: in Hindi spans only, "मदद" is drawn as "मद" and "पापा" as "पा". All 4 Hindi tests still pass, with "कैसे मद की" printed. I found no realistic defect that would drop exactly one of a repeated pair, so this stays Low. |

Lessons: 1 → class 2

Notes:
- N1, N2, N3, N4 and N21 each fail both f1 writer's-shape tests under real Typst 0.15.1.
- 32 own book.typ mutants: all killed except X2 (finding 1). X23 and X11 are killed only by the Hindi test's ordering; the English test does not check quiz question or option order.
- Dropping each of the 51 Hindi texts one at a time: all 51 killed.
- The Hindi search finds a text anywhere later on the page, so a short dropped text can be found inside a later text; caught today only by order.
- The card changed 1 file (test/render-picture.test.ts); pre-review with p0f-70's handling now says OK, light tier.
- tsc clean; render-picture 18/18; layout-picture 23/23.
- chain.sh --check-base exits 0; chain.sh --may-merge exits 0, so on a PASS this card merges the chain.
````
- Round 2: PASS, 2027-01-02

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | `test/render-picture.test.ts:466-469` (English), `:592-595` (Hindi); `book.typ:1224` | The blank rows are now counted exactly, but nothing checks their height. The round-1 lower bound on the gap was removed, and it never caught this either. | My mutant T1: the blank cells' `block(height: step(theme, 3))` becomes `block(height: 0pt)`. Each blank row shrinks from 14.2 mm to 4.1 mm, too small for a child to write in. Both f1 tests still pass, because there are still 3 rules. This is a size (cosmetic) regression, not dropped text, so it fits `.m3-cosmetic-mutant-tests`. |
| 2 | Low | card Pre-flight, AC4 row | The Pre-flight cites the comment "(Every item's printed text: the f1 walk below.)" at `:376-377`. At `fa94882` it is at `:380`. | A reader following the citation lands 3 lines early. Nothing else is affected. |

Notes:
- The High is fixed: X2 and X2c fail both f1 tests; 0 blank rows, one cell per blank row and a table with no stroke are also killed.
- `rowRules` holds up: the only thin shapes on pages 22 and 15 are the 5 table rules; writing lines are filled, not stroked.
- `repeated` is sound: it fires 5 times, all on the reader's copy of a cluster; 10 Hindi-only boundary mutants each fail the Hindi test.
- Re-ran 9 of the 26 listed mutants and 7 new quiz mutants: all killed.
- render-picture 18/18, layout-picture 23/23 under real Typst; tsc clean; CI 53200376117 succeeded.
- chain.sh --check-base exits 0 and --may-merge exits 0: this card's closer merges the chain.
````
- Closure: coordinator 2027-01-02: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/53206903699. The chain `p6-f05-07-lay-out-picture-book` merged into master at `86be701` by `merge-card.sh` (this card's branch `card/p6-f05-07-lay-out-picture-book.f1-worksheet-item-text` at `35f1ce7`, which holds the tip `origin/card/p6-f05-07-lay-out-picture-book` `8771a81`: `merge-base --is-ancestor` exit 0; `chain.sh --may-merge` exit 0), first attempt; pre-check `render-picture` 18/18 under real Typst; the head's CI run https://github.com/kindimelokids/ebook-app/actions/runs/53205194785 Success.

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: created by split.sh from p6-f05-07-lay-out-picture-book round 2 (depth 1).
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: filled from the parent's round-2 verdict: the High verbatim, M2 and L3 folded as a coordinator exception to rule 6 (2027-01-02).
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: pre-review at `6ef05a0`: FAIL, 5 problem(s); the card's tests 27 pass, 0 fail; review tier light (effort medium).
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: tests only (`904b4bb`), no source change needed; origin/master merged (`6ef05a0`, pushed). CI run 53193909404 Success at `6ef05a0`: https://github.com/kindimelokids/ebook-app/actions/runs/53193909404. `chain.sh --check-base` exits 0. `render-picture` 18/18 under real Typst 0.15.1, alone; pre-review's 27 card test files all pass; its 5 FAIL (a) are origin/master's files (Pre-flight note, `p0f-70`). 21 mutants, all killed. Released to review.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 1). 
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: released to in-progress/. round 1 FAIL: H1 blank rows, folded L2, X23/X11
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: pre-review at `fa94882`: FAIL, 5 problem(s); the card's tests 26 pass, 5 fail; review tier light (effort medium). (The 5: a `next dev` server left in this worktree by an earlier pre-review of mine that I stopped mid-run; stopped, re-run below.)
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: pre-review at `fa94882`: OK, all checks passed; the card's tests 31 pass, 0 fail; review tier light (effort medium).
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: round 2: H1 fixed test-first (blank rows counted by the table's row rules, English and Hindi; X2 and X2c fail); folded as a coordinator exception to rule 6 (2027-01-02): the English quiz's order (X23, X11 killed in English) and L2 (only the reader's repeat of a cluster is dropped; HS1 fails). Tests only, `ea2fed1` and `fa94882`; origin/master merged (`e084b41`). CI run 53200376117 Success at `fa94882`: https://github.com/kindimelokids/ebook-app/actions/runs/53200376117. `chain.sh --check-base` exits 0. `render-picture` 18/18 alone under real Typst. Released to review.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 2). 
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: round 2 PASS; both Lows folded as a coordinator exception to rule 6 (2027-01-02). L1: each blank row at least 10 mm high, English :476-477 and Hindi :604 (`blankHeights` :205); T1 fails both ("blank row 1 is 4.1 mm high"), `7170ef4`. L2: the comment's citation is now `:385-386`, and every test-line citation of the Pre-flight is moved to the head's lines. origin/master merged (`35f1ce7`, pushed); `render-picture` 18/18 alone under real Typst; `chain.sh --check-base` exits 0.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: CI Success at `35f1ce7` (https://github.com/kindimelokids/ebook-app/actions/runs/53205194785); `merge-card.sh` (FACTORY_MERGE_INSTALL='npm ci --offline', AI keys emptied, suite `render-picture`) merged the chain into master at `86be701`; the merge commit's full suite green on https://github.com/kindimelokids/ebook-app/actions/runs/53206903699. review-lessons.md class 2 Code count +1 (round 1's Lessons line). Closed: round 2 PASS; L1 L2 folded; chain merged.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: released to done/. round 2 PASS; L1 L2 folded; chain merged

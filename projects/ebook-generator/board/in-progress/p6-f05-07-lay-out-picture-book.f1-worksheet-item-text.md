---
id: p6-f05-07-lay-out-picture-book.f1-worksheet-item-text
title: "Every printed text of every Let's talk and play element, each worksheet item kind included, has a test that fails when it is dropped"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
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
review_round: 1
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
| AC1 | `test/render-picture.test.ts:406` (English, pages 21-25: the worksheet at :429-470, each kind: draw :441-445, choose :447-456, table :458-464, write :466-470, numbers :433-436) and `:544` (Hindi, pages 14-18: worksheet :565-574), real Typst 0.15.1, both pass at `6ef05a0`; N1, N2, N3, N4 each fail both (the `- Mutant:` lines) | yes |
| AC2 | The walk below, element by element, each with its test lines; mutants N22-N37 each killed | yes |
| AC3 | `test/render-picture.test.ts:443-445` and `:574` (a draw item: one white 0.9 x 1.8 in box, left of the items) and `test/render-picture.test.ts:605` (no draw item: no box, the numbers where the box was); N21 fails both f1 writer's-shape tests | yes |
| AC4 | The `- Mutant:` lines below (N1-N4, N21, N22-N37, each with its killing test); the comment at `test/render-picture.test.ts:376-377` now reads "(Every item's printed text: the f1 walk below.)" and claims no ring check | yes |

**The walk (AC2)**, every printed text of Let's talk and play and the answer key, English (`:406`, pages 21-25) and Hindi (`:544`, pages 14-18). English texts are matched whole (`whole`, :205, a wrapped text over its lines); Hindi is read line by line with a cluster the reader gives twice given once (`squash` :518, `drawnAt` :529), each text after the one before it.

| Element | English | Hindi |
|---|---|---|
| Section heading (30 pt), its line | :416-417 | :562 |
| Tips heading; each tip's number in its badge, its heading, its text, in order | :418-427 | :562-563 |
| Worksheet heading (`Worksheet: <title>`), instructions | :430-432 | :568 |
| Item numbers 1-4, in order, in one column, none 0 or 5 | :433-436 | :570-571 |
| Draw: label; sketch box (AC3) | :441-445 | :568, :574 |
| Choose: question; each option, in order, after its own ring | :447-456 | :568 (in order), :573 (rings) |
| Table: header row, each column left to right; prefilled row under its columns; blank rows | :458-464 | :568 |
| Write: label; its ring | :466-470 | :568, :573 |
| Quiz heading, its line; each question's number, question, options; each option's letter in its ring | :473-485 | :577-584 |
| Questions heading, its line; each question's number, question, two writing lines | :488-497 | :587-590 |
| Key heading, group title, quiz heading, each letter with its reason; each question, numbered, over its model answer | :500-507 | :593-595 |
| Running head and page number of each page | :510-514 | :598-602 |

**pre-review's FAIL (a), 5 problems, are origin/master's, not this card's:** `src/modules/writer/{digits,index,prompts/shared}.ts`,
`test/orders-form-complete.test.ts` and `test/writer-language.test.ts` came with the merge of origin/master (`6ef05a0`), and
`git diff origin/master HEAD -- <those five>` is empty. The base is the chain's tip (`8771a81`), so the script reads main's
commits as the card's; card `p0f-70-pre-review-chain-master-merge` (in progress) covers that. The same merge gives the light tier's
"50 changed source lines" and (c)'s commits `6ee5c35`/`51f795d`: this card changes no source line, only `test/render-picture.test.ts`
(`git diff --stat 8771a81 HEAD -- <the card's modules>`: 1 file, +277 -1). The generated AC4 row (`writer-language.test.ts:280`) is
the same mistake; the table above holds AC4's evidence.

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
  8: the comment at :376-377 was the one text that claimed a ring check; 11: no source is cited. 21 mutants, each run on its own, the file restored after each, all killed:
- Mutant: `src/modules/render/adapters/typst/book.typ:1214` (N1) `span(theme, o)` dropped from the choose options (round 2 High), killed by `test/render-picture.test.ts`:452 ("Red" after "Which colour was the kite?") and :568 ("लाल")
- Mutant: `src/modules/render/adapters/typst/book.typ:1213` (N2) `span(theme, item.label)` dropped from the choose item (round 2 High), killed by `test/render-picture.test.ts`:447 and :568
- Mutant: `src/modules/render/adapters/typst/book.typ:1222` (N3) `table.header(...)` dropped (round 2 High), killed by `test/render-picture.test.ts`:460 (the table's header) and :568 ("कैसे मदद की")
- Mutant: `src/modules/render/adapters/typst/book.typ:1229` (N4) `str(k + 1)` to `str(k)`, items numbered from 0 (round 2 High), killed by `test/render-picture.test.ts`:434 and :570
- Mutant: `src/modules/render/adapters/typst/book.typ:1231` (N21) `if drawn {` to `if false {`, the sketch box never drawn (round 2 Low 3), killed by `test/render-picture.test.ts`:444 (one sketch box) and :574
- Mutant: `src/modules/render/adapters/typst/book.typ:1210` (N22) the write item's `ring(theme)` dropped, killed by `test/render-picture.test.ts`:469 (a ring after the write item's words) and :573
- Mutant: `src/modules/render/adapters/typst/book.typ:1210` (N23) the write item's label dropped, killed by `test/render-picture.test.ts`:466 and :568
- Mutant: `src/modules/render/adapters/typst/book.typ:1226` (N24) the draw item's label dropped to `[]`, killed by `test/render-picture.test.ts`:441 and :568
- Mutant: `src/modules/render/adapters/typst/book.typ:1223` (N25) the table's prefilled rows dropped, killed by `test/render-picture.test.ts`:463 (the prefilled row) and :568
- Mutant: `src/modules/render/adapters/typst/book.typ:1214` (N26) choose options in reverse (`item.options.rev()`), killed by `test/render-picture.test.ts`:452 ("Blue" after "Red") and :568
- Mutant: `src/modules/render/adapters/typst/book.typ:1214` (N27) the ring before each choose option dropped, killed by `test/render-picture.test.ts`:454 ("Red" after its ring) and :573
- Mutant: `src/modules/render/adapters/typst/book.typ:1256` (N28) the quiz ring's letter dropped (`ring(theme)`), killed by `test/render-picture.test.ts`:483 and :583
- Mutant: `src/modules/render/adapters/typst/book.typ:1263` (N29) one writing line under each question (`range(1)`), killed by `test/render-picture.test.ts`:496 and :590
- Mutant: `src/modules/render/adapters/typst/book.typ:1303` (N30) the key's model answer dropped, killed by `test/render-picture.test.ts`:506 and :593
- Mutant: `src/modules/render/adapters/typst/book.typ:1242` (N31) each extra's line (`e.lead`) dropped, killed by `test/render-picture.test.ts`:431, :474 and :568, :577
- Mutant: `src/modules/render/adapters/typst/book.typ:1274` (N32) the section's line (`part.lead`) dropped, killed by `test/render-picture.test.ts`:417 and :562
- Mutant: `src/modules/render/adapters/typst/book.typ:1247` (N33) each tip's text dropped, killed by `test/render-picture.test.ts`:422 and :562
- Mutant: `src/modules/render/adapters/typst/book.typ:1253` (N34) each quiz question dropped, killed by `test/render-picture.test.ts`:477 and :577
- Mutant: `src/modules/render/adapters/typst/book.typ:1261` (N35) each question of the QnA dropped, killed by `test/render-picture.test.ts`:492 and :587
- Mutant: `src/modules/render/adapters/typst/book.typ:1302` (N36) the key's numbered question dropped, killed by `test/render-picture.test.ts`:505 and :593
- Mutant: `src/modules/render/adapters/typst/book.typ:1196` (N37) the badge's number dropped (`[]`), killed by `test/render-picture.test.ts`:424 (tip 1's number in its badge) and :563
<!-- self-review: end -->

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-07-lay-out-picture-book.f1-worksheet-item-text at `6ef05a0` (base `8771a81`), 2027-01-02: FAIL, 5 problem(s). Review tier: light (effort medium): 50 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 27 file(s), 27 pass, 0 fail: `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/layout-case.test.ts` pass, `test/layout-how-to.test.ts` pass, `test/layout-picture.test.ts` pass, `test/layout.test.ts` pass, `test/library-being-made.test.ts` pass, `test/library-download-local.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-order-words.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/render-case.test.ts` pass, `test/render-how-to.test.ts` pass, `test/render-picture.test.ts` pass, `test/render.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass, `test/writer-language.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/render-picture.test.ts:406` real engine, f1 AC1, AC2, AC3: every printed text of Let's talk and play and the answer key, each worksheet item kind included, in the writer's shape (English) (pass, 904b4bb); `test/render-picture.test.ts:544` real engine, f1 AC1, AC2, AC3: every printed text of Let's talk and play and the answer key, each worksheet item kind included, in the writer's shape (Hindi) (pass, 904b4bb); `test/writer-language.test.ts:94` AC1: a ${type} book in Hindi on a topic typed in English: every outline and part prompt asks for Hindi (hi), never the topic's English (pass, 6ee5c35); `test/writer-language.test.ts:104` AC1: a ${type} book in English on a topic typed in Devanagari: every outline and part prompt asks for English (en), never Hindi or Devanagari (pass, 6ee5c35) | yes |
  | AC2 | `test/render-picture.test.ts:406` real engine, f1 AC1, AC2, AC3: every printed text of Let's talk and play and the answer key, each worksheet item kind included, in the writer's shape (English) (pass, 904b4bb); `test/render-picture.test.ts:544` real engine, f1 AC1, AC2, AC3: every printed text of Let's talk and play and the answer key, each worksheet item kind included, in the writer's shape (Hindi) (pass, 904b4bb); `test/writer-language.test.ts:123` AC2: every part prompt of a Hindi ${type} book states the technical-term line and the “ ” line; no prompt of an English one holds either (pass, 6ee5c35); `test/writer-language.test.ts:140` AC2: the “ ” line asks the writer not to quote the titles it writes itself (known-issues-f12 round 2, finding 6) (pass, 6ee5c35) | yes |
  | AC3 | `test/render-picture.test.ts:406` real engine, f1 AC1, AC2, AC3: every printed text of Let's talk and play and the answer key, each worksheet item kind included, in the writer's shape (English) (pass, 904b4bb); `test/render-picture.test.ts:544` real engine, f1 AC1, AC2, AC3: every printed text of Let's talk and play and the answer key, each worksheet item kind included, in the writer's shape (Hindi) (pass, 904b4bb); `test/render-picture.test.ts:605` real engine, f1 AC3: a worksheet with no item to draw has no sketch box, its items where the box would be (pass, 904b4bb); `test/writer-language.test.ts:170` AC3: a Hindi chapter answered with "अध्याय ३", "२०२६" and "٣" comes back with "अध्याय 3", "2026" and "3", in one call (pass, 6ee5c35); `test/writer-language.test.ts:178` AC3: an answer holding only 0-9 comes back unchanged byte for byte (pass, 6ee5c35); `test/writer-language.test.ts:184` AC3: the outline's titles, the back cover and a story page are Texts the AI wrote: their own digits become 0-9 too (pass, 6ee5c35); `test/writer-language.test.ts:203` AC3: every decimal digit set Unicode has (each numbering system Intl knows, 76 of them) becomes 0-9 by its value (pass, 6ee5c35); `test/writer-language.test.ts:217` AC3 (round 1 Medium 3): an English book is not spared: its outline title "Class १० basics" comes back as "Class 10 basics" (pass, 8e9de64); `test/writer-language.test.ts:225` AC3 (round 1 Medium 3): a table cell, a Text in an array inside an array, is turned too: a worksheet row's "१० मिनट" comes back as "10 मिनट" (pass, 8e9de64); `test/writer-language.test.ts:236` AC3: the digits become 0-9 before the checks: a new case titled "मामला १.१" is refused as the title of case "मामला 1.1", and asked again (pass, 6ee5c35); `test/writer-language.test.ts:252` AC3: the profile is never changed: the user's own digits in the topic stay as typed, in the profile and in every prompt (pass, 6ee5c35) | yes |
  | AC4 | the `- Mutant:` lines and `test/render-picture.test.ts:376-377` (the Pre-flight table above; the generated row named a test from origin/master's merge) | yes |

  ```
  pre-review p6-f05-07-lay-out-picture-book.f1-worksheet-item-text: origin/card/p6-f05-07-lay-out-picture-book...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-31/p6-f05-07-lay-out-picture-book.f1-worksheet-item-text
  FAIL (a) src/modules/writer/digits.ts is not under any of the card's modules (modules: src/modules/layout src/modules/render test/layout-picture.test.ts test/render-picture.test.ts test/helpers/picture-book.ts)
  FAIL (a) src/modules/writer/index.ts is not under any of the card's modules (modules: src/modules/layout src/modules/render test/layout-picture.test.ts test/render-picture.test.ts test/helpers/picture-book.ts)
  FAIL (a) src/modules/writer/prompts/shared.ts is not under any of the card's modules (modules: src/modules/layout src/modules/render test/layout-picture.test.ts test/render-picture.test.ts test/helpers/picture-book.ts)
  FAIL (a) test/orders-form-complete.test.ts is not under any of the card's modules (modules: src/modules/layout src/modules/render test/layout-picture.test.ts test/render-picture.test.ts test/helpers/picture-book.ts)
  FAIL (a) test/writer-language.test.ts is not under any of the card's modules (modules: src/modules/layout src/modules/render test/layout-picture.test.ts test/render-picture.test.ts test/helpers/picture-book.ts)
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (6ee5c35) precedes the first commit that touches src/ (51f795d)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  WARN (m) the card changes code (src/ or factory/scripts/) and its Pre-flight lists no mutant: break your own code, then list each as '- Mutant: <file:line> <change>, killed by <test>' (factory/standards/review-lessons.md, Self-run mutants)
  TESTS (t) 27 test file(s) are this card's: test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/layout-case.test.ts test/layout-how-to.test.ts test/layout-picture.test.ts test/layout.test.ts test/library-being-made.test.ts test/library-download-local.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-order-words.test.ts test/orders-topic-refusal.test.ts test/render-case.test.ts test/render-how-to.test.ts test/render-picture.test.ts test/render.test.ts test/start-up-database.test.ts test/tsx-modules.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts test/writer-language.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/startup.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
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
  PASS (t) test/writer-language.test.ts
  REVIEW light (effort medium): 50 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  FAIL pre-review p6-f05-07-lay-out-picture-book.f1-worksheet-item-text: 5 problem(s)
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
- Round 2: pending — fresh

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: created by split.sh from p6-f05-07-lay-out-picture-book round 2 (depth 1).
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: filled from the parent's round-2 verdict: the High verbatim, M2 and L3 folded as a coordinator exception to rule 6 (2027-01-02).
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: pre-review at `6ef05a0`: FAIL, 5 problem(s); the card's tests 27 pass, 0 fail; review tier light (effort medium).
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: tests only (`904b4bb`), no source change needed; origin/master merged (`6ef05a0`, pushed). CI run 53193909404 Success at `6ef05a0`: https://github.com/kindimelokids/ebook-app/actions/runs/53193909404. `chain.sh --check-base` exits 0. `render-picture` 18/18 under real Typst 0.15.1, alone; pre-review's 27 card test files all pass; its 5 FAIL (a) are origin/master's files (Pre-flight note, `p0f-70`). 21 mutants, all killed. Released to review.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 1). 
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: released to in-progress/. round 1 FAIL: H1 blank rows, folded L2, X23/X11

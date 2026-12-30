---
id: p6-f05-03-write-how-to-book
title: "Write a how-to / guide as valid content: five parts a chapter, numbered steps, English or Hindi"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/book-model, ebook-app/src/modules/writer, ebook-app/test/writer-how-to.test.ts]
depends_on: [p6-f05-01-write-case-book]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-cf9b085a
claimed_at: 2026-12-30T23:18:42+0530
branch: card/p6-f05-03-write-how-to-book
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p6-f05-03-write-how-to-book — Write a how-to / guide as valid content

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

From a how-to / guide profile (English or Hindi, N pages, tier, reader level, extras), `writer.outline(spec)` and
`writer.writePart(spec, partRef, feedback?)` produce content valid against schema 1.1's `HowToBody`: each chapter's
title and its five parts in order, the steps numbered, each step with a description for its optional picture, then the
chapter's extras. It adds the how-to type to `book-model` (`sectionsOf`) and `writer`. A surface split
(`task-sizing.md` §Splitting, 3), verified at `writer`'s interface; `p6-f05-09` calls it in an attempt.

## Why these dependencies

`p6-f05-01-write-case-book` is the card before this one on `book-model` and `writer` (after `p6-f03-01`).

## Acceptance criteria

- [ ] AC1 — Given a how-to profile in English and one in Hindi and `ai-text`'s fake, when `outline` and then `writePart`
  for each chapter run and the parts are assembled, then `book-model.validate` accepts the content (`HowToBody`), and
  each chapter has its title and, in this order, what you will achieve, what you need, numbered steps (each with its
  text and a description for its optional figure), common mistakes and how to check it worked (feature-05 AC14); the
  Hindi book's running text is in Devanagari.
- [ ] AC2 — Given N = 24, 50 and 300 with no extras and with every extra, when `outline` runs, then it plans its chapters
  and their word targets from page-fit's how-to counts (126 words a laid-out 6×9 page; the extras' pages), aiming at
  N+1, with at most K chapters (plan Risk 5); each `howto-chapter` part carries its target (plan §Type interface).
- [ ] AC3 — Given extras ordered, then each chapter holds exactly the ordered ones in feature-05 AC18's order and AC19's
  numbers, with the MCQ answers and explanations and the QnA model answers kept for the answer key (AC20).
- [ ] AC4 — Given `feedback.targetWords` for a chapter, when `writePart` rewrites it, then its words are counted in code
  (ADR 0004 B3) and the retries of `p6-f03-01` AC4 apply; `sectionsOf('how-to-guide')` returns plan §Type interface's
  order.
- [ ] AC5 — Given the how-to parts' schema, then it goes through `ai-text`'s strict or JSON mode as `p6-f03-01` AC3 built
  it, checked against the full schema, not loosened (`known-issues-adr.md` §ADR 0004 round 1, finding 3); usage is
  recorded by `metering` against `costRef`, no key appears in any output, and the tests run on the fake, no network.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Phase table, §Type interface, §Risks row 5 | the outline shape, `partRef`, K |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §D. How-to / guide, §F. Extras and the answer key | the how-to template |
| `projects/ebook-generator/architecture/book-schema.md` §How to read the schema, §Field trace (rows `HowToBody.chapters`, `Figure.*`, `Extras.*`) | what valid content is |
| `projects/ebook-generator/architecture/book-schema.json` lines 1-936 (`$defs` `HowToBody`, `Figure`, `Extras`) | the schema |
| `projects/ebook-generator/prototypes/page-fit/README.md` §AC1: words per page and pages per extra | the counts the outline plans from |
| `projects/ebook-generator/design/book-themes/how-to-guide/style-spec.md` §Fit rules for the generator | the theme's own fit rules |
| `projects/ebook-generator/adr/0004-text-ai.md` §Decision, §Settings, §The release bar, and what must change to clear it (B2, B3) | routing, retries, length |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `book-model`, `writer`) | interfaces |
| `projects/ebook-generator/specs/features/known-issues-f05.md` INDEX only | accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0004 round 1, findings 2-11, and round 2, findings 2-6 | by the rule (`writer`, `book-model`); AC5 is round 1, finding 3 |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10 | by the rule (tagged `writer`, `book-model`); not fixed by the plan |

Known-issues lists by the rule for `book-model`, `writer` (re-run 2026-12-29): `known-issues-adr.md` §4, and
`known-issues-f03.md` §4, §7, accounted in the plan (`p6-f05-01` carries §7's K).

## Out of scope

- Laying the how-to out → `p6-f05-06`. Its fit loop (beyond ±25% bias) → `p6-f05-08`, `-09`. Picture books → `p6-f05-05`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 2 items fixed (check (a): the new test file joins `modules:`, handoff log; the coordinator's note: the step schema keeps only its text keys, `7e7cfba`).
- [x] Round 2: checked again on 2026-12-31 after round 1's FAIL. Fixed: High 1 (`0e22f4e` tests, `e7a87f1` code), High 2 (guard test in `0e22f4e`), Mediums 3-5 folded (coordinator exception to rule 6, 2026-12-30). Branch merged with origin/master (`83b6017`, normal merge).
- Full suite: GitHub Actions run 103, https://github.com/kindimelokids/ebook-app/actions/runs/52813778139, on `83b6017`: Success (tests 1195, pass 1083, fail 0, skipped 112 under `tests/PENDING`). Round 1's head `7e7cfba`: run 97, Success. Run 95 on `95d10b1` failed one test, `test/rendered-words.test.ts:42`, `ENOTEMPTY` removing `/tmp/ebook-chrome-*` (Chrome temp-dir cleanup in `test/helpers/chrome.ts`, outside this card).
- Round 1 findings: **High 1**, `howToPlan` now follows page-fit's plan (`fit.py` `WordsBook.plan`): whole pages a chapter, each filled to half a page short of its end (`ROOM_HUNDREDTHS = 50`), and page-fit's chapter rule (fewer chapters while they would average under 250 step words: 2 at 24 pages with every extra). Page-fit's own book (120 pages, every extra, 15 chapters) plans 4,674 step words, against page-fit's 4,680 (each chapter rounded). The AC2 test now counts pages under strict rounding up: N+1 in every case, half a page (0.45-0.55) of room on each chapter's last page, for N = 24, 50, 300 with no extras, every extra, MCQs only and QnA only, plus a test that pins the 4,680 words and N = 24 and 300 with no extras in N to N+2. The reviewer's `sim.mts` gives N+1 at 124, 126 and 128 words a page, 0% over N+2 under ±0.1 page jitter; `sweep.mts` 124,096 plans, none bad, none null. **High 2**, a Hindi chapter with Hindi titles and list but English achieve, steps, mistakes and check is refused naming the running text (test). **M3**, MCQ-only and QnA-only cases added; the strict count kills `FIVE_PARTS_WORDS = 0` and `hasKey = mcqs`. **M4**, "What you need" is its own group, `list of what you need` (test). **M5**, `numberedStep` refuses `1.`, `1)`, `1:`, `1 - `, `Step 1`, `चरण 1`, not `10-minute soak`, `24-hour cure`, `1.5 litres of water`, `3-way valve: open it` (test). Mutants with the reviewer's `mut.sh` (my worktree): 8 applied, 8 killed (running text deleted, needs group deleted, `FIVE_PARTS_WORDS = 0`, `hasKey = mcqs`, room 0, the 250 rule off, the round 1 regex, `numberedStep` off). `capture.mts`: the 4,140 requests are byte-identical to round 1's capture; against the base only the picture-book `unsupported` text differs.
- Course and case byte-identical: a scratch script captured every request (prompt, schema, purpose) the writer sends for the English and Hindi Course samples (outline, a chapter, the back cover, each with and without a target) and the case sample (outline, a case, one more case, extras, back cover): 19 requests, identical bytes on origin/master `c6cbc2b` and on `7e7cfba` (sha1 `99746f82`).
- Choices, for the reviewer: a how-to outline chapter carries `targetWords` (plan §Type interface: "each `howto-chapter` part carries its target"), used when `writePart` gets no `feedback.targetWords`; a target counts every word of the chapter (five parts, steps, extras), as Course's does, so its plan adds the schema sample's means for the non-step parts (107 words) and each extra (tips 82, worksheet 45, MCQs 179, QnA 90, checklist 43) to page-fit's 126 step words a page. Each step's `figure` is `null` in the part (the place unfilled, so the assembled content validates), and `Written.figureDescriptions` holds one English sentence a step for `images`. A step title that numbers itself is refused (the template numbers steps). Chapters: max(3, round(N/8)), under K, fewer while they would average under 250 step words (page-fit's rule) or a chapter could not hold two steps (35 words each); `null`, so `unsupported`, when not even one fits. Each chapter's pages are filled to half a page short of their end.
- Residual risks: page-fit measured the how-to in English only, so a Hindi how-to plans at the English 126 words a page; the answer key is planned at 0.46 a chapter whenever MCQs or QnA are ordered (measured with both), so a book with only one of them may land at N rather than N+1, still within N to N+2; the plan models the layout at page-fit's figures, and page-fit's exact writer still rendered its 120-page book at 122; the fit loop (`p6-f05-08`, `-09`) corrects all three.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-03-write-how-to-book at `83b6017` (base `fb9681f`), 2026-12-31: OK, all checks passed. Review tier: full (effort high): 280 changed source lines, over 200.
  The card's tests (`pre-review.sh --tests`): 20 file(s), 20 pass, 0 fail: `test/ai-text-strict-schema.test.ts` pass, `test/ai-text.test.ts` pass, `test/book-model.test.ts` pass, `test/book-schema-copy.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/languages.test.ts` pass, `test/layout.test.ts` pass, `test/library-download-local.test.ts` pass, `test/library.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/render.test.ts` pass, `test/schema-check.test.ts` pass, `test/validator.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass, `test/writer-how-to.test.ts` pass, `test/writer.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/writer-how-to.test.ts:200` AC1: a ${lang} how-to, outline then every chapter then the back cover, assembles into valid HowToBody content in the five parts' order (pass, 294a6da); `test/writer-how-to.test.ts:228` AC1: the chapter prompt names the five parts in order and asks for unnumbered steps, each with a figure description (pass, 294a6da); `test/writer-how-to.test.ts:241` AC1: an English chapter for a Hindi book is refused naming its running text, English step titles naming them, and asked again (pass, 294a6da); `test/writer-how-to.test.ts:259` AC1 (round 1 High 2): a Hindi chapter with Hindi titles and list but English achieve, steps, mistakes and check is refused naming its running text (pass, 0e22f4e); `test/writer-how-to.test.ts:275` AC1 (round 1 Medium 4): an English "What you need" list in a Hindi chapter is refused naming it, though the rest is Hindi (pass, 0e22f4e); `test/writer-how-to.test.ts:287` AC1 (round 1 Medium 5): a step title that starts with a quantity is not a numbered step; "1)", "2:" and "Step 4" are (pass, 0e22f4e); `test/writer-how-to.test.ts:310` AC1: the figure description is not book text: English for a Hindi book is kept, uncounted, and not in the part (pass, 294a6da); `test/writer-how-to.test.ts:320` AC1: a numbered step title is refused, since the book numbers its steps; an empty figure description is refused; both asked again (pass, 294a6da); `test/writer-how-to.test.ts:339` AC1: a how-to book asked for a part it has not, a chapter out of range, or with no outline is refused before any call; a Course book has no howto-chapter (pass, 294a6da) | yes |
  | AC2 | `test/writer-how-to.test.ts:400` AC2: ${n} pages with ${name}: page-fit's chapters, each with a word target, planned to N+1 pages with half a page of room in each (pass, 0e22f4e); `test/writer-how-to.test.ts:419` AC2 (round 1 High 1): page-fit's own book, 120 pages with every extra in 15 chapters, plans its 4,680 words of steps; 24 and 300 pages with no extras land in N to N+2 (pass, 0e22f4e); `test/writer-how-to.test.ts:434` AC2: writing a chapter with no feedback asks for its outline target; feedback.targetWords takes its place (pass, 294a6da); `test/writer-how-to.test.ts:444` AC2: the chapter cap K bounds the chapters: fewer, longer chapters on the same pages (pass, 294a6da); `test/writer-how-to.test.ts:453` AC2: a disclaimer page from the tick takes a page of steps (pass, 294a6da); `test/writer-how-to.test.ts:463` AC2: pages too few for a how-to are refused before any call (pass, 294a6da); `test/writer-how-to.test.ts:469` AC2: an outline off the planned chapter count, in English for a Hindi book, or over K is refused and asked again (pass, 294a6da) | yes |
  | AC3 | `test/writer-how-to.test.ts:492` AC3: every extra ordered comes back in feature-05 AC18's order and AC19's numbers, MCQs answered and explained, QnA with model answers (pass, 294a6da); `test/writer-how-to.test.ts:512` AC3: only the extras ordered, in order; none ordered is an empty extras object (pass, 294a6da); `test/writer-how-to.test.ts:523` AC3: four MCQs, an MCQ with no answer or no explanation, or an extra not ordered is refused and asked again (pass, 294a6da); `test/writer-how-to.test.ts:542` AC3: a Hindi chapter's English extras are refused naming the extra; its code is asked marked and comes back unmarked (pass, 294a6da) | yes |
  | AC4 | `test/writer-how-to.test.ts:560` AC4: sectionsOf(how-to-guide) is plan §Type interface's order; Course and case unchanged (pass, 294a6da); `test/writer-how-to.test.ts:566` AC4: a chapter carries its words counted in code; given a target, a far answer is asked again and the nearest valid one is kept (pass, 294a6da); `test/writer-how-to.test.ts:586` AC4: an answer that is not JSON or fails the schema is asked for again with the check's message; 3 bad answers are a typed failure (pass, 294a6da) | yes |
  | AC5 | `test/writer-how-to.test.ts:623` AC5: in strict mode a how-to chapter reaches DeepSeek with only strict keywords, and the answer is still checked against the full schema (pass, 294a6da); `test/writer-how-to.test.ts:650` AC5: in JSON mode the chapter schema rides in the prompt, with no picture place, and the book schema is never changed (pass, 294a6da); `test/writer-how-to.test.ts:668` AC5: outline goes to the outline row, chapters and the back cover to the write row; every call is metered against costRef (pass, 294a6da); `test/writer-how-to.test.ts:684` AC5: the key is in no prompt, log line or error, and the topic reaches the model as data (pass, 294a6da) | yes |

  ```
  pre-review p6-f05-03-write-how-to-book: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-33/p6-f05-03-write-how-to-book
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (294a6da) precedes the first commit that touches src/ (95d10b1)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 20 test file(s) are this card's: test/ai-text-strict-schema.test.ts test/ai-text.test.ts test/book-model.test.ts test/book-schema-copy.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/languages.test.ts test/layout.test.ts test/library-download-local.test.ts test/library.test.ts test/orders-local-make.test.ts test/render.test.ts test/schema-check.test.ts test/validator.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts test/writer-how-to.test.ts test/writer.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  PASS (t) test/ai-text-strict-schema.test.ts
  PASS (t) test/ai-text.test.ts
  PASS (t) test/book-model.test.ts
  PASS (t) test/book-schema-copy.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/languages.test.ts
  PASS (t) test/layout.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/library.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/render.test.ts
  PASS (t) test/schema-check.test.ts
  PASS (t) test/validator.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  PASS (t) test/writer-case.test.ts
  PASS (t) test/writer-how-to.test.ts
  PASS (t) test/writer.test.ts
  REVIEW full (effort high): 280 changed source lines, over 200
  OK pre-review p6-f05-03-write-how-to-book: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: FAIL, 2026-12-30

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/writer/howto-plan.ts:56 (with :47-59) | The plan gives every chapter whole pages and sets its target to fill them exactly to the last line. Page-fit's committed plan does not do this: it keeps half a page per chapter as room for the chapter's partly filled last page (`fit.py` `WordsBook.plan`: `words = (per_ch - opener - extras - 0.5) * wpp`). Each chapter starts a new page, so any overrun at all adds a whole page to that chapter. The plan therefore aims at about N+1 plus one page for every second chapter, not at N+1 (AC2). | **Same book in page-fit:** 120 pages, every extra, 15 chapters. Page-fit planned 4,680 step words and its exact writer rendered **122 pages** (`ac2_renders.csv`). This card plans **5,619** words for the same book, 939 more (≈0.5 page × 15), so it would render about 129, past N+2. **Rounding alone:** at exactly 126 words a page, a chapter given 8 pages with no extras gets round(719×1.26)=906 words, which is 8.0005 pages, so 9. With no extras, N=24 → 28 and N=300 → 339 pages. **Small layout noise:** with each chapter off by ±0.1 page, the mean is 128 pages at N=120 and 320 at N=300, outside N to N+2 in 100% of 2,000 runs. The fit loop (`-08`, `-09`) must then take this off with renders and paid chapter rewrites, on top of the +75% writer bias from plan Risk 2. |
| 2 | High | test/writer-how-to.test.ts:241-247 | The test is named "an English chapter for a Hindi book is refused naming its running text". It only checks that the re-ask contains `/is not in Hindi/`. The English chapter in that test also has English step titles, so it is refused under "step titles" either way. No test fails when the Hindi check on running text is broken (AC1: "the Hindi book's running text is in Devanagari"). | Mutant: I deleted the `'running text'` group from `howToGroups` (checks.ts:188). All 29 tests still pass. In that build, a Hindi chapter with Hindi titles and English achieve, steps, mistakes and check is accepted. The code on the branch does refuse this today (my probe: "the running text is not in Hindi"). The missing guard is the defect, so I rated it High rather than the Critical default. |
| 3 | Medium | test/writer-how-to.test.ts:331, :338-339 | The AC2 page test cannot see a plan that is too short. It rounds each chapter's pages up after a 0.05-page allowance, so a chapter can be up to about 0.95 page short and still count as on target. It also only tries no extras and every extra. | Two mutants survive all 29 tests: `FIVE_PARTS_WORDS = 0` (every target 107 words short) and `hasKey = mcqs` (a book with only QnA plans no answer-key pages). |
| 4 | Medium | src/modules/writer/checks.ts:188 | "What you need" is judged inside the one running-text group, so an English list there is outweighed by the Hindi around it. | My probe: a Hindi chapter whose `needs` is four English lines ("A fifteen millimetre spanner", ...) and the rest Hindi gets `languageProblem` = null. The Hindi book would print an English "What you need" list. |
| 5 | Medium | src/modules/writer/checks.ts:193 | `numberedStep` also flags step titles that start with a quantity. | "10-minute soak", "24-hour cure", "1.5 litres of water" and "3-way valve: open it" are all refused as numbered. Each one costs a paid re-ask, and if all three calls do it the chapter fails as `invalid-answer` with nothing kept. |

Notes:
- Full tier; tests first (294a6da fails all 29 on behaviour); 252 related tests pass; CI run 97 Success. The ENOTEMPTY on 95d10b1 is a Chrome-profile `rmSync` flake outside this card.
- Course and case byte-identical over 4,140 captured requests (only the picture-book `unsupported` text differs).
- Plan sweep: never over K, never null, at least 2 steps a chapter; reaches N+1 only with a 0.01-page allowance (finding 1).
- Retries bounded at 3 and metered; no key leaked; step schema keeps only title, text, figureDescription; diff only in declared modules.
- Mutants: 18 applied, 14 killed, 4 survived (findings 2 and 3).
- Scripts kept for the author: /private/tmp/claude-501/s/911132847170/scratchpad/f0503-scripts
````
- Round 2: PASS, 2026-12-31

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/writer-how-to.test.ts:259-273 (with src/modules/writer/checks.ts:190) | The round 1 High 2 guard test makes achieve, step texts, mistakes and check English all at once. It therefore catches deleting the running-text group, but not a group that judges only some of those parts. | I ran a mutant that drops `...chapter.steps.flatMap((s) => s.text)` from how-to's `'running text'` group, and all 39 tests pass. My probe was a Hindi chapter whose step texts are English and everything else Hindi. At head it is re-asked ("the running text is not in Hindi"). In the mutant build it is accepted after 1 call, so the Hindi book would print English steps. The code at head is correct; only the test's protection is incomplete. |
| 2 | Medium | test/writer-how-to.test.ts:296 | The assertion changed in e7a87f1 compares the steps against the quantities cycled over however many steps the part has. In this test the chapter has 3 steps, so `'3-way valve: open it'`, the only colon case, never reaches `numberedStep`. The test's own list of inputs says it does. | My probe printed the kept part's titles as `['10-minute soak', '24-hour cure', '1.5 litres of water']`. A mutant that adds `\p{Nd}+[^:]*:\s` to the regex passes all 39 tests. That build refuses "3-way valve: open it" and pays for a re-ask each time. |
| 3 | Low | src/modules/writer/checks.ts:198 | `numberedStep` treats a range with spaced dashes as a step number. It also accepts "1- Turn" (no space before the dash). | "5 - 10 minute rest", "1 – 2 minutes rest" and "10 – 15 cm cut" are refused as numbered, costing one paid re-ask each. "1- Turn the bike over" gets through, so the step number would print twice. |

Notes:
- High 1 resolved: 0.5 page of room per chapter and page-fit's 250-word rule; page-fit's 120-page every-extra book recomputes to 15 chapters and 4,674 step words (page-fit 4,680). Sweep of 168,896 plans: every one exactly N+1, room 0.496-0.504. `sim.mts`: 0% over N+2.
- High 2 resolved: deleting how-to's running-text group fails the new test.
- M3-M5 resolved.
- Mutants: 21 run, 17 killed; survivors are findings 1 and 2 and `FEWEST_STEP_WORDS = 200` (no concrete failure).
- The two changed tests are legitimate (over-K fixed 8 > K = 7; quantity test loses only its 4th input, finding 2).
- `pre-review.sh --tests` 20/20 files; writer-how-to 39/39; CI run 52813778139 success on 83b6017.
- Scripts kept: /private/tmp/claude-501/s/911132847170/scratchpad/f0503-r2-scripts
````
- Closure: Passed (round 2 `VERDICT: PASS`, two Mediums, one Low), 2026-12-31. All three filed as one follow-up card, `todo/p6-f05-03-write-how-to-book.m1-step-guards.md`. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, `--tested 83b6017`) as `dc41b31` on the app's master, branch head `83b6017`. coordinator 2026-12-31: narrow merge suite (`npx tsc --noEmit` and `test/writer-how-to.test.ts`, `test/writer.test.ts`, `test/writer-case.test.ts`, `test/book-model.test.ts`, 196 of 196); full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52813778139 (`83b6017`, Success).

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-04-plan-f05-book-types` (plan `plans/feature-05-book-types.md`). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: `modules:` gains `ebook-app/test/writer-how-to.test.ts`, the one test file this card creates (module-map §Files no module owns, ADR 0010 Decision 9; as `p6-f05-01` did with `test/writer-case.test.ts`). A new file: no card in `in-progress/` or `review/` holds it or `ebook-app/test` whole (checked). No existing test file is edited. Owner-delegated 2026-12-30: recommended option.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: pre-review at `7e7cfba`: OK, all checks passed; the card's tests 20 pass, 0 fail; review tier full (effort high).
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: released to review/ (round 1), claimed as 's-Prashants-MacBook-Pro-cf9b085a'. implementation at 7e7cfba; full suite green on run 97
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: released to in-progress/, claimed as 's-Prashants-MacBook-Pro-cf9b085a'. round 1 FAIL: fixing Highs 1-2, folding Mediums 3-5 (coordinator exception)
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: pre-review at `83b6017`: OK, all checks passed; the card's tests 20 pass, 0 fail; review tier full (effort high).
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: released to review/ (round 2), claimed as 's-Prashants-MacBook-Pro-cf9b085a'. round 2: Highs 1-2 fixed, Mediums 3-5 folded; 83b6017, run 103 green
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: released to done/, claimed as 's-Prashants-MacBook-Pro-cf9b085a'. round 2 PASS; 1 follow-up

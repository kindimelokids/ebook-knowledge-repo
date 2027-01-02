---
id: p6-f05-04-lay-out-case-book.m3-chapter-title-overflow-target
title: "Case book chapter titles: a too-long title is refused or rewritten where it is written, not charged to case 1"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/writer/prompts/case.ts, ebook-app/src/modules/writer/checks.ts, ebook-app/src/modules/writer/index.ts, ebook-app/test/writer-case.test.ts, ebook-app/src/modules/render, ebook-app/test/render-case.test.ts]
depends_on: [p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page]
milestone: B
repo: ebook-app
severity: Medium
source: review of p6-f05-04-lay-out-case-book round 2, 2026-12-31 (findings 3)
claimed_by: s-Prashants-MacBook-Pro-865e0122
claimed_at: 2027-01-02T08:01:09+0530
branch: card/p6-f05-04-lay-out-case-book.m3-chapter-title-overflow-target
created: 2026-12-31
review_round: 1
review_lines: 1
---

# p6-f05-04-lay-out-case-book.m3-chapter-title-overflow-target — Case book chapter titles: a too-long title is refused or rewritten where it is written, not charged to case 1

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 2 finding 3 of `p6-f05-04-lay-out-case-book`. The band's overflow mark names the chapter's first case (`{kind: 'case', chapter, case: 0}`),
because `PartRef` has no member for an outline's chapter title, so the run's rewrite path writes case 1 again and never shortens
the title. Depends on `p6-f05-04-lay-out-case-book.f1-case-table-shape`, which holds `prompts/case.ts` and `checks.ts` first and is the split chain's last card. If the
route chosen is a `PartRef` member for the outline (book-model, `src/modules/book-model/types.ts`, not the schema), the card
first widens `modules:` by book-model and `generation` and takes `p6-f05-12-app-on-book-schema-2` (which holds book-model) as a
dependency; the length-limit route needs neither.

## Acceptance criteria

- [x] AC1 — Finding 3 (Medium), verbatim: "| 3 | Medium | book.typ:563 (the band's `<overflow>` mark, `partRef` = the first case's) | The band's mark is bounded but misattributed. PartRef has no chapter-title member, so the run's rewrite path (generation/run.ts `freeVerdict` → `rewrite`) will write case 0 again. That never shortens the title. Each attempt then spends case 0's 2 regenerations and fails, naming "case 1 of chapter 1". It does not loop: REGENERATIONS bounds it, and a later attempt writes a new outline. | Real Typst: the band holds about 91 to 104 English characters (en, 105 characters: overflow neededPt 70.55, boxPt 51.84) and more than 107 Hindi characters with no overflow. So it takes a title over about 100 characters. Acceptable as a known input to p6-f05-09 if it is recorded there. Alternatives are a PartRef for the outline, or a length limit in the outline prompt. Neither is in this card's modules. Follow-up card. |"
  Done when either (a) the case outline prompt sets a length limit on a chapter title that the band holds in its two-line style
  (English and Hindi measured, the limit stated with its evidence), and a writer check refuses a longer one and re-asks the outline,
  with tests that fail on the code as it is; or (b) the outline's chapter title gets its own `PartRef` member, the band's mark
  names it, and the rewrite path rewrites the outline's title, with tests that fail on the code as it is. The card states which
  and why.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f05-04-lay-out-case-book.md` | §Review: the round 2 verdict |
| `ebook-app/src/modules/writer/prompts/case.ts` (`caseOutlinePrompt`), `ebook-app/src/modules/writer/checks.ts` | route (a) |
| `ebook-app/src/modules/render/adapters/typst/book.typ` (`band`), `ebook-app/src/modules/book-model/types.ts` (`PartRef`) | route (b) |
| `board/todo/p6-f05-09-attempt-makes-every-type.md` §Handoff log | the known input recorded there |

## Out of scope

- The running head (`p6-f05-04-lay-out-case-book.m2-running-head-width`).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2027-01-02, 1 item fixed (a test name read "a en").
- Route: (a), owner-delegated 2027-01-02: recommended option (a). Route (b) needs a `PartRef` member in book-model and a rewrite path in
  `generation`, both outside this card (the cover card `bug-case-cover-long-title-spill` stopped on the same ground); (a) stops the
  title where it is written, before any render. `modules:` widened, before work, by `writer/index.ts` (the outline's judge is there).
- The limit: `CASE_CHAPTER_TITLE_MAX = 60` characters, spaces included (code points) (`src/modules/writer/checks.ts:303`), asked for in
  `caseOutlinePrompt` (`prompts/case.ts:54`) and refused by `caseChapterTitleProblem` (`checks.ts:306`), called in `caseOutline`'s judge
  (`index.ts:157`): the refusal names the title and its length, and `ask` asks the outline again (3 tries, then `invalid-answer`).
- Evidence for 60, real Typst 0.15.1 on today's master (measured at 14efb92; layout, render and writer unchanged to e5237c3), the case sample with chapter 1's title cut at each length:
  English long words ("Musculoskeletal, gastroenterological, ...") fits at 87, overflows at 90 (needed 70.55 pt, box 51.84);
  English all capitals ("WOMEN'S MENTAL HEALTH, ...") fits at 69, overflows at 72; English sentence case (the reviewer's) fits at
  105, overflows at 108; a second title-case run fits at 90, overflows at 93. Hindi: three titles fit at 123, 117 and 107 code points,
  the longest tried, with no overflow. 60 leaves 9 characters under the worst realistic English; only a title of runs of "W" overflows
  under 60 (at 48). `test/render-case.test.ts:779` holds the band to the constant itself (imported), English and Hindi widest forms.
- Full suite: CI run https://github.com/kindimelokids/ebook-app/actions/runs/53237004729 Success at `3090ce0` (tsc, npm test, build).
- Mutant: src/modules/writer/checks.ts:309 `>` to `>=`, killed by test/writer-case.test.ts:1058 (60 characters must pass in one call).
- Mutant: src/modules/writer/checks.ts:307 only the first chapter (`outline.chapters.slice(0, 1)`), killed by test/writer-case.test.ts:1074 (the last chapter's title).
- Mutant: src/modules/writer/index.ts:158 `return null` for a long title, killed by test/writer-case.test.ts:1058 and :1074.
- Mutant: src/modules/writer/prompts/case.ts:54 the limit's line dropped, killed by test/writer-case.test.ts:1049.
- Mutant: src/modules/writer/checks.ts:303 the limit raised to 75, killed by test/render-case.test.ts:779 (English: the long-word title overflows the band) and the writer tests.
- Residual: the band's overflow mark still names case 1 of the chapter (`PartRef` unchanged); with the limit a kept title does not reach it,
  so a mark against the band's box now means a layout change, not a long title. The book title and case titles are not limited here.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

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
<!-- self-review: end -->

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-04-lay-out-case-book.m3-chapter-title-overflow-target at `3090ce0` (base `e5237c3`), 2027-01-02: OK, all checks passed. Review tier: full (effort xhigh): money or deletion: the title.
  The card's tests (`pre-review.sh --tests`): 41 file(s), 41 pass, 0 fail: `test/book-schema-2.test.ts` pass, `test/generation-case-key.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation-types.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/layout-case.test.ts` pass, `test/library-being-made.test.ts` pass, `test/library-book-page.test.ts` pass, `test/library-download-local.test.ts` pass, `test/library-link.test.ts` pass, `test/library-list.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-order-words.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/render-case.test.ts` pass, `test/render-how-to.test.ts` pass, `test/render-picture.test.ts` pass, `test/render.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass, `test/writer-how-to.test.ts` pass, `test/writer-language.test.ts` pass, `test/writer-picture.test.ts` pass, `test/writer.test.ts` pass, `tests/f05-types/how-to-bias.test.ts` pass, `tests/f05-types/how-to-fit.test.ts` pass, `tests/f05-types/pictures.test.ts` pass, `tests/f05-types/whole-page-fit.test.ts` pass, `tests/f08-download/address.test.ts` pass, `tests/f08-download/invariants.test.ts` pass, `tests/f08-download/link.test.ts` pass, `tests/f08-download/who.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/render-case.test.ts:779` real engine, m3 AC1: ${lang === 'en' ? 'an English' : 'a Hindi'} chapter title at the writer's limit (${CASE_CHAPTER_TITLE_MAX} characters) in its widest forms fits the band: no overflow, the same pages (pass, 3090ce0); `test/writer-case.test.ts:1049` m3 AC1: the case outline prompt limits each chapter title to 60 characters, spaces included, in English and Hindi (pass, d607450); `test/writer-case.test.ts:1058` m3 AC1: a chapter title of 60 characters is kept in one call; one of 61 is refused naming it and its length, and the outline asked again (pass, d607450); `test/writer-case.test.ts:1074` m3 AC1: every chapter title is judged, not only the first; an outline whose title is never shortened is not kept (pass, d607450) | yes |

  ```
  pre-review p6-f05-04-lay-out-case-book.m3-chapter-title-overflow-target: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-29/p6-f05-04-lay-out-case-book.m3-chapter-title-overflow-target
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (d607450) precedes the first commit that touches src/ (3090ce0)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  WARN (m) the card changes code (src/ or factory/scripts/) and its Pre-flight lists no mutant: break your own code, then list each as '- Mutant: <file:line> <change>, killed by <test>' (factory/standards/review-lessons.md, Self-run mutants)
  TESTS (t) 41 test file(s) are this card's: test/book-schema-2.test.ts test/generation-case-key.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation-types.test.ts test/generation.test.ts test/instrumentation.test.ts test/layout-case.test.ts test/library-being-made.test.ts test/library-book-page.test.ts test/library-download-local.test.ts test/library-link.test.ts test/library-list.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-order-words.test.ts test/orders-topic-refusal.test.ts test/render-case.test.ts test/render-how-to.test.ts test/render-picture.test.ts test/render.test.ts test/start-up-database.test.ts test/tsx-modules.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts test/writer-how-to.test.ts test/writer-language.test.ts test/writer-picture.test.ts test/writer.test.ts tests/f05-types/how-to-bias.test.ts tests/f05-types/how-to-fit.test.ts tests/f05-types/pictures.test.ts tests/f05-types/whole-page-fit.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts
  PASS (t) test/book-schema-2.test.ts
  PASS (t) test/generation-case-key.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation-types.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/layout-case.test.ts
  PASS (t) test/library-being-made.test.ts
  PASS (t) test/library-book-page.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/library-link.test.ts
  PASS (t) test/library-list.test.ts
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
  PASS (t) test/writer-how-to.test.ts
  PASS (t) test/writer-language.test.ts
  PASS (t) test/writer-picture.test.ts
  PASS (t) test/writer.test.ts
  PASS (t) tests/f05-types/how-to-bias.test.ts
  PASS (t) tests/f05-types/how-to-fit.test.ts
  PASS (t) tests/f05-types/pictures.test.ts
  PASS (t) tests/f05-types/whole-page-fit.test.ts
  PASS (t) tests/f08-download/address.test.ts
  PASS (t) tests/f08-download/invariants.test.ts
  PASS (t) tests/f08-download/link.test.ts
  PASS (t) tests/f08-download/who.test.ts
  REVIEW full (effort xhigh): money or deletion: the title
  OK pre-review p6-f05-04-lay-out-case-book.m3-chapter-title-overflow-target: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | src/modules/writer/checks.ts:309 | A mutant survives: counting `title.length` (UTF-16 units) instead of `[...title].length` (code points) leaves all 69 writer-case tests green. No test has a character outside the BMP. | None found for real input. Devanagari and Latin are both in the BMP, so the two counts agree on every realistic title. No failure scenario identified. |

Notes:
- Reviewed at medium; diff 14efb92..3090ce0; base not stale against e5237c3.
- writer-case 69/69; writer 116/116; generation-case-key 10 pass / 4 skipped; render-case 2 pass / 21 real-Typst skipped.
- AC1 met; tests failed first (d607450 before 3090ce0). Measured evidence is the author's; render-case.test.ts:779 is skipped without Typst and likely never runs in CI.
- Hindi is not refused more often than English; retry cost bounded at 3 calls per outline.
- Own mutants: 5 of 6 killed; the UTF-16 one survived (finding 1).
````

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: filed from `p6-f05-04-lay-out-case-book` round 2 finding(s) 3 (rule 6, code card; coordinator's instruction).
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: route (a), owner-delegated 2027-01-02: recommended option (a). Why: route (b) needs a `PartRef` member in book-model plus `generation`'s rewrite path, two modules outside the card, held by `p6-f05-12-app-on-book-schema-2`'s line of work (the cover card `bug-case-cover-long-title-spill` stopped on the same ground); (a) stays in the writer and stops the long title before any render. `modules:` widened, before work started, by `ebook-app/src/modules/writer/index.ts`: the case outline's judge (`caseOutline`'s `ask` callback) lives there, not in `checks.ts`, so the check in `checks.ts` needs one call there (claim-protocol.md §Exit codes, row 0: widen before work starts). No card in `in-progress/` or `review/` holds the writer.
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: pre-review at `3090ce0`: OK, all checks passed; the card's tests 41 pass, 0 fail; review tier full (effort xhigh).
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 1). 
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: round 1 PASS recorded. L1 folded (coordinator exception to rule 6, 2027-01-02) at app `aeb65ba`: `test/writer-case.test.ts` "m3 round 1 L1" keeps a title of 59 letters and an emoji (60 code points, 61 UTF-16 units) in one call and refuses 61 code points; the `title.length` mutant at `checks.ts:309` fails it (70 pass on the code, 69 pass, 1 fail on the mutant). Branch merged with origin/master at `fb0ccd5`.
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: closure: round 1 PASS (`VERDICT: PASS`), L1 folded. Merged into app master at `59db939` by `merge-card.sh` (suite `test/writer-case.test.ts`, 70 pass). coordinator 2027-01-02: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/53241493997 (the merge commit; the branch head `fb0ccd5`: run 53240234007).
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: released to done/. round 1 PASS; L1 folded

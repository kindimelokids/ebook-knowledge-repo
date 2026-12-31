---
id: p6-f05-06-lay-out-how-to-book
title: "Lay out a how-to / guide in its theme on 6×9 in, its steps' optional pictures closing up when unfilled, English or Hindi"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/layout, ebook-app/src/modules/render, ebook-app/src/modules/languages/catalogue/f05, ebook-app/test/layout-how-to.test.ts, ebook-app/test/render-how-to.test.ts, ebook-app/test/helpers/how-to-book.ts, ebook-app/test/helpers/pdf-runs.ts, ebook-app/test/layout-case.test.ts]
depends_on: [p6-f05-03-write-how-to-book, p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page, p6-languages-catalogue-per-feature, p6-f05-02-shared-front-pages.m1-theme-contract, p6-f05-02-shared-front-pages.m2-render-styles-checked]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2026-12-31T08:40:53+0530
branch: card/p6-f05-06-lay-out-how-to-book
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f05-06-lay-out-how-to-book — Lay out a how-to / guide in its theme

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

`layout.compose(content, 'screen')` and `render(content, 'screen')` make a how-to / guide's screen PDF in the approved
how-to theme (2026-12-24) on 6×9 in: each chapter's title and its five parts under their headings, numbered steps
with an optional picture and caption that closes up when unfilled, the chapter's extras, the answer key and the front
pages of `p6-f05-02`, in English or Hindi. The part headings and fixed words go into `languages`.

## Why these dependencies

`p6-f05-03` (`sectionsOf('how-to-guide')`, valid how-to content). `p6-f05-04` is the card before this one on `layout`,
`render` and `languages`.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `languages` is now `catalogue/f05`. Where a sentence above says `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f05-03-write-how-to-book` (no shared entry: the need above); `p6-f05-04-lay-out-case-book` (`languages/catalogue/f05`, `layout`, `render`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

`p6-f05-02-shared-front-pages.m2-render-styles-checked` (`layout`: `types.ts`, `front-matter.ts`): it makes a theme that lacks a style `render` reads, or a body that asks for a place its theme lacks, fail tsc or a layout test before this card adds its theme (owner-delegated 2026-12-30: recommended option).

## Acceptance criteria

- [ ] AC1 — Given valid how-to content in English and in Hindi, when it is composed and rendered, then its pages come in
  feature-05 AC1's order, the disclaimer page when the content holds one, in the theme's heading and body styles (AC8;
  the theme drew none);
  each chapter starts on a new page with its title, then what you will achieve, what you need,
  the numbered steps, common mistakes and how to check it worked, each under its heading, then its extras in AC18's
  order (AC14); the answer key groups answers under each chapter's title (AC20); the page is 6×9 in (AC24), no page is
  blank (AC2).
- [ ] AC2 — Given the part headings and fixed words, then they come from `languages` in the book's language (English and
  Hindi added by this card); a key with no wording for the book's language fails naming the key, with no fallback.
- [ ] AC3 — Given a step whose figure is null, when it is laid out, then no gap is left and the text closes up on that
  page and every page after it (AC22); given a filled step figure, it carries its caption in the book's language
  (AC23, D7); `imagePlaces('how-to-guide', 'screen')` lists `cover` and `step-figure` with their pixel sizes at 300 ppi
  (plan §Type interface).
- [ ] AC4 — Given the how-to theme, then every text style of 24 pt or below resolves to 100% black ink (owner G8,
  2026-12-29; feature-05 D12), each colour with an RGB and a CMYK value; two how-to books in the same language compose
  with identical style values, the theme's tokens (AC9, N5).
- [ ] AC5 — Given an English and a Hindi book, then the `RenderInput` carries the book's language and direction at book
  level (as `p6-f03-04` AC2), Hindi is set in the faces `indian-languages/tokens.md` §Hindi names, applied to the how-to
  theme's font tokens, and the PDF embeds the heading face at the theme's weight (`known-issues-renderer-bench.md`
  finding 2); the same content rendered twice gives the same page count.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/board/done/p6-f04-02-disclaimer-page-drawn.md` §Acceptance criteria | the Course disclaimer page this type's matches (AC1) |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Phase table, §Type interface, §Risks rows 1, 10 | shapes; G8's reading |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §A. Parts and page order, every type, §D. How-to / guide, §F. Extras and the answer key, §G. Image places, §H. Page size and print files | the how-to template |
| `projects/ebook-generator/adr/0003-render-engine.md` §Decision (2, 3, 5, 6) | `RenderInput`, fonts, language |
| `projects/ebook-generator/adr/0005-image-ai.md` §What a placeholder picture is (row Size) | frame sizes at 300 ppi |
| `projects/ebook-generator/design/book-themes/how-to-guide/tokens.md` | the how-to theme |
| `projects/ebook-generator/design/book-themes/how-to-guide/style-spec.md` | page frame, chapter pages, front and back matter |
| `projects/ebook-generator/design/book-themes/indian-languages/tokens.md` §Hindi: what changes | the Hindi faces |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `layout`, `render`, `languages`) | interfaces |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0003 round 1, findings 2-7 (and round 2) | by the rule (`render`, `layout`) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §p4-12-architecture-gate round 1, findings 2-9; §p4-12-architecture-gate round 2, findings 1-2 | by the rule (G8; `layout`) |
| `projects/ebook-generator/prototypes/renderer-bench/known-issues-renderer-bench.md` whole | by the rule (`render`); AC5 |
| `projects/ebook-generator/prototypes/print-files/known-issues-print-files.md` whole | by the rule (header: the renderer); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (header: `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 2, findings 11-15 | by the rule (tagged `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10 | by the rule (tagged `layout`, `render`); not fixed by the plan |

Known-issues lists by the rule for `layout`, `render`, `languages` (re-run 2026-12-29): the seven above.

## Out of scope

- Writing the how-to → `p6-f05-03`. Its fit loop and pictures → `p6-f05-09`. Print interior, wrap cover, EPUB → feature
  08's later slice.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 2 items fixed (`book()` gave the theme a sixth key, `howTo`, which render.test's `p4-render-speed-theme-dict` AC3 forbids: the how-to's lengths now ride on its page; a chapter title's bookmark was empty, as its heading held only a `layout`: a balanced title now carries its text in its heading, asserted in render-how-to.test.ts).
- Full suite: GitHub Actions (tsc, `npm test`, build) on the branch head `26b96de`: Success, https://github.com/kindimelokids/ebook-app/actions/runs/52896910027. Locally: `npx tsc --noEmit` clean; layout, layout-case, layout-how-to, render, render-case, render-how-to, languages, languages-catalogue 205/205 with the real Typst 0.15.1, 0 skipped. `pre-review.sh --write` ran with `--runner` set to the app's default runner plus the real engine's env, except for `test/generation*.test.ts`, run without it so generation's fit matrix does not run (start brief).
- The real-engine tests need Typst 0.15.1 and the fonts: `RENDER_TYPST_PATH`, `RENDER_FONT_DIR` (Avenir Next.ttc, Charter.ttc, Kohinoor.ttc, Devanagari Sangam MN.ttc, Georgia). The English sample renders to the approved sample's 25 pages, chapters on pages 5, 11 and 17, the key on 23; compared page by page with `design/book-themes/how-to-guide/sample-screen.pdf` (rendered side by side): the cover, title page, contents, chapter pages, extras, key and back cover match in arrangement, sizes and colours.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-06-lay-out-how-to-book at `26b96de` (base `1bdfbe1`), 2026-12-31: OK, all checks passed. Review tier: full (effort high): 815 changed source lines, over 200.
  The card's tests (`pre-review.sh --tests`): 32 file(s), 32 pass, 0 fail: `test/accounts.test.ts` pass, `test/conditionals.test.ts` pass, `test/content-policy-disclaimer.test.ts` pass, `test/content-policy-refused-topics.test.ts` pass, `test/content-policy.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/languages-catalogue.test.ts` pass, `test/languages.test.ts` pass, `test/layout-case.test.ts` pass, `test/layout-how-to.test.ts` pass, `test/layout.test.ts` pass, `test/library-download-local.test.ts` pass, `test/order-form-app.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-form.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/render-case.test.ts` pass, `test/render-how-to.test.ts` pass, `test/render.test.ts` pass, `test/rendered-words.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/layout-how-to.test.ts:46` AC1: the parts come in feature-05 AC1 order, the disclaimer page when the content holds one, in English and in Hindi (pass, 1acb486); `test/layout-how-to.test.ts:58` AC1: the disclaimer page carries the content's wording, in the how-to theme's heading and body styles (pass, 1acb486); `test/layout-how-to.test.ts:73` AC1: each chapter is its title, then the five parts in AC14's order under their headings, then its extras in AC18's order (pass, 1acb486); `test/layout-how-to.test.ts:99` AC1: the extras are headed by the template's words, only those ordered; no answer is printed with its question (pass, 1acb486); `test/layout-how-to.test.ts:114` AC1: the answer key groups each chapter's answers under its title, the quiz letters and the model answers under their headings (pass, 1acb486); `test/layout-how-to.test.ts:131` AC1: the contents list every chapter with its number and the answer key, each pointing at a part that is there; no extras rows (pass, 1acb486); `test/layout-how-to.test.ts:147` AC1: the page is 6 x 9 in; odd pages' running head names the chapter, or the answer key, even pages' the book (pass, 1acb486); `test/render-how-to.test.ts:67` real engine, AC1, AC2: the English how-to is the approved sample's 25 pages, each chapter from a new page, its parts and extras in order, the key, the back cover (pass, 1acb486); `test/render-how-to.test.ts:116` real engine, AC1: with the disclaimer page it is its own page after the copyright page, in the theme's styles; the rest moves a page on (pass, 1acb486); `test/render-how-to.test.ts:190` real engine, AC1, AC5: the Hindi how-to: Hindi faces, /Lang hi, each chapter from a new page, no overflow; English embeds Avenir Next Heavy; twice, the same pages (pass, 1acb486) | yes |
  | AC2 | `test/layout-how-to.test.ts:156` AC2: the part headings and fixed words come from languages in the book's language; the English are the approved sample's (pass, 1acb486); `test/layout-how-to.test.ts:169` AC2: a key with no wording for the book's language fails naming the key; it never falls back to another language (pass, 1acb486); `test/render-how-to.test.ts:67` real engine, AC1, AC2: the English how-to is the approved sample's 25 pages, each chapter from a new page, its parts and extras in order, the key, the back cover (pass, 1acb486) | yes |
  | AC3 | `test/layout-how-to.test.ts:175` AC3: a step whose figure is null has none: no frame, no caption; a filled one carries its caption in the book's language (pass, 1acb486); `test/layout-how-to.test.ts:196` AC3: imagePlaces lists the how-to template's cover and step figure with their pixel sizes at 300 ppi (pass, 1acb486); `test/layout-how-to.test.ts:205` AC3: each step picture is in its place at the place's size; given, its bytes are carried; not made yet, it is an empty frame (pass, 1acb486); `test/render-how-to.test.ts:131` real engine, AC3: a step with no picture leaves no gap: the next step moves up by the frame, and nothing after it moves down (pass, 1acb486); `test/render-how-to.test.ts:159` real engine, AC3, AC23: a filled step picture is drawn in its frame with its caption beside it in the book's language; given or not, the same pages (pass, 1acb486) | yes |
  | AC4 | `test/layout-how-to.test.ts:218` AC4: every text style of 24 pt or below is 100% black ink, or reversed out of a cover's ground; each colour has an RGB and a CMYK value (pass, 1acb486); `test/layout-how-to.test.ts:237` AC4: the how-to theme's values are its tokens': teal, orange, Avenir Next and Charter, none of the other themes' colours (pass, 1acb486); `test/layout-how-to.test.ts:255` AC4: two how-to books in the same language compose with identical style values: the theme's tokens (pass, 1acb486) | yes |
  | AC5 | `test/layout-how-to.test.ts:262` AC5: the RenderInput carries the book's language and direction at book level and on every run (pass, 1acb486); `test/layout-how-to.test.ts:272` AC5: Hindi is set in the faces the Indian-language tokens name, before the how-to theme's two faces; English in those two (pass, 1acb486); `test/render-how-to.test.ts:190` real engine, AC1, AC5: the Hindi how-to: Hindi faces, /Lang hi, each chapter from a new page, no overflow; English embeds Avenir Next Heavy; twice, the same pages (pass, 1acb486) | yes |

  ```
  pre-review p6-f05-06-lay-out-how-to-book: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-31/p6-f05-06-lay-out-how-to-book
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (1acb486) precedes the first commit that touches src/ (178c20e)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 32 test file(s) are this card's: test/accounts.test.ts test/conditionals.test.ts test/content-policy-disclaimer.test.ts test/content-policy-refused-topics.test.ts test/content-policy.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/languages-catalogue.test.ts test/languages.test.ts test/layout-case.test.ts test/layout-how-to.test.ts test/layout.test.ts test/library-download-local.test.ts test/order-form-app.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-form.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-topic-refusal.test.ts test/render-case.test.ts test/render-how-to.test.ts test/render.test.ts test/rendered-words.test.ts test/start-up-database.test.ts test/tsx-modules.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f02-pay/billing-events.test.ts tests/f02-pay/billing-invariants.test.ts tests/f02-pay/billing-pay.test.ts tests/f02-pay/jobs.test.ts tests/f02-pay/orders-pay.test.ts tests/f02-pay/worker-kill.test.ts tests/f03-generation/startup.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts tests/f09-refund/alerts.test.ts tests/f09-refund/answers.test.ts tests/f09-refund/capture-nudge-past-mark.test.ts tests/f09-refund/capture-nudge.test.ts tests/f09-refund/close-race.test.ts tests/f09-refund/decide.test.ts tests/f09-refund/invariants.test.ts tests/f09-refund/issue.test.ts tests/f09-refund/owner.test.ts tests/f09-refund/startup.test.ts tests/f09-refund/sweep-and-stop.test.ts
  PASS (t) test/accounts.test.ts
  PASS (t) test/conditionals.test.ts
  PASS (t) test/content-policy-disclaimer.test.ts
  PASS (t) test/content-policy-refused-topics.test.ts
  PASS (t) test/content-policy.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/languages-catalogue.test.ts
  PASS (t) test/languages.test.ts
  PASS (t) test/layout-case.test.ts
  PASS (t) test/layout-how-to.test.ts
  PASS (t) test/layout.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/order-form-app.test.ts
  PASS (t) test/orders-draft.test.ts
  PASS (t) test/orders-form-complete.test.ts
  PASS (t) test/orders-form.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/render-case.test.ts
  PASS (t) test/render-how-to.test.ts
  PASS (t) test/render.test.ts
  PASS (t) test/rendered-words.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/worker-concurrency.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  PASS (t) test/writer-case.test.ts
  REVIEW full (effort high): 815 changed source lines, over 200
  OK pre-review p6-f05-06-lay-out-how-to-book: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: PASS, 2026-12-31

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | ebook-app/src/modules/layout/themes/how-to.ts:208 | Every `caps` style gets `trackingEm: 0.08`, Hindi included. That covers `partHeading`, `runningHead`, `answerKeyLabel`, the title-page author and the cover authors. Letter-spacing Devanagari breaks the headline (shirorekha). `case.ts:176` already does the same on master. | In the Hindi sample on page 5, looked at 10x, the heading "आप क्या कर पाएँगे" has gaps in the headline inside "कर" and "पाएँगे". There is no approved Hindi how-to sample to grade it against (deviation 4), so this is Medium. |
| 2 | Medium | ebook-app/src/modules/layout/templates/how-to.ts:82-91 | Schema 2.0 `HowToBody` steps carry `workedExamples`. The validator requires them on a step that teaches a formula (feature-05-practice AC36). The template drops them without a word: this is deviation 2. No card draws worked examples for any type; the Course book drops them too. AC36 is not in this card's criteria or Files to load. | A how-to with a formula step that passes validation prints without its "Worked example". |
| 3 | Medium | ebook-app/src/modules/render/adapters/typst/book.typ:958-966 | The chapter band has no two-line limit and no overflow mark. The style-spec says the band title is at most two lines, and the case band marks its overflow. Here the band simply grows. | A 74-character chapter title made a 6-line band, and `overflows` came back `[]`. The fit loop (`p6-f05-09`) and feature-07 AC30's warning get no signal. |
| 4 | Low | ebook-app/src/modules/render/adapters/typst/book.typ:968-977 | The "what you will achieve" box is given a fixed height, measured before layout. When it runs past a page, its last line falls outside the tinted box. A long "what you need" list leaves empty tinted boxes across 3 pages. | Only with about 400 words, far beyond the fit rule's 30. Nothing is clipped or lost. |
| 5 | Low | ebook-app/test/render-how-to.test.ts:107 | No test checks how the how-to's back cover is arranged. | Mutant M8 survived: drawing the how-to with the shared `back-cover` instead of `howto-back-cover` passes every how-to test. |
| 6 | Low | card `modules:` (knowledge commit b3de707b) | The claim protocol's exit 0 row says to widen `modules:` before work starts. It was widened at 09:07, after the tests (08:55) and the implementation (09:06). It is legitimate in substance: these are the card's own test files plus the 2-line `layout-case.test.ts` change, no card in progress or review declares them, and pre-review check (a) passes. | No overlap happened. It is a process-order note only. |
| 7 | Low | ebook-app/src/modules/languages/catalogue/f05/hi.ts (`howto.note.checklist`) | "जो-जो आप अब कर सकते हैं, उस पर निशान लगाएँ।" pairs the plural "जो-जो" with the singular "उस पर". | It reads slightly off; "उन पर" is the natural form. The other 10 Hindi words read naturally. |

Notes:
- Real Typst 0.15.1: layout-how-to, render-how-to, layout, layout-case, render, render-case, languages, languages-catalogue 205/205, 0 skipped. Merged onto 7b9ad5b: tsc clean, 63/63.
- English sample: 25 pages, chapters 5/11/17, key 23, back cover 25, matching sample-screen.pdf apart from the running head ~3 pt lower.
- Course and case PDFs (en, hi) sha256-identical between 612e258 and 26b96de.
- Missing pictures: no frame or caption; space closes up.
- Hindi: 18 pages, Hindi faces, captions upright, no overflow.
- Long step flows over pages, nothing clipped.
- Mutants: 11 of 12 killed; M8 (back cover) survived.
- Deviations 1, 3, 4, 5, 6 accepted; 2 is finding 2.
````

- Round 1 findings, by the coordinator's instruction of 2026-12-31 (a coordinator exception to rule 6: Mediums and Lows folded on a
  code card): Medium 1 (the how-to half), Medium 3, Low 5 and Low 7 folded test-first (app `528772d` tests, `cdcfcd9` fix):
  a Devanagari book's caps styles carry no `trackingEm`; the band's title is held to two lines of its style, clipped and reported
  as `{kind: 'howto-chapter', chapter}` (render accepts the mark); the back cover's arrangement is asserted (mutant M8 now fails
  AC1's real-engine test); the Hindi checklist note says "उन पर". Medium 2 filed as
  `p6-f05-06-lay-out-how-to-book.m1-worked-examples-drawn`; Low 4 as `p6-f05-06-lay-out-how-to-book.m3-achieve-box-long-list`;
  Medium 1's case half (`case.ts:176`) is already `p6-f05-04-lay-out-case-book.m1-hindi-caps-and-font-check` AC1, so a handoff
  line there, no new card. Low 6: no action, a process-order note (`modules:` widened after the work, no overlap).

- Closure: Passed (round 1 `VERDICT: PASS`; Medium 1's how-to half, Medium 3, Lows 5 and 7 folded; Medium 2 and Low 4 filed), 2026-12-31. Merged by `merge-card.sh` as `d145163` on the app's master (coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52906329762, the merge commit's; the branch head `f63e57d` passed run https://github.com/kindimelokids/ebook-app/actions/runs/52904899695; the narrow suite was `test/layout-how-to.test.ts`, 25 of 25).

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-04-plan-f05-book-types` (plan `plans/feature-05-book-types.md`). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `languages` → `catalogue/f05`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: `depends_on` += `p6-f05-02-shared-front-pages.m1-theme-contract`. Why: that card makes `Theme` ask only for the shared front matter's places and styles, so this type's own places and styles go in its own theme without editing `front-matter.ts` (`p6-f05-02` round 1, Medium 1). Owner-delegated 2026-12-30: recommended option. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: `depends_on` += `p6-f05-02-shared-front-pages.m2-render-styles-checked`. Why: that card makes tsc or a layout test fail when a type's theme lacks a style `render` reads for a part kind the type uses (`folio`, the chapter-kind styles), and tsc fail when a body asks for a place its theme lacks, so this type's theme gaps show without Typst (`p6-f05-02-shared-front-pages.m1-theme-contract` round 1, Medium 1 and Low 2). Owner-delegated 2026-12-30: recommended option. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0 (coordinator exception to rule 6, 2026-12-30): a `chapter` part's theme must carry `contentsSection`, `calloutLabel`, `calloutText` (`KIND_STYLES`, front-matter.ts:68-83), even without extras; see p6-f05-02.m2 round 1 Low 1.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75 (implementer): `modules:` widened by the card's test files, as `p6-f05-04` did (claim-protocol.md exit 0 row): four new (`test/layout-how-to.test.ts`, `test/render-how-to.test.ts`, `test/helpers/how-to-book.ts`, `test/helpers/pdf-runs.ts`) and `test/layout-case.test.ts`, whose "refuses a type it does not lay out yet" test named the how-to and now names the picture book (2 lines). No card in flight declares any of them (two `todo/` case fix cards declare `layout-case.test.ts`, and `layout`/`render` too).
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: pre-review at `26b96de`: OK, all checks passed; the card's tests 32 pass, 0 fail; review tier full (effort high).
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75 (implementer): released to review at app `26b96de` (branch `card/p6-f05-06-lay-out-how-to-book`, CI Success run 52896910027). Deviations and residuals for the reviewer: (1) the copyright page is the shared one every type has (`©` line, title), not the sample's (title, subtitle, "All rights reserved", rights line), as the case book kept it (feature-05 §A: the front pages are shared). (2) A step's `workedExamples` are not drawn: the how-to's sample draws none, nor does the Course book. (3) The answer key's `note` is composed (shared `answerKeyOf`) but the how-to draws its two headings (`howto.answerKey.mcqs`, `.qna`) in its place, as the sample does. (4) Hindi has no approved how-to sample (plan Risk 10): its faces are the Indian-language tokens', italic off, caps not transformed; the Hindi wording of the how-to's fixed words is this card's translation. (5) `layout-case.test.ts`'s "still refuses" test now names the picture book (the how-to is laid out). (6) Small vertical offsets on the cover and title page versus the Chrome-made sample (font line metrics), within a few points.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 1), claimed as 's-Prashants-MacBook-Pro-54179e75'. app 26b96de, CI Success run 52896910027, tier full (high)
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: round 1 folded at app `528772d` (tests) and `cdcfcd9`; real Typst 0.15.1: layout-how-to + render-how-to 28/28, layout, layout-case, render, render-case, languages, languages-catalogue 180/180, 0 skipped. Merged as `d145163` (merge CI run 52906329762). The first merge-card attempt stopped before merging (master had moved; nothing done); the second merged. Low 6 recorded, no action.
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: released to done/. round 1 PASS; findings folded; follow-ups filed
- 2026-12-31 coordinator: post-PASS folds (528772d, cdcfcd9) got a scoped check by a separate reviewer, which PASSED with no Critical or High. Case, course and how-to PDFs (en and hi) are sha256-identical before and after cdcfcd9 under real Typst 0.15.1. One Low, no action: `held` is a how-to-only helper in the shared book.typ.

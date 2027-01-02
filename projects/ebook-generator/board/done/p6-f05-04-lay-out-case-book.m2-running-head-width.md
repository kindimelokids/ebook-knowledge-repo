---
id: p6-f05-04-lay-out-case-book.m2-running-head-width
title: "Case book running heads: a width rule for each side, and an overflow mark when a head cannot fit one line"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/render, ebook-app/src/modules/layout, ebook-app/test/render-case.test.ts, ebook-app/test/layout-case.test.ts]
depends_on: [p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page]
milestone: B
repo: ebook-app
severity: Medium
source: review of p6-f05-04-lay-out-case-book round 2, 2026-12-31 (findings 2)
claimed_by: s-Prashants-MacBook-Pro-865e0122
claimed_at: 2027-01-02T03:54:49+0530
branch: card/p6-f05-04-lay-out-case-book.m2-running-head-width
created: 2026-12-31
review_round: 1
review_lines: 1
---

# p6-f05-04-lay-out-case-book.m2-running-head-width — Case book running heads: a width rule for each side, and an overflow mark when a head cannot fit one line

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 2 finding 2 of `p6-f05-04-lay-out-case-book`. Depends on `p6-f05-04-lay-out-case-book.f1-case-table-shape`, the last card of the split chain, so it starts from the merged case layout.

## Acceptance criteria

- [x] AC1 — Finding 2 (Medium), verbatim: "| 2 | Medium | book.typ:168-172 (`part-page` header, `left`/`right` grid) | The case book's running head gives each side half the width and has no overflow mark. It wraps much sooner than the card says. The Pre-flight residual says it happens "with the 180-character title only". | Real Typst: a 61-character English chapter title fits on one line. At 62 characters and more ("…in adults, including asthma,") the right running head takes two lines and climbs above the head line, to about 0.28 in from the top edge (style-spec: 0.42 in). The band holds about 91 to 104 characters, so every title between those lengths passes with no overflow and a broken head on every page of its chapter. Hindi behaves the same. A book title longer than about 60 characters on the left side does the same, and is not covered at all. Nothing is cut. Follow-up card. |"
  Done when each side of a case book's running head has a width rule (a share of the head line, or the other side's measured
  width) and a head that cannot fit its side on one line is shortened by a stated rule (an ellipsis, or a smaller size) so it
  stays on the head line, 0.42 in from the top edge on screen; and any head still shortened writes an overflow mark that `render`
  returns, or the card states with evidence why a shortened head is not an overflow. Tests under real Typst: a 62- and a
  104-character English chapter title and a Hindi one, and a book title of 70 characters on the left, each drawn on one line inside
  the head area, each failing on the code as it is.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f05-04-lay-out-case-book.md` | §Review: the round 2 verdict |
| `ebook-app/src/modules/render/adapters/typst/book.typ` (`part-page`, the `left`/`right` header) | the head |
| `projects/ebook-generator/design/book-themes/reference-case-book/style-spec.md` §Running heads | where the head sits |

## Out of scope

- The band's title and its overflow attribution (`p6-f05-04-lay-out-case-book.m3-chapter-title-overflow-target`).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2027-01-02, 2 items fixed (a column width made by subtraction lost a rounding step and shortened "Answer key"; the 62-character title of the first draft fitted half the line, so it did not fail on the old code and was replaced).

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
  Notes: 3: no TS interface changed (render's `Rendered`, layout's `RunningHead` unchanged); the only todo card naming this one is `.m3` (out of scope there). 4: every figure below measured today on app `a626759` (base origin/master 86be701). 6: the head style has no tracking; the Hindi heads were read in the PDF (Kohinoor Devanagari, the ellipsis in the same face). 8: the `part-page` comment updated; style-spec §Running heads says nothing of width, no other text states the old rule. 11: no external source cited.
- Mutant: src/modules/render/adapters/typst/book.typ:164 widths always `(room / 2, room / 2)`, killed by test/render-case.test.ts:641, :670, :702, :713
- Mutant: book.typ:164 the `end-w <= room / 2` branch dropped, killed by test/render-case.test.ts:670
- Mutant: book.typ:164 both-wide branch gives the left its own width, killed by test/render-case.test.ts:685, :713
- Mutant: book.typ:152 `return run` before the fit check (never shortened), killed by test/render-case.test.ts:685, :702, :713
- Mutant: book.typ:153 the trim of a trailing comma or stop dropped, killed by test/render-case.test.ts:685
- Mutant: book.typ:154 no word step (letters only), killed by test/render-case.test.ts:685, :713
- Mutant: book.typ:153 `.rev()` dropped (the fewest words first), killed by test/render-case.test.ts:685, :702, :713
- Mutant: book.typ:151 `<=` made `<`, killed by test/render-case.test.ts:641, :670, :713
- Mutant: book.typ:166 the two sides' widths swapped, killed by test/render-case.test.ts:641, :656, :670, :702, :713
- Mutant: book.typ:155 `run.text.clusters()` made `run.text.codepoints()` (the reviewer's survivor), killed by test/render-case.test.ts:713 (its head ended "संक्ष…", not a whole cluster).
- Survived: none. Not mutated: the 9 pt gutter (`step(theme, 2)`, unchanged from before this card).
<!-- self-review: end -->

- Why a shortened head is not an overflow (the AC's second branch): (1) the words are drawn whole where the head repeats them from: the chapter title on its bar and bands (two lines, up to about 91-104 characters; longer is marked by the band, m4's test), the contents and the bookmarks; the book title on the cover, the title page and the copyright page; the ellipsis shows the reader the head is abridged, nothing is clipped. (2) `PartRef` (src/modules/book-model/types.ts:56-61, outside this card) has no member for a chapter title or the book title, so a mark would have to name case 0, whose rewrite cannot shorten the title (round 2 finding 3, `.m3`): a 62-character title would spend case 0's regenerations and fail the attempt for a title the page shows whole. If `.m3` takes route (b), a head mark could name its new member.
- Residual: a 70-character book title makes the English sample 25 pages, not 24: the front cover's title, subtitle and frame run onto a second page (page 2 shows only the author), with no overflow mark. Seen in this card's renders, outside its scope (the cover): for the coordinator to file as a bug card.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-04-lay-out-case-book.m2-running-head-width at `a626759` (base `1360e01`), 2027-01-02: OK, all checks passed. Review tier: light (effort medium): 32 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 31 file(s), 31 pass, 0 fail: `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/layout-case.test.ts` pass, `test/layout-how-to.test.ts` pass, `test/layout-picture.test.ts` pass, `test/layout.test.ts` pass, `test/library-being-made.test.ts` pass, `test/library-download-local.test.ts` pass, `test/library-link.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-order-words.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/render-case.test.ts` pass, `test/render-how-to.test.ts` pass, `test/render-picture.test.ts` pass, `test/render.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass, `tests/f08-download/address.test.ts` pass, `tests/f08-download/invariants.test.ts` pass, `tests/f08-download/link.test.ts` pass, `tests/f08-download/who.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | Rule (book.typ:145-167, `one-line`, `head-pair`): a side no wider than half the line (235.6 pt of A4's 480.2 pt, less the 9 pt gap) keeps its width, the other side has the rest; both wider: half each. A side wider than its share shows its most first words that fit, less a trailing comma/colon/stop, and "…"; a single word too wide, its first grapheme clusters and "…". Shortened heads write no mark (why: below). Real Typst 0.15.1 (typst-verify binary, theme fonts from /System/Library/Fonts), every head on every headed page at 13.75 mm from the top edge (the head line 10.67 mm + 0.26 mm hairline + 1 em), one baseline; before the change 62/104/70/83-character heads took two lines, the first at 9.80 mm. Read: 62 en "COPD, asthma and pneumonia: chronic lung conditions in old men" whole; 104 en whole (396 pt share), `overflows` only the band's (70.55 > 51.84, m3's); book 70 en whole beside the chapter titles; 70 + 104: "Everyday Medicine: a case book of the usual conditions of…" / "Respiratory infections and chronic lung conditions in adults…"; hi 83 whole; hi 73 + 83: "रोज़ की चिकित्सा: प्राथमिक देखभाल की आम बीमारियों और उनके इलाज की…" / "साँस की पुरानी बीमारियाँ और वयस्कों में फेफड़ों के संक्रमण, दमा और उसकी…". All 6 failed on 86be701 (commit 044a473, 6 of 6 red), pass at a626759; the whole file 20/20 locally with the real engine, 0 skipped. CI run https://github.com/kindimelokids/ebook-app/actions/runs/53210514069 Success at a626759 (CI has no Typst: its real-engine tests skip there). `test/render-case.test.ts:641` real engine, m2 AC1: a 62-character English chapter title is drawn whole on one line at the head line on every page of its chapter, the book title beside it; no overflow (pass, 044a473); `test/render-case.test.ts:656` real engine, m2 AC1: a 104-character English chapter title is drawn on one line at the head line, whole or as its first words and an ellipsis; no mark for the head (pass, 044a473); `test/render-case.test.ts:670` real engine, m2 AC1: a 70-character English book title is drawn whole on one line at the left of every head, beside the chapter titles (pass, 044a473); `test/render-case.test.ts:685` real engine, m2 AC1: a 70-character book title beside a 104-character chapter title: each side takes half the line and shows its first words and an ellipsis, on one line (pass, 044a473); `test/render-case.test.ts:702` real engine, m2 AC1: a chapter title of one word too wide for its side shows its first letters and an ellipsis, on one line (pass, 044a473); `test/render-case.test.ts:713` real engine, m2 AC1: Hindi: an 83-character chapter title is drawn whole on one line; with a 73-character book title each side is shortened at a word, on one line (pass, 044a473) | yes |

  ```
  pre-review p6-f05-04-lay-out-case-book.m2-running-head-width: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-29/p6-f05-04-lay-out-case-book.m2-running-head-width
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (044a473) precedes the first commit that touches src/ (aae23c4)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  WARN (m) the card changes code (src/ or factory/scripts/) and its Pre-flight lists no mutant: break your own code, then list each as '- Mutant: <file:line> <change>, killed by <test>' (factory/standards/review-lessons.md, Self-run mutants)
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
  REVIEW light (effort medium): 32 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f05-04-lay-out-case-book.m2-running-head-width: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1:
````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/render-case.test.ts:702, :713 (vs book.typ `one-line`, the `clusters()` fallback) | The rule "a single word too wide is cut at whole grapheme clusters, so a Devanagari syllable is never split" has no test in Hindi. Only an English one-word title covers the letter fallback. | My mutant `run.text.clusters()` → `run.text.codepoints()` **survives** (20/20 pass). A later change that made it cut by code points would print a Hindi head ending in a bare half-form such as "क्…", and nothing would fail. The code is correct today. Under real Typst 0.15.1, `"संक्षिप्तीकरणक्षत्रिय".clusters()` gives `["सं","क्षि","प्ती","क","र","ण","क्ष","त्रि","य"]`, so conjuncts stay whole, and a rendered 4-word Hindi run was cut at "…क्षत्रिय…" with no broken cluster. This is a follow-up card. |
| 2 | Low | book.typ `one-line` (trailing trim regex) | A side made only of punctuation and spaces is trimmed to nothing and shows a bare "…". | In my render, a left run of "— — — …" wider than its share showed only "…". No real book or chapter title looks like that, so there is no realistic failure. |

Notes:
- Light tier; tests first (044a473 before aae23c4); both files inside the declared modules.
- Real Typst 0.15.1: render-case 20/20; with the old book.typ the 6 m2 tests fail and the other 14 pass.
- Each AC head sits on one baseline within 0.05 mm of the head line; nothing shrinks; no tracking on Devanagari.
- No overflow mark is acceptable under the AC's own wording; `PartRef` has no title member and style-spec allows shortening.
- Other types unchanged: render-how-to 6/6, render-picture 18/18, render.test.ts 66/66, layout-case 28/28.
- Own mutants: gap dropped killed; spaces-only trim killed; codepoints-for-clusters survived (finding 1).
````
- Round 1 outcome (coordinator 2027-01-02): PASS. Medium 1 folded as a test only, a coordinator exception to rule 6: test/render-case.test.ts:713 (a Hindi one-word chapter title cut at a whole grapheme cluster), commit on the branch before the merge of origin/master. Low 2 accepted as recorded (no real title is punctuation only).
- Closure: Passed (round 1 `VERDICT: PASS`, Medium 1 folded as a test, Low 2 accepted), 2027-01-02. Merged by `merge-card.sh` as `cedfc94` on the app's master (coordinator 2027-01-02: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/53217742984 at `c74d88e`, and on the merge commit https://github.com/kindimelokids/ebook-app/actions/runs/53219028597; the narrow suite was `tsc` and `test/render-case.test.ts` without the Typst environment, its real-engine tests skipped; real Typst 21/21 locally at the branch head before the merges).

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: filed from `p6-f05-04-lay-out-case-book` round 2 finding(s) 2 (rule 6, code card; coordinator's instruction).
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: pre-review at `a626759`: OK, all checks passed; the card's tests 31 pass, 0 fail; review tier light (effort medium).
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122 (implementer): app `a626759` (tests first 044a473, code aae23c4), CI run 53210514069 Success; real-engine tests local (Typst 0.15.1, theme fonts), generation's fit matrix not run (pre-review's runner gave the engine only to test/render-case.test.ts). Released to review.
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 1). app a626759, CI run 53210514069 Success; real Typst local
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: released to done/. round 1 PASS; M1 folded

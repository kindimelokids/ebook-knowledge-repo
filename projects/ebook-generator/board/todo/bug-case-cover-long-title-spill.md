---
id: bug-case-cover-long-title-spill
title: "A long book title pushes the case book's front cover onto a second page, with no overflow mark"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
severity: Medium
modules: [ebook-app/src/modules/render, ebook-app/test/render-case.test.ts, ebook-app/test/render.test.ts]
depends_on: [p6-f05-04-lay-out-case-book.m2-running-head-width]
milestone: C
repo: ebook-app
found_by: s-Prashants-MacBook-Pro-865e0122
found_at: 2027-01-02
created: 2027-01-02
claimed_by: 
claimed_at: 
branch: card/bug-case-cover-long-title-spill
---

# bug-case-cover-long-title-spill — A long book title pushes the case book's front cover onto a second page, with no overflow mark

## INDEX
1. [Reproduction](#reproduction)
2. [Expected vs actual](#expected-vs-actual)
3. [Evidence](#evidence)
4. [Acceptance criteria](#acceptance-criteria)
5. [Files to load](#files-to-load)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Reproduction

1. Take the schema's English case sample (`caseSample('en')`, `ebook-app/test/helpers/case-book.ts`) and set `cover.title` to a
   70-character title: "Everyday Medicine: a case book of the usual conditions of primary care".
2. Render it with `render(book, 'screen', …)` under real Typst 0.15.1 with the case theme's fonts (`RENDER_TYPST_PATH`, `RENDER_FONT_DIR`).
3. Read the pages: page 1 holds the cover's title (in three lines), subtitle and picture frame; page 2 holds only the author.
   The title page is page 3, and the book has 25 pages, not the sample's 24. `overflows` is `[]`.

Environment: local, 2027-01-02, app `a626759` (branch of `p6-f05-04-lay-out-case-book.m2-running-head-width`; the cover code is
unchanged from master 86be701).

## Expected vs actual

- **Expected:** the front cover is one page (feature-05 AC4, style-spec §Page templates "Front cover"), and a text too big for its
  fixed place is reported (ADR 0003 Decision 5, feature-05 AC27: "without overflow or cut text").
- **Actual:** `cover` (book.typ:216) sets the title (`balanced`), subtitle, the picture frame and, after `v(1fr)`, the author
  in one flow with no height bound. A title that takes three lines pushes the author onto a new page. Nothing marks it, so the
  fit step cannot see it, and the page count goes up by one.
- **Blast radius:** every case book whose title runs to three cover lines (about 70 English characters was enough). The course
  book draws its cover with the same `cover` function (`by-type(cover, …)`, book.typ:1362), so it is likely affected too; not
  measured. No user data or money at risk. The extra page counts against N to N+2.

## Evidence

- Seen in the renders of `p6-f05-04-lay-out-case-book.m2-running-head-width` (its Pre-flight, Residual line). Page text read
  with `textRuns` of `test/render-case.test.ts`: the sample's pages 1-3 are cover, title page, copyright; with the 70-character
  title page 1 reads "Everyday Medicine: | a case book of the | usual conditions of", page 2 reads only "DR. ASHA VERMA",
  page 3 is the title page.
- First seen 2027-01-02, 1 of 1 renders with that title.

## Acceptance criteria

- [ ] AC1 — The cover stays on one page for titles up to the spec's maximum length, in English and Hindi, under real Typst.
- [ ] AC2 — Anything that still cannot fit writes an overflow mark.
- [ ] AC3 — Other types' covers are unchanged, if they share the code.
- [ ] A regression test reproduces this bug and **fails** before the fix.
- [ ] The test passes after the fix, and the full suite still passes.
- [ ] The root cause is named in the handoff log, not just the symptom.

Note for AC1: no maximum title length exists in code today. The schema's `Cover.title` description names a hard cap
`layout.fieldLimits(type).title` (feature-07 AC9, owner Q7 2026-12-22: "Capped to what fits"), but `fieldLimits` is not in
`src/` at 86be701. Either use it if a card has added it by then, or state in the Pre-flight the longest title the fixed cover
holds (English and Hindi, measured under real Typst) as the length AC1 is tested at. Do not invent a number. AC2 has no PartRef
for the cover (`book-model/types.ts:56-61` has `back-cover` only); if a mark needs a new member, that is `book-model`,
outside this card's modules: stop and record it (implementer.md §Scope discipline).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/render/adapters/typst/book.typ` (`cover`, `balanced`, `fixed-box`, `by-type`) | suspected cause |
| `projects/ebook-generator/design/book-themes/reference-case-book/style-spec.md` §Page templates | the cover's layout |
| `ebook-app/test/render-case.test.ts`, `ebook-app/test/render.test.ts` | regression test; the course cover for AC3 |

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | | |

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: filed from the renders of `p6-f05-04-lay-out-case-book.m2-running-head-width`
  (coordinator's instruction, recommended option, owner-delegated 2027-01-02).
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122 (implementer): **stopped by scope discipline (implementer.md; this card's own note for AC2); no app
  commit.** Measured on app master 16bd0f4, real Typst 0.15.1, theme fonts: the longest title each cover holds today on one page, by word
  prefixes of one title: case English 65 characters, 3 lines at 38 pt ("Everyday Medicine: a case book of the usual conditions of primary");
  70 characters takes 4 lines and the author goes to page 2 (25 pages, not 24). Case Hindi 77 characters, 3 lines ("रोज़ की चिकित्सा: प्राथमिक
  देखभाल की आम बीमारियों और उनके इलाज की एक पुस्तिका"); 85 spills (15 pages, not 14). Course workbook, the same `cover` (44 pt): 73 characters,
  4 lines; 80 spills (27, not 26). `overflows` is `[]` in every spill. Root cause: `cover` (book.typ:216) sets bar, title, subtitle, the
  fixed frame (152.4 mm on the case theme) and, after `v(1fr)`, the author in one unbounded flow: the fixed parts leave about 31.7 mm
  for the title's extra lines (15.42 mm each at 38 pt), and past that the flow breaks to a new page; nothing bounds it, so nothing marks it.
  Why this stops: up to the lengths above AC1 already holds on the code as it is, so the fix is only for longer titles, and for them the
  cover must either clip the title and mark it (AC2) or change the design (shrink the title or the frame; style-spec gives the frame
  `--frame-cover-w` x `--frame-cover-h` and the title `--t-cover`, and this card may not invent a size). A mark cannot be written in scope:
  `render`'s `overflowsOf` (render.ts:51-71) accepts only a `PartRef` (book-model/types.ts:56-61, no cover member) or a `StoryPlace`
  (layout/types.ts:78); an unknown partRef fails the whole render ("malformed overflow mark"), worse than today's spill, and clipping
  without a mark is a silent cut. For the planner to re-cut: (1) a book-model card adding a cover member to `PartRef` (e.g.
  `{ kind: 'cover' }`), with what `generation`'s fit step does with it (the cover title is not a part the writer rewrites; feature-07 AC9's
  `layout.fieldLimits(type).title`, not in src/ today, is the owner's cap "to what fits"); (2) this card after it, modules render + layout
  or generation as (1) decides: the cover as a fixed box (the page's text height, s7 all round, as `back-cover` is), the title and
  subtitle clipped and marked past the room, test at the lengths above (English, Hindi, course). Released to todo/.
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: released to todo/. stopped by scope discipline: AC2's cover mark needs a PartRef member (book-model), outside the card; measurements and re-cut in the handoff log

- owner-delegated 2027-01-02: recommended option: moved to milestone C. Titles up to 65 characters (case, English) fit today; the fix needs a book-model cover member in PartRef first (re-cut in the handoff log above) plus the feature-07 AC9 title cap. Planner to file the book-model card when C is planned.

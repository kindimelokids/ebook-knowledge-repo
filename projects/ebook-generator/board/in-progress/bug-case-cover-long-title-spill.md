---
id: bug-case-cover-long-title-spill
title: "A long book title pushes the case book's front cover onto a second page, with no overflow mark"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
severity: Medium
modules: [ebook-app/src/modules/render, ebook-app/test/render-case.test.ts, ebook-app/test/render.test.ts]
depends_on: [p6-f05-04-lay-out-case-book.m2-running-head-width]
milestone: B
repo: ebook-app
found_by: s-Prashants-MacBook-Pro-865e0122
found_at: 2027-01-02
created: 2027-01-02
claimed_by: s-Prashants-MacBook-Pro-865e0122
claimed_at: 2027-01-02T07:08:15+0530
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

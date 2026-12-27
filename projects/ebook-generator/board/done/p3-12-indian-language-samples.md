---
id: p3-12-indian-language-samples
title: "Show the themes in Hindi and Urdu"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/book-themes/indian-languages]
depends_on: [p3-08-theme-course-workbook, p3-11-theme-picture-book]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T16:13:00+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p3-12-indian-language-samples — Show the themes in Hindi and Urdu

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Books come in nine languages, and Urdu reads right to left (F12, feature-12). This card renders the course / workbook theme in Hindi and the picture-book theme in Urdu, so the owner sees the themes hold in Indian scripts before picking.

## Acceptance criteria

- [x] AC1 — A Hindi sample of the course / workbook theme (at least the front cover, title page, contents page and one full chapter with its extras) is rendered to PDF with the theme's tokens; every character shows, with no missing glyph boxes.
- [x] AC2 — An Urdu sample of the picture-book theme (covers, title page and one full titled part) is rendered: Nastaliq script, right to left, mirrored layout, pages in right-to-left order, numbers and English words left to right (feature-12 AC17).
- [x] AC3 — The Urdu wrap cover runs front, spine, back from left to right (feature-12 AC14, binding on the right).
- [x] AC4 — Every rendered page was looked at; `design/book-themes/indian-languages/INDEX.md` lists the files and records what was checked, and the PDFs are committed.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `factory/standards/definition-of-done.md` | §Per-card-kind gates: "Design — a themed document card" |
| `factory/agents/reviewer-design.md` | the checklist |
| `projects/ebook-generator/specs/features/feature-12-languages.md` | the nine languages, Urdu rules (AC14, AC17, AC18) |
| `projects/ebook-generator/design/book-themes/course-workbook/` | the theme to reuse |
| `projects/ebook-generator/design/book-themes/picture-book/` | the theme to reuse |

## Out of scope

- Changing a theme's tokens (file a card on that theme instead).
- The other seven languages.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 5 items fixed (Arial fallback removed from the Urdu stack, running head to 0.6 in, Nastaliq stroke clear of the frame, balanced story lines, back-cover paragraph gap).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: FAIL (2 High, 3 Medium, 1 Low), reviewer-design, 2026-12-23, pinned a77d726
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | urdu-picture-book sample-screen.pdf and sample-print-interior.pdf p7; INDEX.md:62; tokens.md:57 | Nastaliq lines collide: the kaf of "کھینچنے" (line 2) runs into "پہاڑی" (line 1) at line height 2.1, which the docs say prevents clashes |
  | 2 | High | Urdu screen and interior PDFs; INDEX.md:49, 64 | no /ViewerPreferences /Direction /R2L, so two-page viewers lay pages left to right (feature-12 AC17) |
  | 3 | Medium | style-spec.md:37, 58-60; tokens.md:66 | odd pages called right-hand pages; under AC17 they are left-hand |
  | 4 | Medium | urdu sample-wrap-cover.pdf | the title's gaf stroke 0.07 in inside the trim |
  | 5 | Medium | Hindi and Urdu screen PDFs | broken extractable text (ToUnicode) |
  | 6 | Low | INDEX.md:51 | stale "pending the commit" note |
  ```
Fixes before round 2:

| Finding | Fix |
|---|---|
| 1 (High) | Nastaliq leading raised until no stroke touches the next line, checked at 600 dpi on pages 5-8: `--lh-nq-story` 2.85 (2.1, 2.4 and 2.75 still clashed on p7), `--lh-nq-small` 2.8 (the copyright page had the same fault), `--lh-nq-back` 2.3; story still 2 lines, ink ends 7.338 in, 0.176 in clear of the page-number box; ink 0.567 in from the bottom trim; docs corrected to say 2.1 had been wrongly recorded as clean |
| 2 (High) | `urdu-picture-book/set_r2l.py` (standard library) appends an incremental update setting /ViewerPreferences /Direction /R2L and /PageLayout /TwoPageRight on the screen and print-interior PDFs; checked by walking the xref chain, by CoreGraphics reading Direction=R2L, and by the orchestrator reading the catalog back |

Medium and Low findings: card `p3-12-indian-language-samples.m1-round-1-mediums`.

- Round 2: PASS (0 Critical, 0 High, 1 Medium, 3 Low), reviewer-design, 2026-12-23, pinned 5aa1205
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | tokens.md:57; INDEX.md:62 | recorded p7 clearance "about 0.07 in" is 0.038 in measured at 600/1200 dpi |
  | 2 | Low | style-spec.md:77 | "text ink ends at 7.338" does not match 7.352-7.418 in measured |
  | 3 | Low | tokens.md:65-67 | a paragraph inside the token table orphans the --m-folio and --m-head rows |
  | 4 | Low | style-spec.md:102 | 2.1 and 2.85 given without saying which applies to what |
  Both round-1 Highs fixed: no stroke touches the next line on Urdu p5-8 or the copyright and back-cover text; both book PDFs read Direction=R2L, PageLayout=TwoPageRight. No new Critical/High: ink >= 0.5 in from every edge; story in its box, clear of the page number.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 3 plan (`board/HANDOFF.md` §Next action), after the Phase 2 gate passed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. Noto Nastaliq Urdu (installed) embedded in all four Urdu PDFs; Hindi in Devanagari Sangam MN and Kohinoor Devanagari; 29 pages looked at. Author's choices: excerpts keep the full books' page numbers; Hindi and Urdu text is the author's translation, not yet read by a native reader; new Urdu tokens (line height 2.1, 2-line story, text limit 1 in, page number 0.55 in); barcode lower right on the right-bound back cover is UNVERIFIED.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL; fixing the High findings
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL; the author fixed the High findings; Medium and Low filed as `p3-12-indian-language-samples.m1-round-1-mediums`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; findings added to `.m1-round-1-mediums` as AC3.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)

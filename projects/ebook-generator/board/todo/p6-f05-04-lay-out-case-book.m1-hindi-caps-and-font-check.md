---
id: p6-f05-04-lay-out-case-book.m1-hindi-caps-and-font-check
title: "Case book: no capitals letter spacing on Devanagari, and checkEngine checks the case theme's font files"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/layout, ebook-app/src/modules/render]
depends_on: [p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page]
milestone: side
repo: ebook-app
severity: Medium
source: review of p6-f05-04-lay-out-case-book round 1, 2026-12-31 (findings 3 and 5)
claimed_by: 
claimed_at: 
branch: card/p6-f05-04-lay-out-case-book.m1-hindi-caps-and-font-check
created: 2026-12-31
---

# p6-f05-04-lay-out-case-book.m1-hindi-caps-and-font-check — Case book: no capitals letter spacing on Devanagari, and checkEngine checks the case theme's font files

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: the two Medium findings of `p6-f05-04-lay-out-case-book` round 1 that are not folded into it, filed by the coordinator's
instruction of 2026-12-31. Milestone side: Hindi case books are deferred (no approved Hindi case sample, f05 plan Risk 10), and case
books cannot be ordered before `p6-f05-11`.

## Acceptance criteria

- [ ] AC1 — Finding 3 (Medium), verbatim: "src/modules/layout/themes/case.ts:95 (`CAPS`), book.typ:39 | The 0.12 em letter spacing
  of the capitals labels is applied to Devanagari too. The `span` comment says "a script with no capitals is unchanged", which holds
  only for `upper`. | Hindi page 7 at 400 ppi: in उपचार, सलाह and दवा the headline stroke (shirorekha) is broken between every letter.
  This affects all seven part headings, the case number, both kickers and the table headers on every Hindi case page. No Hindi case
  sample has been approved yet (plan Risk 10)." Done when a style with the capitals' tracking is set in Devanagari with no letter
  spacing (in the theme for the Deva script, or in `span` for a run in a script with no capitals), with a test on the Hindi
  `RenderInput` or the rendered page that fails on the code as it is, and English capitals labels keep their 0.12 em.
- [ ] AC2 — Finding 5 (Medium), verbatim: "src/modules/render/render.ts:39 | Residual risk 2: `checkEngine` checks only the course
  theme's font files. | With Georgia, Kohinoor or Sangam MN missing from RENDER_FONT_DIR, the worker starts anyway, then every case
  render fails at run time ("could not find a font"). The failure is loud, not silent, and case books can't be ordered until
  p6-f05-11. Follow-up card." Done when `checkEngine` (the start-up check) also checks the case theme's font files, in English and
  Hindi, and refuses naming each missing file, with a test that fails on the code as it is.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f05-04-lay-out-case-book.md` (or `review/` while it is open) | §Review: the round 1 verdict, findings 3 and 5 |
| `ebook-app/src/modules/layout/themes/case.ts`, `ebook-app/src/modules/render/adapters/typst/book.typ` (`span`) | AC1 |
| `ebook-app/src/modules/render/render.ts` (`checkEngine`) | AC2 |
| `ebook-app/test/layout-case.test.ts`, `ebook-app/test/render-case.test.ts`, `ebook-app/test/render.test.ts` | the tests to extend |
| `projects/ebook-generator/design/book-themes/indian-languages/tokens.md` §Hindi: what changes | Devanagari has no capitals |

## Out of scope

- An approved Hindi case sample (f05 plan Risk 10).
- The production font files and their licences (f12 plan Risk 13).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: filed from `p6-f05-04-lay-out-case-book` round 1 findings 3 and 5 (coordinator's instruction).
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: `p6-f05-06-lay-out-how-to-book` round 1 Medium 1 names `case.ts:176` too (caps tracking on Devanagari): this card's AC1 already covers it, so no card was filed for it. Its how-to half is fixed there (`themes/how-to.ts` `stylesFor`: no `trackingEm` when the script is Deva), a pattern this card may follow.

---
id: p6-f12-04-theme-fonts-draw-every-character
title: "Every theme's fonts draw English, Hindi and ₹ % × ° ±; Devanagari conjuncts join on a real render; bidi controls never reorder a page"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/layout, ebook-app/tests/f12-fonts, ebook-app/package.json]
depends_on: [p6-f05-07-lay-out-picture-book.f1-worksheet-item-text, p6-f04-11-characters-show]
milestone: D
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f12-04-theme-fonts-draw-every-character — The theme fonts, checked on a real render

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

Every character an English or Hindi book uses is drawn as its letter (feature-12 AC18): each of the four themes'
fonts maps the English and Hindi samples and ₹ % × ° ± (a theme missing one gains an OFL fallback font), so
`p6-f04-11`'s `characters` check never fails a book for them; a real Typst render shows Devanagari conjuncts joined and
no `.notdef` box for the code points `badChars` never names (known-issues-f04 §8 finding 3, f12 m6); and `compose`
drops the bidi embedding, override and isolate controls, so a stray U+202E cannot print a paragraph backwards (§8
finding 1). The rules are `plans/feature-12-languages.md` §Languages interface rows `layout.compose` text rule and
font samples. The test runs on every font change, so the production fonts (plan Risk 13) are checked when they land.

## Why these dependencies

`p6-f05-07-lay-out-picture-book` is the last open card on `layout` and `render` (`p6-f03-04` → `p6-f04-02` → `p6-f05-02` →
`-04` → `-06` → `-07`). `p6-f04-11-characters-show` is the card before this one on `package.json` (after `p6-f04-10`, `-09`, `p6-f01-02`), and its suite is one AC5 names; every other suite AC5 names is upstream (`p5-reorder-milestones-b-to-e` round 2: B before C before D before E).

## Acceptance criteria

- [ ] AC1 — Given each of the four themes and each language `languages` marks offered (English, Hindi), when the test
  reads the character maps of the font files `layout.compose(content, 'screen')`'s `RenderInput` names, then their
  union maps every code point of `tests/f12-fonts/samples/<code>.txt` (plan §Languages interface row font samples, ₹ %
  × ° ± among them); where a theme lacked one, its font folder gains a font file under the SIL Open Font License 1.1,
  its licence file beside it, named after the theme's own faces; an offered language with no sample file fails.
- [ ] AC2 — Given a Course book (the course theme) in Hindi and in English whose texts hold क्ष, त्र, ज्ञ, श्र, द्ध,
  क्‍ (U+200D at a word's end), क्‌ष (U+200C), ©️ (U+00A9 U+FE0F: a variation selector after a character every theme draws; U+2665 is in no theme face, so
  no symbol outside the samples is asked for, round 1 finding 4), a word with U+00AD inside it, and ₹ % × ° ±, when it is
  composed and rendered through `render.render(…, 'screen')` with the pinned real Typst (`p6-f03-05` AC5), then no page
  draws glyph id 0 (`.notdef`) of any embedded font, each of the five conjuncts is drawn as fewer glyphs than its code
  points with no lone virama glyph, and the text read from the PDF in order holds the sample's visible characters.
- [ ] AC3 — Given a default-ignorable code point of AC2's sample drawn as `.notdef`, then `compose` drops it before the
  `RenderInput` (the interface row), and AC2 passes only once it does; the code points dropped are listed in the
  handoff log, so `p6-f04-11`'s rule (a) is proved on a real render, not assumed (plan Risk 5).
- [ ] AC4 — Given a chapter paragraph and a cover title holding U+202E (and each of U+202A-U+202D, U+2066-U+2069),
  when composed, then the `RenderInput` holds none of them, U+200E, U+200F and U+061C are kept, every visible
  character is unchanged, and the rendered PDF's text reads in the text's own order (plan Risk 4).
- [ ] AC5 — Given the earlier suites, then the tests `p6-f03-04`, `p6-f03-05`, `p6-f04-02`, `p6-f05-02`, `p6-f05-04`,
  `p6-f05-06`, `p6-f05-07`, `p6-f04-09` and `p6-f04-11` wrote pass with no edit; each is in this card's `depends_on` closure.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-12-languages.md` §Languages interface (rows `layout.compose` text rule, font samples), §Risks (rows 4, 5, 7, 13, 20) | the rules and the options weighed |
| `projects/ebook-generator/plans/feature-04-validator.md` §Validator interface (rows `languages.badChars`, `characters`), §Risks (row 4) | `covers` and rule (a) this card proves |
| `projects/ebook-generator/specs/features/feature-12-languages.md` §Acceptance criteria (AC18, AC19) | the behaviour |
| `projects/ebook-generator/adr/0003-render-engine.md` §Decision (2, 3, 6), §Consequences | `RenderInput`, fonts only from the theme, the book language |
| `projects/ebook-generator/design/book-themes/indian-languages/tokens.md` | the Hindi faces |
| `projects/ebook-generator/board/done/p6-f03-05-render-screen-pdf.md` §Acceptance criteria (AC2, AC5) | the render, the pinned binary |
| `projects/ebook-generator/board/done/p6-f04-11-characters-show.md` §Acceptance criteria | the check whose rule AC3 proves |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `layout`, `render`, `languages`) | interfaces |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (the feature planned); m6 is AC2; its §p5-08-plan-f12-languages round 1, findings 3, 6-9, 12-13 included, finding 6 (`layout`): open, for the Urdu launch |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 2, findings 3-6; §…f2-never-shown-not-pictographic round 2, findings 1-5 | by the rule (tagged `layout`; `languages`, read for findings 1, 3 and 5); §8 findings 1 and 3 are AC4 and AC2-AC3 |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §4 | by the rule (tagged `layout`); accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §6 | by the rule (tagged `layout`); round 2 finding 1 is why `RenderInput` carries the language |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §6 | by the rule (tagged `layout`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f01.md` §p5-07-plan-f01-accounts.f1-resend-not-counted-yet round 2, findings 1-3 | by the rule (tagged `tests`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f08.md` §p5-06-plan-f08-library round 1, findings 1-14 | by the rule (tagged `tests`); accounted in the plan |

Known-issues lists by the rule for `layout`, `tests/f12-fonts`, `package.json` (re-run 2026-12-29): the seven above.

## Out of scope

- Choosing and licensing the production fonts → a pre-launch item (plan Risk 13). Urdu and the other six scripts → their launches add a sample each (AC1 fails until they do).
- Print interior, wrap cover, EPUB → feature 08's later slice. Private-use and Hangul filler code points → dropped (plan §Known-issues accounting).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: written by `p5-08-plan-f12-languages` (plan `plans/feature-12-languages.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names these 2 upstream cards in `board/done/`, not `board/todo/` (`p6-f03-05`, `p6-f04-11`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): re-cut into `p5-reorder-milestones-b-to-e`'s `modules:` (round 2): depends_on += `p6-f04-11` (AC5 names its suite; the card before it on `package.json`). Why rewritten; no criterion changed.

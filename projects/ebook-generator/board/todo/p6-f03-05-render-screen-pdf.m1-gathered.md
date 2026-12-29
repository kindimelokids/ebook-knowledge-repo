---
id: p6-f03-05-render-screen-pdf.m1-gathered
title: "Render follow-ups: the map's render row gains its third argument, and an overflowing box is shown clipped"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [projects/ebook-generator/architecture/module-map.md, ebook-app/test/render.test.ts]
depends_on: [p6-f03-05b-match-the-approved-course-layout]
milestone: side
repo: ebook-app
severity: Medium
source: review of p6-f03-05-render-screen-pdf round 1, 2026-12-30, findings 8 and 10
claimed_by:
claimed_at:
branch:
created: 2026-12-30
---

# p6-f03-05-render-screen-pdf.m1-gathered — Render follow-ups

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

Source: review of `p6-f03-05-render-screen-pdf` round 1, 2026-12-30 (fresh `reviewer-code`, Opus 5.5 high), Medium 8 and
Low 10, copied word for word below (`review-loop.md` §Follow-up cards). Its Highs 1-2 and Mediums 4-7 and 9 were fixed on that
card; Medium 3 is `p6-f03-05b-match-the-approved-course-layout`; Low 11 is in `adr/known-issues-adr.md` §ADR 0003.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 8 | Medium | src/modules/render/render.ts:72 vs architecture/module-map.md:55-56 | The port is `render(content, format, request)`, and `request` is required. The map's `render` row, and `library`'s "built with `{render}` … `render(content, 'screen')`", have two arguments. This is recorded in the card's handoff log for the next map sync, but the map is unchanged. | `library` wired as the map says calls `render(content, 'screen')`, which throws `TypeError: Cannot read properties of undefined (reading 'pictures')`, so no file is made. |
| 10 | Low | test/render.test.ts:395-403 (with book.typ:48) | Nothing tests that an overflowing box is clipped. Mutant m15 (`clip: false`) survives. | An overflowing back-cover text draws past its box into the margin. That PDF is only refused later by validator's overflow check, so the damage is contained. |

## Why these dependencies

`p6-f03-05b-match-the-approved-course-layout` holds `ebook-app/test/render.test.ts` and reworks `book.typ`, where the fixed
box lives; this card follows it so the two never edit the test file at once, and its clipping test is written against the
back cover as 05b leaves it.

## Acceptance criteria

- [ ] AC1 — Medium 8, a map-row change for the architect (`factory/agents/architect.md`; the map is the knowledge repo's):
  `architecture/module-map.md` row `render` gives the port as built by `p6-f03-05`: `settingsFromEnv(env) → {binaryPath,
  fontDir}`, `checkEngine(settings, expectedSha256?) → Engine` (the start-up check), and `createRender({engine, inTx, record?,
  now?, timeoutMs?, timeLimit?})`, which returns `render(content, format, {costRef, pictures?}) → {bytes, pages, overflows}`; the
  `library` row's "built with `{render}` … `render(content, 'screen')`" names the third argument too, so `library` wired as
  the map says passes a `costRef` and the pictures.
- [ ] AC2 — Low 10: a test fails if an overflowing fixed box is not clipped (mutant `clip: false` in `book.typ`'s
  `fixed-box`): with the real engine, a back-cover text taller than its box draws nothing below the box's bottom edge.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md`; `factory/agents/architect.md` for AC1 | roles |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `render`, `library`) | AC1's rows |
| `projects/ebook-generator/board/done/p6-f03-05-render-screen-pdf.md` §Handoff log | the port as built |
| `ebook-app/src/modules/render/index.ts`, `ebook-app/src/modules/render/adapters/typst/book.typ` (`fixed-box`) | the interface, the box |
| `ebook-app/test/render.test.ts` | the tests to extend |

The real-engine test needs Typst 0.15.1 and the theme fonts (milestones §A, the owner's step): `RENDER_TYPST_PATH` and
`RENDER_FONT_DIR`. No agent downloads or installs them.

## Out of scope

- Any change to `render`'s code: the port is right as built (round 1 verdict, notes); only the map follows it.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `medium`; AC1 by the `architect` role.
- Round 1: pending
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: seeded from `p6-f03-05-render-screen-pdf` round 1, Medium 8 and Low 10, by
  the coordinator's instruction (milestone side, after `p6-f03-05b`). AC1 is a knowledge-repo map change and AC2 app code; if
  one card cannot carry both repos, the planner may cut AC1 to its own `architect` card. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: AC1's `createRender` options add `timeLimit?` (the render's one time limit as an `AbortSignal`, `AbortSignal.timeout(timeoutMs)` by default), added by `p6-f03-05-render-screen-pdf.f1-stable-tests`; `settingsFromEnv` now returns absolute paths.

---
id: p6-f03-05-render-screen-pdf.m1-gathered
title: "Render follow-ups: the map's render row gains its third argument, and an overflowing box is shown clipped"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [projects/ebook-generator/architecture/module-map.md, ebook-app/test/render.test.ts]
depends_on: [p6-f03-05b-match-the-approved-course-layout]
milestone: side
repo: ebook-app
severity: Medium
source: review of p6-f03-05-render-screen-pdf round 1, 2026-12-30, findings 8 and 10
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-30T08:14:26+0530
branch: card/p6-f03-05-render-screen-pdf.m1-gathered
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

- [ ] AC3 — Medium 2 of `p6-f03-05-render-screen-pdf.f1-stable-tests` round 1 (first: a hang stalls every later card's gates), verbatim:

  | 2 | Medium | test/render.test.ts:88-92 (the stand-in's `hang`: `setInterval(() => {}, 1 << 30)`), :374-379 (`handLimit`) | A regression in the stop path now makes the suite hang instead of fail. A hung stand-in only ends if the code under test stops it, and neither the test file nor `npm test` (whose `spawnSync` has no timeout) limits how long a test may take. I ran four mutants under a 60-150 s alarm. Three hung until the alarm killed them, with no failing test named: a2 (no SIGKILL after the grace), a3 (the default `timeLimit` never aborts) and a8 (the abort listener is never added). The fourth, a6 (`timeLimit(300_000)` whatever `timeoutMs` is), holds the run for 300 s. The test commit 81bf659, run against the parent's code, also hung rather than going red. On 8beb441 the same regressions failed within seconds, because the stand-in slept 5-20 s. The pre-flight says "the hand-passed limit makes every hang end", which is true only when the code is correct. A killed run also leaves its stand-in running; the SIGTERM-ignoring one survives SIGTERM. | A later card that breaks the time-limit or kill path gets a `npm test` that never finishes. Its pre-flight and review gate stall with no failing test named, and orphaned stand-ins are left on the shared machine. |

- [ ] AC4 — Medium 1 of `p6-f03-05-render-screen-pdf.f1-stable-tests` round 1, verbatim:

  | 1 | Medium | test/render.test.ts:407-418 (with src/modules/render/adapters/typst/index.ts:160) | The test "the time limit is for the whole render, not for each engine run" no longer catches the regression it is named for. My mutant a5 gives eval its own new limit instead of the render's one: `run(engine, [...eval], dir, { signal: AbortSignal.timeout(limit.ms), ms: limit.ms })`. The test still passes in normal time, because eval's own timer fires at the same 1,234 ms the test chose, with the same message, calls `['compile','eval']` and `asked [1234]`. In the whole file, the only effect is that the "exits 0 after SIGTERM" test waits about 300 s and then passes. The parent's old sleep-based test (compile and eval each about 850 ms against a 1,300 ms limit) caught this mutant. I graded it Medium to match round 1, which graded the defect itself (round 1 M7) Medium. | A later refactor gives each engine run its own limit. One render can then run compile plus eval for up to about 600 s, against ADR 0002's "no step over 300 s", and `npm test` stays green. |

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
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: AC3, AC4 added from `p6-f03-05-render-screen-pdf.f1-stable-tests` round 1 PASS, its Mediums 2 and 1 verbatim, by the coordinator's instruction (Medium 2 first: a regression in the stop path hangs `npm test`).
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: claimed.

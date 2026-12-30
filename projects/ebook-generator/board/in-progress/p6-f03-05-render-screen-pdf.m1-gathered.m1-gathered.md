---
id: p6-f03-05-render-screen-pdf.m1-gathered.m1-gathered
title: "Render test follow-ups: a failing test names its own line, and a killed run leaves no temporary folders"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/test/render.test.ts]
depends_on: [p6-f03-05-render-screen-pdf.m1-gathered, p6-f03-05b-match-the-approved-course-layout.m1-gathered]
milestone: side
repo: ebook-app
severity: Low
source: review of p6-f03-05-render-screen-pdf.m1-gathered round 1, 2026-12-30, findings 1 and 2
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-31T02:03:03+0530
branch: card/p6-f03-05-render-screen-pdf.m1-gathered.m1-gathered
created: 2026-12-30
---

# p6-f03-05-render-screen-pdf.m1-gathered.m1-gathered — Render test follow-ups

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

Source: review of `p6-f03-05-render-screen-pdf.m1-gathered` round 1, 2026-12-30 (fresh `reviewer-code`, Opus 5.5 medium), Lows 1
and 2, copied word for word below (`review-loop.md` §Follow-up cards). That round passed with no Critical or High. After this
card, a failing render test points at its own line, and a run killed from outside leaves no temporary folders.

## Why these dependencies

`p6-f03-05-render-screen-pdf.m1-gathered` made the bound and the stand-in cleanup these findings are about. Both it and
`p6-f03-05b-match-the-approved-course-layout.m1-gathered` hold `ebook-app/test/render.test.ts`, so this card follows both, and
the two never hold the file at once.

## Acceptance criteria

- [ ] AC1 — Low 1 of `p6-f03-05-render-screen-pdf.m1-gathered` round 1, verbatim:

  | 1 | Low | test/render.test.ts:56-60 (the `test` wrapper) | Every test is now registered from inside the wrapper, so node:test gives the wrapper's line as each failing test's location, not the test's own line. | Under mutant a2 the failure summary reads `test at test/render.test.ts:59:8` for "an engine that ignores SIGTERM is killed after a short grace". The test's name is correct, but anyone who follows the file:line ends up at the wrapper. |

- [ ] AC2 — Low 2 of `p6-f03-05-render-screen-pdf.m1-gathered` round 1, verbatim:

  | 2 | Low | test/render.test.ts:96-103 (the parent-gone check in the file's process) | When the test runner is killed from outside, the file's process kills its stand-ins and calls `process.exit(1)`. That skips `after()`, so the file's temporary folders are not removed. | I killed a run (mutant a8) from outside after 25 s. All stand-ins were gone within 2 s, but 59 `render-standin-*`, `render-fonts-*` and `render-*` folders stayed in TMPDIR. Each killed run leaves its own set. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `projects/ebook-generator/board/done/p6-f03-05-render-screen-pdf.m1-gathered.md` §Pre-flight, §Review | how the bound and the cleanup were checked, and the mutants |
| `ebook-app/test/render.test.ts` (the `test` wrapper, `killStandIns`, the parent-gone check, `after`) | the tests to change |

The real-engine tests need Typst 0.15.1 and the theme fonts (milestones §A, the owner's step): `RENDER_TYPST_PATH` and
`RENDER_FONT_DIR`. No agent downloads or installs them.

## Out of scope

- Any change to `render`'s code, or to `package.json`'s `npm test`.
- Keep AC3 of `p6-f03-05-render-screen-pdf.m1-gathered`: every test stays bounded, and no stand-in outlives its test or a killed run.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`. Author: `implementer`.
- Round 1: pending
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: seeded from `p6-f03-05-render-screen-pdf.m1-gathered` round 1, Lows 1 and 2, by
  the coordinator's instruction (milestone side). Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.

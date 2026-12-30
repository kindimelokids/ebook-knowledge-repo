---
id: p6-f03-05-render-screen-pdf.m1-gathered.m2-killed-render-folder
title: "A killed render run leaves no render-* folder, and the signal handlers exit 128+signal"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/render, ebook-app/test/render.test.ts]
depends_on: [p6-f03-05-render-screen-pdf.m1-gathered.m1-gathered]
milestone: side
repo: ebook-app
severity: Low
source: review of p6-f03-05-render-screen-pdf.m1-gathered.m1-gathered round 1, 2026-12-31, findings 1 and 2
created: 2026-12-31
---

# p6-f03-05-render-screen-pdf.m1-gathered.m2-killed-render-folder — Killed run leaves no render folder

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Pre-flight](#pre-flight)
5. [Review](#review)
6. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f03-05-render-screen-pdf.m1-gathered.m1-gathered` round 1 (Lows 1 and 2, verbatim below; `review-loop.md` §Follow-up cards).

## Acceptance criteria

- [ ] AC1 — Low 2, verbatim:

  | 2 | Low | the render module (not this card's file) | One `render-XXXXXX` folder is left after a kill. The author attributes it to the render module's own work folder. | After a kill, 1 folder is left. A normal run leaves 0. The card's out-of-scope list excludes changes to render's code, so I raised nothing against the card. |

  Met when, after a killed run, 0 `render-*` folders remain: the render module removes its work folder on exit, or the test tracks it.

- [ ] AC2 — Low 1, verbatim:

  | 1 | Low | test/render.test.ts:100-108 | The signal handlers end the process with `process.exit(1)`, not the conventional 128+signal code. | None found. SIGTERM and SIGINT both gave exit 1, which is non-zero, and the runner did not hang. |

  Met when the signal handlers exit 128+signal.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/render` (work folder) and `ebook-app/test/render.test.ts` (signal handlers, `removeMade`) | the code to change |

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`. Author: `implementer`.
- Round 1: pending
- Round 2: pending — fresh

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: filed from round 1 of `p6-f03-05-render-screen-pdf.m1-gathered.m1-gathered`.

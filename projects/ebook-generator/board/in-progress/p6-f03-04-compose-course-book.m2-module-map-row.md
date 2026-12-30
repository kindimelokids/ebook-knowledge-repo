---
id: p6-f03-04-compose-course-book.m2-module-map-row
title: "Module map row `layout`: compose takes the pictures"
phase: 6
agent: architect
reviewer: reviewer-architecture
status: in-progress
severity: Low
modules: [projects/ebook-generator/architecture/module-map.md]
depends_on: [p6-f03-04-compose-course-book.m1-gathered, p6-f02-17-local-order-makes-the-book.m3-gathered]
milestone: side
repo: knowledge-repo
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-c24486af
claimed_at: 2026-12-30T23:56:41+0530
branch: 
review_round: 0
review_lines: 1
---

# p6-f03-04-compose-course-book.m2-module-map-row — Module map row `layout`: compose takes the pictures

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p6-f03-04-compose-course-book.m1-gathered` AC1, moved here by the coordinator on 2026-12-30: `module-map.md` was
held by `p6-f02-17-local-order-makes-the-book.m3-gathered`, so the m1 card could not edit it. Row 3 (`layout`) still
reads `compose(content, format) → RenderInput`; the code takes `compose(content, format, pictures?)`.

## Acceptance criteria

- [ ] AC1 — Given `architecture/module-map.md` row 3, then it reads `compose(content, format, pictures?) → RenderInput`,
  matching `src/modules/layout/index.ts` at the app master after the m1 card's merge, and the file stays at most 300 lines.
- [ ] AC2 — Given the `jobs` and `app` rows, then `jobs` names the exported `DEFAULT_POLLING_SECONDS` (the default
  `createJobs` polling interval) and `app` says compositions are kept on `globalThis` and that under `next dev` a
  reload stops every other kept one (p6-f02-17-local-order-makes-the-book.m3-gathered round 1 Low 1).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/architecture/module-map.md` §Modules row 3 | the row |

## Out of scope

Any row but `layout`, `jobs` and `app`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist.

## Review

- Round 1: pending

## Handoff log

- 2026-12-30 coordinator: filed from `p6-f03-04-compose-course-book.m1-gathered` AC1 (owner-delegated 2026-12-30: recommended option).
- 2026-12-30 coordinator: AC2 added from p6-f02-17...m3-gathered round 1 Low 1 (map drift, same file).
- coordinator 2026-12-30: folded into p6-f03-10-attempt-makes-book.m1-gathered (AC1 and AC2 done there, read against app master: `layout.compose(content, format, pictures?)`, `jobs` `DEFAULT_POLLING_SECONDS`, `app` compositions kept on `globalThis`, a dev reload stops every other kept one). The coordinator will close this card.
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: claimed.

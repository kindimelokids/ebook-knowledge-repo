---
id: p6-f02-17-local-order-makes-the-book.m2-gathered
title: "Local order: two live copies of composition.ts, AC2's short wait, recheckOnce's accepted race, the translate=no skip"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/app/composition.ts, ebook-app/test/orders-local-make.test.ts, ebook-app/src/modules/orders, ebook-app/test/helpers/rendered.ts]
depends_on: [p6-f02-17-local-order-makes-the-book.m1-gathered]
milestone: A
repo: ebook-app
severity: Medium
source: review of p6-f02-17-local-order-makes-the-book.m1-gathered round 1, 2026-12-30 (findings 2-5)
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-30T17:37:42+0530
branch: card/p6-f02-17-local-order-makes-the-book.m2-gathered
created: 2026-12-30
---

# p6-f02-17-local-order-makes-the-book.m2-gathered — Local order: review leftovers of m1

## INDEX
1. [Coordinator note](#coordinator-note)
2. [Goal](#goal)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Coordinator note

**AC1 (finding 2) goes first.** It is a latent "Make my book" failure after the first download: in the built app the PDF
route and the pages each have their own live copy of `composition.ts`, so the first download stops the pages' web `jobs`
instance, which "Make my book" goes on using. Nothing fails today only because pg-boss `send` still works after `stop`.
Schedule this card ahead of the other milestone A cards that touch `composition.ts`.

## Goal

Gathered follow-up (`review-loop.md` §Follow-up cards). Source: review of `p6-f02-17-local-order-makes-the-book.m1-gathered`
round 1 (FAIL), findings 2-5, verbatim on its card's §Review. Finding 1 (High) was fixed in that card's round 1 fix.

## Acceptance criteria

Each AC gets a test named after it that fails before the change and passes after it.

- [ ] AC1 — Finding 2 (Medium), verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | src/app/composition.ts:25-37 (comment: "One copy of this file is live at a time (the app's routes share it)") | That premise is false in the built app. `next build` (Turbopack) gives the PDF route its own runtime, `.next/server/chunks/[turbopack]_runtime.js`, with its own copy of composition.ts (module 5079). Pages and the server actions (`server-reference-manifest.json`, worker `app/new/page`) use `chunks/ssr/[turbopack]_runtime.js`, with module 10844. `globalThis` is shared between them. | In `npm run start:local` (I expect `next dev` too; not run): render /new so the pages copy composes, then make the first download from `/library/versions/<id>/screen.pdf`. Loading the route's copy stops the pages' live web `jobs` instance, and /new's "Make my book" goes on using it. I found no user-visible failure today. On a scratch copy, `generation.start` on a stopped web `jobs` still enqueued: a job row was created, because pg-boss `send` uses the caller's db and its cached queue. This is latent: if pg-boss refuses `send` after `stop`, or the web's `jobs` takes on a periodic duty, every "Make my book" after the first download would fail until restart. |

- [ ] AC2 — Finding 3 (Medium), verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | test/orders-local-make.test.ts (`m1 AC2`, the 1.5 s wait) and src/modules/jobs/adapters/pg-boss/index.ts:108 | The half of the test claiming "no web process runs an attempt" waits 1.5 s. The adapter polls every `pollingIntervalSeconds ?? 2` seconds. | If `jobs` later ran handlers for the `web` role, the job could still be `running` with no attempt after 1.5 s, so the guard would miss the very regression finding 2 describes. The `Object.keys(web.generation)` half is sound, and the card's AC2 explicitly allows the narrower fix. |

- [ ] AC3 — Finding 4 (Low), verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Low | src/modules/orders/orders.ts:233-236 (`recheckOnce`) | The re-read reuses the kept outcome only when `state === 'open'`. | Request B reads the row before A keeps its outcome. B's `decide`/`tiers()` then finishes after A's run has settled and A's tx has accepted the order. B starts a new run, sees `accepted`, and makes a second paid `checkTopic` before its tx answers `{orderId}`. The window is a few milliseconds and the cost is the same as the original Low. |

- [ ] AC4 — Finding 5 (Low), verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Low | test/helpers/rendered.ts:35 | The narrowed skip still passes any marked token that contains `/` or `_`. | `<code translate="no">and/or</code>` would be skipped by the "no English" check. Only `AI_LIVE=on` and `.env.local` are marked in src (order-form.tsx:34-41), so nothing passes today. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f02-17-local-order-makes-the-book.m1-gathered.md` §Review, §Handoff log | the findings in context; AC5's design and its test seam |
| `architecture/module-map.md` §Modules (rows `orders`, `generation`, `jobs`, `app`) | interfaces |
| `ebook-app/src/app/composition.ts`, `ebook-app/src/modules/orders/orders.ts`, `ebook-app/test/helpers/rendered.ts` | the code the findings name |

## Out of scope

- A change in `jobs` (for example to make `send` refuse after `stop`): `jobs` is not this card's module. If AC1's fix
  needs one, record it in the handoff log and release to `todo/` for a re-cut.
- The module map's update (see `done/p6-f02-17-local-order-makes-the-book.m1-gathered.md` §Note for the architect).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-29c28627 (fixer of `p6-f02-17-local-order-makes-the-book.m1-gathered` round 1,
  coordinator's word): seeded from round 1's findings 2-5. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: claimed.

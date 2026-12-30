---
id: p6-f02-05a-order-draft-kept.m2a-server-entry-map-rule
title: "Module map: a module whose index re-exports .tsx screens may have one .tsx-free server.ts for Node-only processes"
phase: 6
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/architecture/module-map.md]
depends_on: [p6-f02-05a-order-draft-kept.m1-gathered]
milestone: side
repo: knowledge-repo
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2026-12-31T00:46:05+0530
branch: 
review_round: 1
review_lines: 1
---

# p6-f02-05a-order-draft-kept.m2a-server-entry-map-rule — Map rule for a .tsx-free server entry

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: re-cut of `p6-f02-05a-order-draft-kept.m2-worker-orders-index`, whose implementer stopped under its stop rule
(2026-12-31 handoff log): Node with no `.tsx` hook cannot load `orders/index.ts` while it re-exports the screens, so the
worker cannot keep map rule 1 ("only `index.ts`"). Re-cut owner-delegated 2026-12-31 (recommended option). After this card
the map allows one `.tsx`-free public entry, `server.ts`, for such a module, so the m2 code card can build it and the worker
can import it without breaking rule 1.

## Acceptance criteria

- [x] AC1 — Given `architecture/module-map.md` §Rules every module keeps, rule 1, then it reads that another module's
  files are reached only through its `index.ts`, except that a module whose `index.ts` re-exports `.tsx` screens may have
  **one** `server.ts`: the `.tsx`-free subset of that index (it imports no `.tsx` file, directly or through another file),
  which the index re-exports, so both entries share one implementation of each function (one `setup`). Rule 1 names who may
  import `server.ts`: Node-only processes that run with no `.tsx` hook (the worker's start-up); every other importer still
  uses `index.ts`. A reader can tell from rule 1 alone whether an import of `<module>/server.ts` breaks it.
- [x] AC2 — Given rule 10, then it says the same of `server.ts` as of `index.ts` for a module that has one: `server.ts`
  loads under plain `node` with no `.tsx` hook (the worker's case), while `index.ts` still loads under `node --test`
  through ADR 0010's `.tsx` hook. Rule 10 no longer reads as if every `index.ts` loads without a hook.
- [x] AC3 — Given the `orders` row (§Modules, row 7), then its interface names `server.ts` as orders' `.tsx`-free entry:
  what it exports (`setup`, `createOrders`, `eraseUser`, `parseForm` and the exported types; no screen), that `index.ts`
  re-exports `./server.ts` plus the screens `OrderFormScreen`, `OrderScreen`, `GoOn`, `MakeBook`, and that the worker's
  start-up (`src/instrumentation.ts` `NATIVE_FILE`) imports `orders/server.ts`, built by
  `p6-f02-05a-order-draft-kept.m2-worker-orders-index` (planned, not yet built: say so).
- [x] AC4 — `architecture/module-map.md` stays at most 300 lines (it is 299 at this card's creation): room is made by
  tightening wording inside the rows and rules this card edits, never by dropping a fact; no other file is edited.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/board/todo/p6-f02-05a-order-draft-kept.m2-worker-orders-index.md` §Handoff log (the 2026-12-31 implementer line) | why the rule changes, and the exports the server entry holds |
| `projects/ebook-generator/architecture/module-map.md` §Rules every module keeps (rules 1, 7, 10) and §Modules row 7 (`orders`) | the text this card amends |
| `projects/ebook-generator/adr/0010-test-tooling.md` §Decision (the `.tsx` hook) | what rule 10's hook is; read only, not edited |

## Out of scope

- Any code: the `server.ts` file, `index.ts`, `NATIVE_FILE` and the worker test are the m2 code card's.
- A `server.ts` for any module but `orders`: the rule allows it, no other row names one.
- ADR 0010: unchanged; if the rule turns out to need an ADR change, stop and record it in the handoff log.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map card) on 2026-12-31, 0 items fixed.

## Review

- Reviewer agent: `reviewer-architecture`. Author: `architect`.
- Round 1: pending

## Handoff log

- 2026-12-31 planner: created by the re-cut of `p6-f02-05a-order-draft-kept.m2-worker-orders-index` (its implementer's
  suggested re-cut, owner-delegated 2026-12-31: recommended option). The m2 code card depends on this one. No todo,
  in-progress or review card holds `module-map.md` at creation. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851 (architect): module-map.md rule 1 (one `.tsx`-free `server.ts` per module whose index re-exports `.tsx` screens; only Node-only processes with no `.tsx` hook import it), rule 10 (index under `node --test` with ADR 0010's hook; `server.ts` under plain `node`), `orders` row (its entries, planned by the m2 card) and the header provenance line. 300 lines; no fact dropped; ADR 0010 needs no change. Ready for review.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: released to review/ (round 1). rule 1, rule 10 and orders row amended for orders/server.ts; map at 300 lines

---
id: p6-f02-recut-05
title: "Re-cut p6-f02-05 onward: who builds the orders base and the refused-topics list"
phase: 5
agent: planner
reviewer: reviewer-plan
status: in-progress
modules: [projects/ebook-generator/plans/feature-02-order.md, projects/ebook-generator/board/todo, projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/module-map-surface.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-c8968afb
claimed_at: 2026-12-29T17:57:19+0530
branch: 
created: 2026-12-29
---

# p6-f02-recut-05 — Re-cut p6-f02-05 onward

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

On 2026-12-29 the implementer of `p6-f02-05-topic-refusal-on-form` stopped before writing any code (its handoff log). There were two reasons:
- AC3 needs a list of the refused categories from `content-policy`. No such function exists or is mapped, and the card does not hold that module.
- `orders` has only the form screen. No card visibly builds the orders base: `createOrders`, `draft`, the `orders_orders` table with its account-deletion row, and `db.connect`/`setup` at app start-up.

Later cards and the test suites assume the base exists: `p6-f02-07`, which is in progress (billing), and the cards from `-09` to `-11`, plus `tests/f02-pay` and `tests/f02-quote`.

## Acceptance criteria

- [ ] AC1. Name one card that builds the orders base. That is either a new card or a re-cut `p6-f02-05`, with exact ACs, modules and `depends_on`. It must be sized so one implementer session can finish it. Every later f02 card's `depends_on` must route through it.
- [ ] AC2. Add a read function such as `refusedTopics(lang)` to `content-policy`. Record it in the module map, in its row and on the surface page, with a rejected alternative. Name a card that builds it, holding `ebook-app/src/modules/content-policy`.
- [ ] AC3. Module exclusivity is checked. No two cards that can run at the same time hold the same module. That includes `p6-f02-07` (in progress: package.json, db, jobs, billing) and the cards waiting on `ebook-app/test`: `p6-f02-06...m1`, `p6-f03-book-model-version-time`, `p6-f03-01...m1`, `p6-f02-02...m3` and `p6-f04-01...m2`. Record the safe order.
- [ ] AC4. Check whether `p6-f02-07` needs `createOrders` to pass its share of `tests/f02-pay`. If it does, record what 07 should do now: stop and wait, or pass its billing-only tests and record the rest. Add a dated note to 07's handoff log.
- [ ] AC5. Update the f02 plan's phase table and exclusivity rows. Every changed card gets a dated log note.

## Files to load

| File | Why |
|---|---|
| `plans/feature-02-order.md` | the plan |
| `board/todo/p6-f02-05-topic-refusal-on-form.md` | the stop report |
| `board/todo/p6-f02-0[8-9]*`, `-1[0-5]*`, `board/in-progress/p6-f02-07*` | the later cards |
| `architecture/module-map.md`, `module-map-surface.md` | the orders and content-policy rows |

## Out of scope

- Writing code.

## Pre-flight

- [ ] Walked `factory/agents/reviewer-plan.md`'s checklist, with an AC-to-evidence table.

## Review

- Round 1:
- Round 2:

## Handoff log

- 2026-12-29 coordinator: seeded after `p6-f02-05` stopped. Owner-delegated: recommended option (a planner re-cut, not an ad-hoc module grab).
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: claimed.

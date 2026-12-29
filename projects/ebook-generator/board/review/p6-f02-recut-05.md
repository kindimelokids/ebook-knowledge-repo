---
id: p6-f02-recut-05
title: "Re-cut p6-f02-05 onward: who builds the orders base and the refused-topics list"
phase: 5
agent: planner
reviewer: reviewer-plan
status: review
modules: [projects/ebook-generator/plans/feature-02-order.md, projects/ebook-generator/board/todo, projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/module-map-surface.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-c8968afb
claimed_at: 2026-12-29T17:57:19+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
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

- [x] AC1. Name one card that builds the orders base. That is either a new card or a re-cut `p6-f02-05`, with exact ACs, modules and `depends_on`. It must be sized so one implementer session can finish it. Every later f02 card's `depends_on` must route through it.
- [x] AC2. Add a read function such as `refusedTopics(lang)` to `content-policy`. Record it in the module map, in its row and on the surface page, with a rejected alternative. Name a card that builds it, holding `ebook-app/src/modules/content-policy`.
- [x] AC3. Module exclusivity is checked. No two cards that can run at the same time hold the same module. That includes `p6-f02-07` (in progress: package.json, db, jobs, billing) and the cards waiting on `ebook-app/test`: `p6-f02-06...m1`, `p6-f03-book-model-version-time`, `p6-f03-01...m1`, `p6-f02-02...m3` and `p6-f04-01...m2`. Record the safe order.
- [x] AC4. Check whether `p6-f02-07` needs `createOrders` to pass its share of `tests/f02-pay`. If it does, record what 07 should do now: stop and wait, or pass its billing-only tests and record the rest. Add a dated note to 07's handoff log.
- [x] AC5. Update the f02 plan's phase table and exclusivity rows. Every changed card gets a dated log note.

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

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29, with an AC-to-evidence table; 2 items fixed
  (05a had 9 criteria and 05 had 6: cut to 5 each). `known-issues-rule.sh` and `gate-records.sh` pass.

| AC | Evidence |
|---|---|
| AC1 | `board/todo/p6-f02-05a-order-draft-kept.md`: the orders base (`setup`, `createOrders`, `orders_orders`, `draft` with the check, `eraseUser`, the web start-up's `db.connect` and `setup()` calls), 5 criteria, modules `orders`, `src/instrumentation.ts`, `test`, depends on `01.f1-no-word-outside-t` and `02` (both done); a drift split named in its log. Routing: 05 → 05a, and 08 → 05, 09 → 08, 10 → 09, 11 → 07 + 10, 12/13 → 11, 14 → 12 + 13, 15 → 13 + 14, so every later f02 card reaches 05a (08's log notes it). `p6-f04-01…m2` also depends on 05a |
| AC2 | map row `content-policy`: `refusedTopics(lang) → [{category, reason}] \| {error: 'invalid-input', field: 'lang'}`, three rejected alternatives; surface §Routes row `/refused-topics`; built by `board/todo/p6-f02-05b-refused-topics-read.md` (modules `content-policy`, `test`) |
| AC3 | plan §Module exclusivity map: rows `m/orders`, `m/content-policy`, `src/instrumentation.ts`, `ebook-app/test` and the "Re-cut check" paragraph with the safe order on `ebook-app/test`. 05a and 05b share nothing with 07 (package.json, db, jobs, billing); 05a vs `p6-f04-01…m2` share `instrumentation.ts` and `test` and are ordered by `depends_on`; 05b vs `…m2` share `content-policy` and `test`, held apart by `claim.sh` (exact-string match, `lib.sh` `module_holder`); every new card lists `ebook-app/test`, never a file under it |
| AC4 | 07 does **not** need `createOrders`: in ebook-app master `631e716`, `tests/f02-pay` `billing-pay`, `billing-events`, `billing-invariants` and `jobs` (+`helpers/boot-entry.ts`) build `lazyWorld([... 'billing', 'jobs', 'catalog', 'db'])` or `{jobsOnly: true}`; only `orders-pay` and `worker-kill` pass `{orders: true}` (`support.ts` `WHERE.orders` names `p6-f02-11`). Dated note in `board/in-progress/p6-f02-07-per-book-payment.md`, pushed first (`4a37229e`): go on, record those two files as expected red |
| AC5 | plan §Phase table (05a phase 3, 05b phase 4, 05 phase 5, 08-15 renumbered 6-12; `test` and `src/instrumentation.ts` in the modules column), exclusivity rows, Risk 15, re-cut known-issues accounting (20 lists), §Cards produced. Dated log notes on `p6-f02-05`, `-07`, `-08`, `-11` (`src/instrumentation.ts` added to `modules:`), `p6-f04-01…m2` (`depends_on` + 05a); new cards 05a, 05b carry their creation note |

Owner-delegated 2026-12-29: recommended option, each (plan Risk 15): the three-card re-cut; `draft`'s refusal shapes;
`refusedTopics` module-level, reason only; the page path `/refused-topics`; start-up refuses without `DATABASE_URL`;
the safe order on `ebook-app/test`; 07 goes on.

## Review

- Round 1:
- Round 2:

## Handoff log

- 2026-12-29 coordinator: seeded after `p6-f02-05` stopped. Owner-delegated: recommended option (a planner re-cut, not an ad-hoc module grab).
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (planner): done, to review. Wrote 05a and 05b, re-cut 05, noted 07 (AC4, pushed first), 08, 11, `p6-f04-01…m2`; map rows `content-policy` and `orders`, surface `/refused-topics`; plan table, exclusivity, Risk 15, accounting. No code.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to review/ (round 1). planning done; reviewer-plan next

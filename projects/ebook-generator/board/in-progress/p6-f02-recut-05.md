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

- Round 1: FAIL, 2026-12-29 (fresh `reviewer-plan`, Opus 5.5 at `high`), verbatim:

  ````
  VERDICT: FAIL

  | # | Severity | File:line | Finding | Concrete failure |
  |---|----------|-----------|---------|------------------|
  | 1 | High | board/todo/p6-f02-05a-order-draft-kept.md:63-66 (AC5, "without `DATABASE_URL` it refuses to start"); plans/feature-02-order.md:217 (Risk 15 sub-choice) | The start-up refusal applies in every mode, `APP_MODE=local` included. That contradicts accepted ADR 0002 Decision 1 ("three local processes, one command") and Decision 6 ("Postgres on this Mac comes from `embedded-postgres` ... started by the same command; any Postgres 17 reached by `DATABASE_URL` works in its place"). Risk 15 records the choice with no options weighed and does not mention the ADR. `p6-f04-01…m2` AC1 also says "Local work is never blocked". | `.env.local` is git-ignored, so card worktrees do not have it. In a card worktree or a fresh checkout, `npm run dev` (`APP_MODE=local next dev`) exits with a message naming `DATABASE_URL`. A developer cannot open `p6-f02-05`'s form locally without first starting a Postgres and wiring it up by hand, which the ADR says is never needed. Tests are not affected: `startApp` passes its own database, the stand-in refusal still comes first for `startup-refusal.test.ts`, and the in-process `instrumentation.test.ts` amendment is named. |
  | 2 | High | plans/feature-02-order.md:168-173 ("The other lists name none of these modules beyond what the plan loaded"); board/todo/p6-f02-05-topic-refusal-on-form.md:77 ("no section of any other list is tagged with them") | Both claims are false. Under §Finding every list, sections whose tags name `orders` or `app` (modules the re-cut schedules) were neither loaded nor listed as skipped: `known-issues-architecture.md` §9 (INDEX :18 names `orders`), §10 (:169), §15 (`app`, :284); f03 §p5-02 round 1/round 2 (:174, :191); f04 §p5-03 round 1/round 2 (:167, :190); f05 §p5-04 round 1, round 2, f1 (:133, :153, :168); f08 §p5-06 round 1 (:95); f09 §p5-05 round 1/round 2 (:178, :198); f11 §p5-09 round 1 (:123). Plan precedent: `p5-01` round 1 finding 2, the same omission, was High. | Example: f05 §p5-04-plan-f05-book-types round 2, finding 5 (tagged `ai-text`, `orders`). It notes that the topic check runs on a draft before an off-sale type is refused, so each try spends an `ai-text` call. This is exactly the `draft` behaviour 05a builds. The plan neither carries nor drops it, so 05a is built without anyone deciding it. |
  | 3 | Medium | board/todo/p6-f02-05a-order-draft-kept.md:64-65 (AC5 "`setup()` of every module on master that exports one ... (`metering`, `catalog`, `content-policy`, `orders`)") vs §Out of scope ("`billing.setup()` at start-up → `p6-f02-11`") | The AC lists the modules but also states a rule ("every module on master"). Those two disagree once `p6-f02-07`, which runs at the same time, merges `billing` (it exports `setup`). | If 07 merges first, a literal reading makes 05a call `billing.setup()`, which Out of scope gives to 11, and the reviewer has to pick a side. |
  | 4 | Medium | board/todo/p6-f02-05a-order-draft-kept.md:63-64 (AC5); map row `db` (module-level `connect` state) | Not verified (I did not run Next). Next.js compiles `instrumentation.ts` separately from route code. A module-level singleton such as `db`'s `open` may then exist twice, so a connection opened in `register` may not be visible to a route. AC5's only test is an in-process `register()` call, which cannot show this. | If so, 05a passes, and `p6-f02-05`'s first route call to `orders.draft` throws "The database is not connected". That is found one card late, in a card that does not hold `src/instrumentation.ts`. |
  | 5 | Medium | board/todo/p6-f02-05a-order-draft-kept.md:46-51 (AC1 "as `tests/f02-quote/support.ts` builds it"), :71-82 (Files to load) | AC1 and AC2 use `tests/f02-quote/support.ts` and `tests/f02-pay` (invariant 5, `support.ts` `makeOrders`) as the contract, but neither file is in Files to load. `implementer.md` says "Load nothing else". `newOrders` calls `createOrders(...)` without `await`. | An `async createOrders` passes 05a's own tests and the awaiting f02-pay harness. f02-quote's `newOrders` then reads `o.draft` off a Promise, and `price-held` fails with "orders.draft is not implemented (p6-f02-09)". This is found at 09, which then has to change 05a's code. |
  | 6 | Medium | board/todo/p6-f02-05a-order-draft-kept.md:66-69 (AC5 `startApp` gives a throwaway Postgres) | Work that is in scope but not named: `test/server-helper.test.ts` AC1 requires that a `startApp` nobody stops neither hangs the run nor outlives it (`leak-probe.ts`). With AC5, each of the 7 `startApp` callers also starts an `embedded-postgres` child in the test process. With the base, the start-up and this, the card is at the top of one session. The split path in its log is the only safeguard. | `leak-probe.ts` never calls `stop()`. If the Postgres child it started keeps the probe's event loop alive, the server-helper test times out (150 s) and `npm test` goes red, discovered mid-card. |
  | 7 | Medium | board/todo/p6-f02-11-pay-accepts-order.md:8, :98 | `src/instrumentation.ts` is added to `modules:` and its work is described only in a log note ("No criterion changed"): `billing.setup()`, `jobs.start()` for the web process, and a worker entry that calls `p6-f04-01…m2`'s guard. Map §Files no module owns lets a card edit that file "only when its Acceptance criteria name the file". 11's `depends_on` does not include `p6-f04-01…m2`, whose exported guard the note tells 11 to call. | 11's implementer either edits a file no AC names (a code-review finding against the map), or leaves out the web `jobs.start()` and webhook enqueues fail. If 11 is claimed before `…m2` is done, there is no guard to call. |
  | 8 | Medium | plans/feature-02-order.md:217 (Risk 15 sub-choices); architecture/module-map.md:61 (`draft` answers) | `refusedTopics` comes with three real rejected alternatives. `draft`'s refusal shapes (`{refused: 'topic', category, reason, orderId}`, `'check-unavailable'`, `'not-found'`) and the `DATABASE_URL` refusal are recorded as "the recommended one" with no options weighed, although the Risks header says "with the options weighed". There are no upward edges: `content-policy` → `db`, `orders` → `content-policy`, `app`/start-up → every index. | No failure scenario identified beyond #1. At the owner's bulk review, they cannot see what was traded off for the shape that 05, 08 and 11's routes code against. |
  | 9 | Low | architecture/INDEX.md:9; plans/INDEX.md:8 | The INDEX line counts are stale after this card: `module-map-surface.md` is listed at 86 lines and is now 87; `feature-02-order.md` is listed at 178 and is now 216. `module-map.md` at 295 is correct. | A reader who budgets context from the INDEX underestimates the plan by 38 lines. |
  | 10 | Low | plans/feature-02-order.md:78-87 (Re-cut check) | The list of ready cards holding test paths leaves out `p6-f02-tsconfig-tests.m1-gathered` (`ebook-app/test/tsconfig-include.test.ts`) and `p6-f02-pending-test-suites.m2-gathered` (`ebook-app/test/package-scripts.test.ts`). Both are claimable now. `claim.sh`'s exact-string match does not keep them apart from `ebook-app/test`. Neither 05a nor 05b edits those files today. | No collision now. A later widening of 05a's test work into either file would not be caught by `claim.sh` or by the recorded order. |

  Notes: Reviewed knowledge-repo 171306cb and ebook-app master 631e716 read-only. Held: 05a is the one orders-base card and its ACs match f02-pay and f02-quote needs (listFor correctly to 11); AC4 right (only orders-pay and worker-kill build {orders: true}); no two concurrently claimable cards share a module string; depends_on acyclic, 05, 08-15 and …m2 reach 05a; known-issues-rule.sh and gate-records.sh exit 0; every changed file at most 300 lines. Finding 4 unverified.
  ````

- Round 2:

## Handoff log

- 2026-12-29 coordinator: seeded after `p6-f02-05` stopped. Owner-delegated: recommended option (a planner re-cut, not an ad-hoc module grab).
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (planner): done, to review. Wrote 05a and 05b, re-cut 05, noted 07 (AC4, pushed first), 08, 11, `p6-f04-01…m2`; map rows `content-policy` and `orders`, surface `/refused-topics`; plan table, exclusivity, Risk 15, accounting. No code.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to review/ (round 1). planning done; reviewer-plan next
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to in-progress/. round 1 FAIL; fixing Highs 1-2, Mediums 3-8, Lows 9-10 (coordinator)

---
id: p6-f02-map-sync-2
title: "Bring the module map level with what the pay suite and the built modules assume (second round)"
phase: 6
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/module-map-surface.md, projects/ebook-generator/architecture/known-issues-architecture.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-c8968afb
claimed_at: 2026-12-29T16:42:18+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f02-map-sync-2 — Bring the module map level with what the pay suite and the built modules assume (second round)

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p6-f02-map-sync` brought the map level with `p6-f02-04`'s first suite. The suite's fix card
(`p6-f02-04-pay-tests.f1-refunds-out-and-alert-key`, round 1 PASS) and the cards built since leave five more things the
map does not say. Rule 7 makes each a map change, reviewed as one; `p6-f02-07` and `p6-f02-11` depend on it. Accepted
ADRs are never edited.

## Acceptance criteria

- [x] AC1 — (a) `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key` round 1 finding 1 (Medium), verbatim:
  > | 1 | Medium | tests/f02-pay/support.ts:172-178, :246, :268-279; VERIFY.md:91, :121; p6-f02-05 handoff note (knowledge-repo ab94d0d8) | Open point (a). The suite fixes two public-interface choices that the map does not declare: the name `createOrders({..., contentPolicy})`, and the rule that `draft` itself runs `checkTopic` and keeps the outcome. Map rule 7 makes each a map change, and no card schedules one: 05's ACs did not change. This is a map-sync need. It is not High, unlike p6-f02-03 round 1 High 4: the map's `createOrders({now, catalog, accounts, billing?, ...})` with "later cards add the instances they call" expects such an addition, so nothing in the map is contradicted, and the assumption is written where 05 reads it. The note's second option ("or amend tests/f02-pay/support.ts makeOrders") points 05 at a module its `modules:` does not hold. | 05 picks another name (`policy`; `createContentPolicy` already calls its own instance `ai`), or has the route run the check and hand its result to `draft` (05 AC4: "stored by orders.draft with the form and the check's result"). Then `draft` stores no check, `accept` fails closed as 10 AC5 requires, and all 14 orders-level tests fail for 11 ("did not start a payment"). 11 AC1 breaks until `orders` is renamed. Or 05 follows the note and edits `tests/f02-pay`, an undeclared module, possibly while this chain is still open. |
  Declare, in the `orders` row: the name under which `createOrders` takes the content-policy instance (the suite uses
  `contentPolicy`), and whether `draft` itself runs `checkTopic` and keeps the outcome (the suite assumes it does).
  `p6-f02-05` builds it, so it must find the answer in the map and not in a test's comment.
- [x] AC2 — (b) The map's `orders` row says `p6-f02-11`'s handler calls `billing.refundUnclaimed`, which `p6-f02-07` no
  longer builds: refunds go to `p5-05` (plan `feature-02-order.md` Risk 11; `p6-f09-02-duplicate-and-pending-tests` AC6
  holds its tests). From the same round-1 verdict: "The map's `orders` row still has 11's handler call refundUnclaimed,
  which 07 no longer builds; that is map-sync, not this card." Fix that row (and the `billing` row if it implies 07 builds it)
  so that what `p6-f02-11` builds, a second payment for an accepted order held `unclaimed`, and what `p6-f09-09` adds, the
  call to `refundUnclaimed`, are told apart.
- [x] AC3 — (c) From the same verdict: "Parent scope, not this diff (Out of scope): `orders.listFor`, which orders-pay :33 and
  worker-kill :64, :101 use, is added by p6-f08-05 per its card, so 11 must build it early." Decide whether `listFor`
  moves earlier to `p6-f02-11`, and say so in the map's `orders` row and in the plans' phase tables if they name
  `p6-f08-05` as its builder.
- [x] AC4 — (d) `content-policy`'s new surface, built by `p6-f04-01-dated-disclaimer-wording.m1-gathered` and not yet in the
  map: the refusal `{error: 'invalid-input', field: 'at'}` that `disclaimer` returns for a malformed `at` (it does not
  throw; `{error: 'invalid-input', field: 'kind' | 'lang' | 'effectiveFrom'}` and `{error: 'invalid-text', rule, field}`
  likewise), `draftsInForce(at)`, the `createContentPolicy({ai, now})` signature, and the truncate guard on
  `policy_disclaimers` (a statement trigger; its migration 003). That card's own words: "Map edit (refusal shapes, `at`,
  `draftsInForce`, `{ai, now}`) is map-sync's." and "something must call `draftsInForce` at start-up": say who does.
- [x] AC5 — (e) From `p6-f02-04-pay-tests` round 2, Notes: "the map also says `jobs` may call no module, yet `enqueue` must
  join `db.tx`" and "`db.query` returns nothing for a multi-statement query, and pg-boss's supervision needs those results".
  Settle both before `p6-f02-07`: say in the Allowed calls row whether `jobs` may call `db`, and what `db` offers the
  pg-boss adapter (a raw, multi-statement result, or the adapter's own connection), in `module-map.md` and, if the
  surface file lists `db`, in `module-map-surface.md`.
- [x] AC7 — *(coordinator, 2026-12-29, from `p6-f03-01-write-course-book` round 1 High 1 and Medium 2; the code side, fix
  (a), is the coordinator's: the JSON-schema check `schemaProblem`, `unsupportedKeyword`, `strictSchema` moves into
  `book-model`, which owns the schema, and `ai-text` imports it from there.)* In the map: `ai-text`'s "May call" gains
  `book-model` (rank 2 → 0); `book-model`'s row lists the schema-check functions; `book-model.validate(content)` becomes
  `validate(content, createdAt)` (the year rule needs the version's time), and the map says how `validator.freeChecks`'s
  `schema` check gets `createdAt`; the copyright year is the calendar year at the offset written in `createdAt`, not
  UTC (coordinator decision 2026-12-29, owner-delegated: recommended option), recorded beside the row or in
  `module-map-choices.md`.
- [x] AC6 — Each change is recorded in `known-issues-architecture.md` under this card, and `p6-f02-07` and `p6-f02-11` name
  this card in `depends_on` (done when this card is filed).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `db`, `jobs`, `billing`, `orders`, `content-policy`), §Allowed calls, §Rules every module keeps | AC1-AC5 |
| `projects/ebook-generator/architecture/module-map-surface.md` | the same rows, if it lists them |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §p6-f02-map-sync | where the last round's rulings are |
| `projects/ebook-generator/board/review/p6-f04-01-dated-disclaimer-wording.m1-gathered.md` or its `done/` copy | AC4 |
| `projects/ebook-generator/board/done/p6-f02-04-pay-tests.md` (round 2 verdict, Notes) and `board/review/p6-f02-04-pay-tests.f1-refunds-out-and-alert-key.md` (round 1 verdict) | AC1-AC3, AC5 |
| `projects/ebook-generator/plans/feature-02-order.md` Risk 11; `plans/feature-08-library.md` `p6-f08-05` | AC2, AC3 |

## Out of scope

- Any code. Any edit of an accepted ADR. The provider's signature on the event route (HANDOFF Known gaps).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map card) on 2026-12-29, 1 item fixed:
  the boundary test failed for "the time zone a copyright year is read in" (the `+05:30` offset was written by each
  maker, `generation` and `edits`), so `book-model.versionTime(ms)` now writes it, and a boundary row names `book-model`.
  Responsibility sentences unchanged; `db.raw` returns `db`'s own type, no vendor type; no accepted ADR edited or
  contradicted (A23 follows ADR 0002 Decision 3 and ADR 0006 Decision 1). `known-issues-rule.sh` and `gate-records.sh` pass.

## Review

- Reviewer agent: `reviewer-architecture`, Opus at `high`. Author: `architect`, Opus at `high`.
- Round 1: pending
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: written at the coordinator's request from `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key` round 1 finding 1, `p6-f02-04-pay-tests` round 2 notes and `p6-f04-01-dated-disclaimer-wording.m1-gathered`. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, Opus 5.5 high): AC7 added at the coordinator's request
  (`p6-f03-01` round 1 High 1, Medium 2). Ruled AC1-AC7 from ebook-app master `ebe800b` (read only) and the branches
  `card/p6-f04-01-dated-disclaimer-wording.m1-gathered` `17329f5` (merged at `721b23a` meanwhile) and `card/p6-f03-01-write-course-book` `7de23cc`.
  Map rows `db`, `jobs`, `book-model`, `ai-text`, `content-policy`, `validator`, `billing`, `library`, `orders`, the
  Allowed calls rule and rows, a boundary row; choices A23-A26 (each with what it beat); surface §Settings (the start-up
  draft check). `known-issues-architecture.md` is at 300 lines, so this card's record opens
  `known-issues-architecture-part2.md`: per AC the decision, the rejected alternative, the builder; no suite change.
  Open items routed there: no card for the start-up `draftsInForce` call; pool size UNVERIFIED (07); `p6-f03-02`,
  `-06`, `-10`, `-11` card texts for `createdAt`. Outside `modules:`: `p6-f02-07` `modules:` gains `ebook-app/src/modules/db`
  (it builds `db.raw`), f02 plan row 4 and exclusivity map likewise; f08 plan row 6 and Risk 13 (`listFor` by
  `p6-f02-11`); dated notes on `p6-f02-05`, `-07`, `-11`, `p6-f08-05`, `-06`; architecture/INDEX.md counts.
  `book-model` → `ai-text` (rank 0 → 2) is removed by A24; nothing here adds an upward edge.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to review/ (round 1). AC1-AC7 ruled in the map (A23-A26); record in known-issues-architecture-part2; no suite change

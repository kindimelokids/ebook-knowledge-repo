---
id: p6-f02-map-sync-2
title: "Bring the module map level with what the pay suite and the built modules assume (second round)"
phase: 6
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/module-map-surface.md, projects/ebook-generator/architecture/known-issues-architecture.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-c8968afb
claimed_at: 2026-12-29T16:42:18+0530
branch: 
created: 2026-12-29
review_round: 2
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
- [x] AC8 — *(coordinator, 2026-12-29, from `p6-f02-06-catalog-quote` round 1 High 1)* The map does not say where a tier's
  lowest page count lives, and the five-field `setTier` cannot set it. Coordinator decision 2026-12-29, owner-delegated,
  recommended option: one product-wide constant, 24 (`module-map-surface.md`'s 24-300 range), held in `catalog`, not per
  tier and never from the seed. Record it in the `catalog` row with a rejected alternative (a per-tier column, which
  fails on an unseeded production database), and note that `setTier` has no `minPages` field.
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
  Round 1 fixes walked against the same checklist again on 2026-12-29, 0 more items fixed.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | module-map.md:61 (`orders`: `contentPolicy?`, `draft` runs `checkTopic`, `accept` fail-closed); choices :115 (A26); part2 :24; suites read: ebook-app `tests/f02-pay/support.ts:178`, `tests/f02-quote/support.ts:109` | yes |
| AC2 | module-map.md:55 (`billing`: `claim` 07, `refundUnclaimed` 09-09), :110 (`orders` Subscribes to); part2 :25; `orders-pay.test.ts:215` | yes |
| AC3 | module-map.md:61 (`listFor` built by `p6-f02-11`); plans/feature-08-library.md:55, :219; part2 :26 | yes |
| AC4 | module-map.md:52 (`content-policy`: `{ai, now}`, refusals, `draftsInForce`, triggers 002/003); module-map-surface.md:79 (start-up: web `…m2-gathered` AC1, worker open); choices :109 (A25); part2 :27, :43 | yes |
| AC5 | module-map.md:39 (`db.raw`), :40 (`jobs`), :81 (same-rank edge), :93 (`jobs` (0) row); choices :74 (A23); part2 :28, :44; builder `p6-f02-07` (`modules:` gains `db`) | yes |
| AC6 | `grep '^depends_on' board/todo/p6-f02-07-per-book-payment.md board/todo/p6-f02-11-pay-accepts-order.md` both name this card; part2 records every change | yes |
| AC7 | module-map.md:42 (`book-model`: schema check, `validate(content, createdAt)`, `versionTime`), :49, :98 (`ai-text`), :57 (`validator`: `ctx.createdAt` required, fail-closed), :59 (`library`: `{originRef, createdAt}`), :228, :230 (boundary rows); choices :89 (A24); part2 :29, :45; seeded `board/todo/p6-f03-book-model-version-time.md`, in `p6-f03-10`'s `depends_on` | yes |
| AC8 | module-map.md:46 (`catalog`: lowest page count 24, one constant; `setTier` no `minPages`); choices :122 (A27); part2 :30; `tests/f02-quote/catalog-quote.test.ts:36-46` | yes |
| all | `bash factory/scripts/tests/known-issues-rule.sh`, `bash factory/scripts/tests/gate-records.sh` exit 0; `wc -l` of every edited document ≤ 300, counts in architecture/INDEX.md | yes |

## Review

- Reviewer agent: `reviewer-architecture`, Opus at `high`. Author: `architect`, Opus at `high`.
- Round 1: FAIL, 2026-12-29 (fresh reviewer-architecture, Opus 5.5 high)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | architecture/module-map.md:57 (`validator` row, "without it `schema` is `not-checked`"); module-map-choices.md:89-100 (A24); known-issues-architecture-part2.md:26, :41 | **The content-schema gate now passes when an argument is missing.** AC7 asked how `freeChecks`' `schema` check gets `createdAt`. The ruling makes `ctx.createdAt` optional, and when it is absent the `schema` check is `not-checked`. Under f04 plan Risk 12 (plans/feature-04-validator.md:54, :194), a `not-checked` result never sets `passed` to false. So leaving out one optional field skips `book-model.validate` for the whole book, and nothing reports it. The code it rests on is stricter: on `card/p6-f03-01-write-course-book` `1dc2d36`, `validate(content, createdAt)` reports a `createdAt` problem when that value is not a date-time, so it fails. The map turns that failure into a skip. A24 does not weigh the obvious alternatives: make `createdAt` required in `ctx`; run the schema and table rules anyway and leave only the year rule `not-checked`; or answer `unavailable`. Open item 3 also misses some callers whose card text lacks `createdAt`: `p6-f08-08` AC4 and `p6-f08-03` AC3 (library's raced-kind `freeChecks` call), and `p6-f04-07` (`addVersion`). | `p6-f03-11` AC2 (modules `generation`) calls `validator.freeChecks(content, pageCounts, overflows, {costRef, judgedKinds})` as its card says. TypeScript accepts it because `createdAt` is optional. `schema` comes back `not-checked` and `passed` is true. A generated book that misses a section schema 1.1 requires for its type, has a table row with the wrong number of cells, or carries the wrong copyright year is saved by `addVersion` and delivered. That breaks `p6-f03-06` AC1 and f05 AC31, and every suite stays green because G2 uses valid content. The library's raced-kind path behaves the same until `p6-f08-08` is edited. |
| 2 | Medium | architecture/module-map.md:42 (`book-model` row, `versionTime`); :229 (boundary row); known-issues-architecture-part2.md:26, :41 | **No card builds `versionTime(ms)`.** The map adds `book-model.versionTime(ms)` during pre-flight but names no builder. The `p6-f03-01` fix (`1dc2d36`) does not export it (`git grep versionTime` finds nothing). The part-2 AC7 row assigns only "the move" to `p6-f03-01`. No open card has `book-model` in `modules:`: `p6-f03-10` and `p6-f03-11` hold only `generation`. | `p6-f03-10` needs `versionTime` to stamp `createdAt`. It either stops and is re-cut (claim-protocol §Module exclusivity), or writes `+05:30` inside `generation`, against boundary row :229 ("time zone … `book-model`"). |
| 3 | Medium | known-issues-architecture-part2.md:24 ("start-up call: no card"), :39 (open item 1); module-map-surface.md:79 ("Card: none yet") | **The start-up `draftsInForce` record was out of date when it was committed** (coordinator note). `p6-f04-01-dated-disclaimer-wording.m2-gathered` (todo) AC1 builds the call in `src/instrumentation.ts` `register`. It was seeded at `a5a2bc00`, before this card's `f4a497f7`. That card covers only the web process: its `modules:` hold `content-policy`, `instrumentation.ts` and `test`. The worker-entry half that surface:79 requires has no card, and the record does not say so. The design itself is sound. | Acting on open item 1, the coordinator cuts a second card on `src/instrumentation.ts`. It collides with m2-gathered (`claim.sh` exit 3) or builds the guard twice, while the worker half stays unassigned. |
| 4 | Medium | architecture/module-map.md:227 (boundary row "…or the schema mode sent → `ai-text`") | A24 moves `strictSchema` and `unsupportedKeyword` (the transform for the provider's strict mode) into `book-model`. The boundary row still says that `ai-text` alone owns "the schema mode sent". | A card for a change to the provider's strict-mode rules (for example, a keyword newly supported) is cut with `ai-text` only in `modules:`. The code is in `book-model/schema-check.ts`, so the session has to stop and the card is re-cut. |
| 5 | Medium | board/todo/p6-f02-07-per-book-payment.md `modules:`; plans/feature-02-order.md row 4 and the `m/db` exclusivity row | **Edits outside this card's `modules:`** (which holds only module-map.md, module-map-surface.md and known-issues-architecture.md). One kind has no AC behind it: changing another card's `modules:` front matter and the f02 plan's phase and exclusivity rows. AC5 names only module-map.md and the surface file, and claim-protocol §Module exclusivity leaves re-cutting to the planner. Both edits are recorded (07's log, this card's log). The other edits are allowed or harmless: the f08 plan's row 6 and Risk 13 (AC3 asks for them); module-map-choices.md (AC7 names it); part 2 and INDEX.md (follow from the 300-line rule); dated notes on 02-05, 02-11, 08-05 and 08-06 (log lines only, recorded). | No failure scenario identified: 07 is unclaimed and no other open card holds `ebook-app/src/modules/db`. The standard is still broken. |
| 6 | Medium | board/review/p6-f02-map-sync-2.md:92-98 (Pre-flight) | The AC-to-evidence table that review-loop.md:78 requires is missing. Pre-flight has a single ticked line. | The reviewer has to find the evidence for each AC instead of checking it. |
| 7 | Low | known-issues-architecture-part2.md:3 ("reached 300 lines"); known-issues-architecture.md:6 ("Full at 300 lines"); card handoff log ("is at 300 lines") | The file has 293 lines (292 before this card). Splitting was still right, because this record would have pushed it past 300. | A stated figure does not match a re-run. |

Notes: Suite fit by reading: tests/f02-pay and tests/f02-quote pass unchanged under every ruling (contentPolicy? matches support.ts:178/:246; f02-quote support.ts:109 passes none and never calls accept; listFor used at orders-pay:33, worker-kill:62/:91; second payment may be unclaimed, orders-pay:215; db.raw harmless, support.ts:57 checks five members). Every ruling has a real rejected alternative. No upward edge; ai-text(2) to book-model(0) legal, book-model imports nothing outside itself on the branch; jobs to db agrees with ADR 0002 Decision 3 and ADR 0006 Decision 1. db.raw never inside db.tx, no new injection surface, pool sizing open (UNVERIFIED, carried by 07). Year rule matches validate on 1dc2d36. AC2 refundUnclaimed builder p6-f09-09 exists. content-policy row matches master 721b23a. Every file at most 300 lines with an INDEX, counts right; known-issues-rule.sh and gate-records.sh exit 0. Scope: f4a497f7, beb84fa2, 353da891 plus ebook-app read-only. pg-boss internals not checked locally (rests on A23's cited run).
````

- Round 2: PASS, 2026-12-29 (fresh reviewer-architecture, Opus 5.5 high)

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | architecture/module-map.md:57 (`validator` row); plans/feature-04-validator.md:54; plans/feature-03-generation.md:68; known-issues-architecture-part2.md:45 (open item 3) | **The fail-closed ruling is in the text, but the signature still says optional.** The row says "`ctx` and its `createdAt` are **required**" yet keeps `freeChecks(content, pageCounts, overflows, ctx?)`. The same row also keeps the general rule "a check missing its input is `not-checked`", and `schema` is now the only stated exception to it. The two plans that the builder cards load were not brought level. The f04 plan row still has `ctx?` with no `createdAt`, and the f03 plan row has the 3-argument call. Open item 3 sends only card texts to the coordinator, not the plans. Neither the map nor the choices has a path where a missing `createdAt` gives `not-checked` or passes, so round 1 High 1 is closed. | `p6-f03-06` types `ctx?` from the map signature. `p6-f03-11` then calls `freeChecks` without `ctx`, as its AC text still says, and it compiles. At run time `schema` fails on every attempt (fail-closed, so no bad book is delivered). All 4 attempts are spent and the order ends refunded until someone finds the handoff note. The type-level guard the decision meant to give is lost. |
| 2 | Medium | architecture/module-map.md:109 (`generation` (6) "May call"); module-map-choices.md:93-96 (A24); module-map.md:230 (boundary row) | A24, the boundary row and `p6-f03-10`'s new `depends_on` all have `generation` call `book-model.versionTime(ms)`. `generation`'s Allowed calls row does not list `book-model`, and `edits` (7) does. The table is treated as the complete list: AC7 itself had to add `book-model` to `ai-text`'s row. | The `p6-f03-10` implementer imports `versionTime`. The code reviewer checks imports against row :109 and raises a finding, so the card stops for a map change. Or the implementer goes by the row and writes `+05:30` inside `generation`, which is what boundary row :230 forbids. |
| 3 | Medium | known-issues-architecture-part2.md:43 (open item 1), :27 (AC4 row); module-map-surface.md:79 ("the worker entry, none yet") | **Round 1 Medium 3 is back in a smaller form: the record does not point at the card that now holds the worker half.** `p6-f04-01-dated-disclaimer-wording.m2-gathered` AC6 (the worker-process half) was added at `ad8a41ab` (17:01:32), before the fix commit `6daba0ff` (17:05:51). The record still says the worker entry "has no card" and tells the coordinator to add it to that card. | The coordinator acts on open item 1 and adds a second worker AC to m2-gathered. Or the person who builds the worker entry reads surface :79, decides the guard has no owner, and builds a second one instead of calling AC6's exported function. |
| 4 | Medium | board/todo/p6-f03-book-model-version-time.md:8-9; board/todo/p6-f05-01-write-case-book.md `modules:`/`depends_on` | The new card and `p6-f05-01` both hold `ebook-app/src/modules/book-model`, and both depend only on `p6-f03-01`. Once `p6-f03-01` closes, both can be claimed at the same time, which claim-protocol §Module exclusivity says the planner must never allow. | `claim.sh` refuses the second claim with exit 3. If `p6-f05-01` (the whole case-book writer) is claimed first, `versionTime` waits behind it, and so does `p6-f03-10` (generation) and the rest of the f03 chain after it. |
| 5 | Low | known-issues-architecture-part2.md:10 (INDEX "17 card texts"); card handoff log ("all 17 `board/todo` cards") | Open item 3 lists 18 cards (17 callers plus `p6-f03-10`, the stamper), and all 18 got the note. | A stated count does not match the list next to it. |

Notes: Round 1 closed or routed: High 1 fail-closed in map :57, A24 :97-103, part2 :29; all 17 caller cards carry the note (spot-checked p6-f03-02, -06, -11, p6-f04-07, p6-f08-08, p6-f12-01). Mediums 2, 4, 6 and Low 7 fixed; Medium 5 recorded as coordinator-sanctioned; Medium 3 reworded (see finding 3). AC8 holds against ebook-app read-only (catalog-quote.test.ts:36-56 accepts 24 and refuses 23 for both tiers; :178-181 unseeded Standard accepts 100 pages, evidence for a constant; :191, :218 tier() without minPages); setTier keeps five fields; surface keeps 24-300; billing-invariants 24 or more. Suites still fit by reading. No upward edge. version-time card sound apart from finding 4; p6-f03-10 depends on it. Every document at most 300 lines with an INDEX; counts match (295, 86, 166, 293, 59); both scripts exit 0. Not run in ebook-app; catalog branch code not read.
```


Closure: Passed; findings 1-5 fixed at closure (coordinator-sanctioned)

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: written at the coordinator's request from `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key` round 1 finding 1, `p6-f02-04-pay-tests` round 2 notes and `p6-f04-01-dated-disclaimer-wording.m1-gathered`. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, Opus 5.5 high): AC7 added at the coordinator's request
  (`p6-f03-01` round 1 High 1, Medium 2). Ruled AC1-AC7 from ebook-app master `ebe800b` (read only) and the branches
  `card/p6-f04-01-dated-disclaimer-wording.m1-gathered` `17329f5` (merged at `721b23a` meanwhile) and `card/p6-f03-01-write-course-book` `7de23cc`.
  Map rows `db`, `jobs`, `book-model`, `ai-text`, `content-policy`, `validator`, `billing`, `library`, `orders`, the
  Allowed calls rule and rows, a boundary row; choices A23-A26 (each with what it beat); surface §Settings (the start-up
  draft check). `known-issues-architecture.md` had 292 lines and this card's record would take it past 300, so the record opens
  `known-issues-architecture-part2.md`: per AC the decision, the rejected alternative, the builder; no suite change.
  Open items routed there: no card for the start-up `draftsInForce` call; pool size UNVERIFIED (07); `p6-f03-02`,
  `-06`, `-10`, `-11` card texts for `createdAt`. Outside `modules:`: `p6-f02-07` `modules:` gains `ebook-app/src/modules/db`
  (it builds `db.raw`), f02 plan row 4 and exclusivity map likewise; f08 plan row 6 and Risk 13 (`listFor` by
  `p6-f02-11`); dated notes on `p6-f02-05`, `-07`, `-11`, `p6-f08-05`, `-06`; architecture/INDEX.md counts.
  `book-model` → `ai-text` (rank 0 → 2) is removed by A24; nothing here adds an upward edge.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to review/ (round 1). AC1-AC7 ruled in the map (A23-A26); record in known-issues-architecture-part2; no suite change
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to in-progress/. round 1 FAIL: fix High 1, Mediums 2-6, Low 7
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, Opus 5.5 high): round 1 FAIL fixed, per the coordinator's
  message. High 1: `ctx.createdAt` required, a missing or malformed one fails `schema` (coordinator decision,
  owner-delegated: fail closed); A24 and the `validator` row rewritten with the three rejected options; dated notes on all
  18 `board/todo` cards (17 callers and `p6-f03-10`) whose `freeChecks`/`addVersion` text lacks `createdAt` (part2 open item 3). Medium 2: seeded
  `p6-f03-book-model-version-time` (not `…m-version-time`: `lib.sh` `chain_followup` reads a follow-up only as
  `.m<n>-<slug>`), added to `p6-f03-10`'s `depends_on`, named in the map and part 2. Medium 3: web half is
  `p6-f04-01…m2-gathered` AC1, worker half open (surface :79, part2 item 1). Medium 4: boundary row for strict mode →
  `book-model`. Medium 5: accepted, in part 2. Medium 6: AC-to-evidence table. Low 7: counts. AC8 added and ruled
  (catalog's lowest page count 24, one constant; A27).
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to review/ (round 2). round 1 fixes: High 1, Mediums 2-4, 6, Low 7; Medium 5 accepted; AC8 ruled
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect): round 2 PASS recorded; findings 1-5 fixed at closure,
  coordinator-sanctioned. (1) map `validator` row `freeChecks(…, ctx)`, `ctx.createdAt` required, `schema` the one
  exception to "missing input is `not-checked`"; plans `feature-04-validator.md` row 54 and `feature-03-generation.md`
  row 68 brought level. (2) `generation`'s Allowed calls gain `book-model` (`versionTime`). (3) surface §Settings and
  part 2 (AC4 row, open item 1) point at `p6-f04-01…m2-gathered` AC1 (web) and AC6 (worker). (4) `p6-f05-01-write-case-book`
  `depends_on` gains `p6-f03-book-model-version-time`, with a log note. (5) the count is 18 (part 2 INDEX, this log).
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to done/. Passed: round 2 VERDICT: PASS

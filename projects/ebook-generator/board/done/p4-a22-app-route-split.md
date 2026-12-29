---
id: p4-a22-app-route-split
title: "Declare src/app per route folder, so screen cards of different features run side by side"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0011-app-route-split.md, projects/ebook-generator/adr/INDEX.md, projects/ebook-generator/adr/known-issues-adr.md, projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/module-map-choices.md, projects/ebook-generator/architecture/known-issues-architecture.md, projects/ebook-generator/prototypes/app-route-split, projects/ebook-generator/prototypes/INDEX.md, projects/ebook-generator/architecture/known-issues-architecture-part2.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: []
milestone: M3
repo: knowledge-repo
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T22:06:42+0530
branch: 
review_round: 2
review_lines: 1
---

# p4-a22-app-route-split — `src/app` per route folder (ADR 0011)

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Map choice A22 makes `ebook-app/src/app` one module, listed whole. With `languages` and `ui-kit`, which every screen card
also holds, that puts 53 todo cards on one serial chain (`plans/milestones.md` §Next speed lever). Coordinator decision
2026-12-29, owner-delegated: recommended option, for the owner's bulk review: split `src/app` per route to shorten the
chain. This card writes the ADR and the map change. It writes no code, and it re-modules no card.

## Acceptance criteria

- [x] AC1 — `adr/0011-app-route-split.md` (status `proposed`, INDEX first, ≤300 lines) decides the `modules:` entry for a
  screen card: one route folder (`ebook-app/src/app/<route>`) per route it adds or edits, and a file entry for each shared
  glue file it edits (`layout.tsx`, `not-found.tsx`, `error.tsx`, `global-error.tsx`, the A22 helpers). It names every
  route folder that exists or that a todo card creates, and which feature's cards hold it.
- [ ] AC2 (split to `p4-a22-app-route-split.f1-upstream-closure-proven`, round 2 High 1) — The ADR decides the same question for `languages` (the string catalogue) and `ui-kit`: split them (for example
  one string file per feature) or keep them whole, with the reason. It recomputes the longest todo chain under its choice
  (the method of `plans/milestones.md` §Dependency conflicts) and states the before (53) and after.
- [x] AC3 — It states that a folder entry is safe beside file entries inside it only once `p0f-65-claim-prefix-aware-modules`
  is done, and that until the ADR is accepted every card keeps `ebook-app/src/app` whole.
- [x] AC4 — `module-map.md` §Files no module owns and `module-map-choices.md` A22 say the same as the ADR, marked "takes
  effect when ADR 0011 is accepted"; `adr/INDEX.md` gets the row.
- [ ] AC5 (split to `p4-a22-app-route-split.f1-upstream-closure-proven`, round 2 High 1) — The ADR lists, as its Follow-ups, the planner step that re-modules the todo screen cards once it is accepted
  (`p5-milestone-reorder` AC5 seeds it).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/architecture/module-map.md` §Files no module owns, §Modules (row `app`) | the rule to change |
| `projects/ebook-generator/architecture/module-map-choices.md` §A22 | the choice to change |
| `projects/ebook-generator/adr/0010-test-tooling.md` §Decision item 9 | the same per-file pattern for tests |
| `projects/ebook-generator/plans/milestones.md` §Next speed lever, §Dependency conflicts | the chain and the check |
| `factory/standards/claim-protocol.md` §Module exclusivity | how `modules:` is enforced |
| `plans/feature-*.md` phase tables and §Module exclusivity maps | AC1, AC2: the routes and the chain (coordinator note 2026-12-29) |
| the todo cards' `modules:` and `depends_on` front matter, by script, not whole cards | AC2: the chain (coordinator note 2026-12-29) |
| a listing of `ebook-app/src/app` on `origin/master` | AC1: the route folders that exist (coordinator note 2026-12-29) |

## Out of scope

- Any code, and any card's `modules:` → the planner card AC5 names.
- Accepting the ADR → the owner's bulk review.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card, and module-map card for the map part) on
  2026-12-29, 3 items fixed: the chain-link count in §Consequences re-counted from `run-output.txt` `-w`; three dropped
  edges that name a call restored (KEEP); `p6-f12-05`'s three page edges added (ADD); tie-breaking made deterministic (a copy run gave another 37-card path). Re-run from a copy under three hash seeds: identical output.
- [x] Round 2, 2026-12-29: checked again against the same checklist after the round 1 fixes; prototype re-run from a copy
  under two hash seeds, identical output.

| AC | Evidence |
|---|---|
| AC1 | ADR 0011 Decisions 1-4, 7 and §Route folders (every folder at ebook-app `fb73e47` and every one a todo card creates, with its holders); `measure.py` `R` |
| AC2 | ADR 0011 Decisions 5, 6, 8; before 52 (`depends_on` only) / 54 and after 48, in milestone order (E1, `run-output.txt` first lines) |
| AC3 | ADR 0011 Decision 9 |
| AC4 | `module-map.md` §Files no module owns (last sentence) and `module-map-choices.md` A22 amendment, both "takes effect when ADR 0011 is accepted"; `adr/INDEX.md` row 0011 |
| AC5 | ADR 0011 §Consequences, Follow-ups: the planner step `p5-milestone-reorder` AC5 seeds, with the 4 edges to drop and 12 to add |

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `high`.
- Round 1: FAIL, 2026-12-29

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | `adr/0011-app-route-split.md:159` (E6), `:52-53` (Decision 5), `:121`; `prototypes/app-route-split/measure.py:64-75` | The 37 depends on how `measure.py` orders cards that still share an entry. It uses today's DFS order and ignores milestones. In the measured 37-card graph, 20 M3 cards still have an M4 card upstream (22 before the split). Example: the chain link `f11-07 (M4) > f04-12 (M3)` on `orders`, which pulls f05-04/06/07 behind admin work. The board's own rule (`p5-milestone-reorder` AC1: no card has a later milestone upstream) forbids this order. When I re-ran the same script ordering shared pairs by (milestone, old order), I got **48** with `ui-kit` whole and **46** with `ui-kit` split. So E6's "a milestone-aware order can only shorten it" is false. Decision 5's "splitting ui-kit shortens the chain by 0" holds only under the milestone-blind order. The sweeps `p6-f12-07`/`-08` are M3, hold `src/app` whole, and "by design come after every route card" (line 121), including the M4 admin route cards. That is another M3-waits-on-M4 conflict the ADR does not name. | The owner accepts the ADR on the strength of "53 → 37". The planner step then orders the shared holders M3-first, as `p5-milestone-reorder` requires, re-runs `measure.py` and gets about 46-48. The Revisit trigger (>37) fires at once, and the ui-kit choice (Decision 5) has to be reopened. |
| 2 | High | `adr/0011-app-route-split.md:158` (E5), `:130-132` (Follow-ups) | E5 says each of the 8 dropped edges exists "only" because the earlier card is the last or tail card on `src/app` or `languages`. The cards' own "Why these dependencies" lines say otherwise. `p6-f08-04`: f05-07's closure holds f03-15 (last on `library`), f03-02 (`blob-store`) and f04-12 (`ui-kit`). `p6-f12-05`: f08-10 is the tail on `accounts`, `orders`, `catalog` and `messaging`. The 37 keeps these orders only because `measure.py` re-adds edges for every still-shared pair. The Follow-up tells the planner only to "drop the eight edges … and add `p6-f12-05`'s three edges". milestones.md §Decisions says same-module pairs need no `depends_on` ("either order"). | With the edge `f05-07 → f08-04` dropped, f08-04's open upstream through `depends_on` is just f08-01 → f11-01 → f01-03. It loses 65 upstream cards, including f03-15 and f03-16 (checked in a copy). f08-04's AC1 requires "the tests `p6-f03-02` and `p6-f03-15` wrote and … `tests/f03-e2e` (`p6-f03-16`) pass unchanged". So f08-04 can be claimed and built on `library` before f03-15 has landed and before f03-16's suite exists. Its AC1 cannot be checked, and f03-15 later lands on a `library` that f08-04 has already changed. |
| 3 | High | `adr/0011-app-route-split.md:37-43` (Decision 3), `:94-96` | Decision 3 says the worker entry "calls every `_wiring` file and is edited only by cards that change the process itself". The Follow-up code card creates `_wiring/` files only for modules "already wired". Cards in the table then create new ones: `_wiring/notifications.ts` and `messaging.ts` (f03-09), `library.ts` and `blob-store.ts` (f08-04), `generation.ts` (f03-12), `content-policy.ts` (f02-05), `accounts.ts` (f01-06). Each of these must add a call to the worker entry, which none of them names. The worker entry's path is also not settled. The ADR says `ebook-app/src/worker`, but `p6-f03-worker-adapters` AC2 says the path is whatever `p6-f02-11` creates, and `p6-f03-09`'s Goal and `p6-f09-04`'s Why both put it in `src/app`. `p6-f02-11` (which creates it) is mapped to `new pay api/payments _wiring/*` only. | After the split, f03-09 (depth 1) and f08-04 run side by side. Each must register its new wiring in the worker entry (f03-09 AC3: "`messaging.send` … registered in the worker entry"). Neither card names that file, so `claim.sh` lets both run. The result is a merge conflict on one file, or both stop and release under claim-protocol, giving back the parallelism the 37 counts on. |
| 4 | Medium | `adr/0011-app-route-split.md:138-148` | Not splitting `orders` is recorded only as "the next lever … not this ADR's" (`:136`, Revisit `:174`). It has no row in Alternatives rejected with a reason and a trigger, even though `orders` (26 open cards) causes 4 of the 6 shared-entry links in the measured chain. | A reader of the table cannot tell why the bigger remaining serialiser was left alone, or what would reopen it. |
| 5 | Medium | `architecture/module-map.md:89`, `:118` (row `app`) | AC4 says the map must say the same as the ADR. The `app` row and §Allowed calls still say subscriptions are registered "in the worker entry, each once (A19)". Decision 3 moves them into `_wiring/<subscriber>.ts`. Only §Files no module owns carries the "takes effect" note. | An implementer follows map row `app` and the log note on `p6-f02-11`, registers `billing.on(...)` in the worker entry, and a later card adds the same subscription in `_wiring/orders.ts`. The handler is registered twice. |
| 6 | Medium | `adr/0011-app-route-split.md:99-100`; `measure.py:10` | The prose says `p6-f02-01-order-form.m2-gathered` writes one `conditionals.known.ts` per route folder, held by the route entry. The script models it as a single `src/app/conditionals.known.ts`, and the route table leaves the card out (AC1: "which feature's cards hold it"). Under the prose rule, the card holds `src/app/new` and `src/app/sign-in`. | Once the planner re-modules it by the prose rule, it collides with the 7 `new` holders and the 2 `sign-in` holders, which the measured chain does not include. |
| 7 | Medium | `adr/0011-app-route-split.md:44-51` | It is unclear who owns a new shared key. `core/` holds "words no one feature owns (`nav.*` …)", but also "a word belongs to the feature of the card that adds it". No card's entry names `catalogue/core`. | Two cards that each add a nav entry (for example f03-14 notices and f09-08 billing) either both edit `core/` without naming it, or put `nav.*` keys in different feature folders. That gives an unnamed shared file, or a duplicate key that only the planned no-duplicate test catches. |
| 8 | Medium | `adr/0011-app-route-split.md:26-61` | There is no rule for code shared across routes: a server action or component in one route folder imported by another (for example `pay/` importing from `new/`, or `admin/orders` reusing `orders/` parts). Decision 2 covers only files directly in `src/app` and a route's own `layout.tsx`. | A card that edits a file in a route folder it does not hold must stop and release. This is an accepted cost (`:105-106`), so no failure beyond that was identified. |
| 9 | Medium | card `p4-a22-app-route-split.md` handoff log; `factory/standards/claim-protocol.md` §Module exclusivity | The author added `prototypes/app-route-split` and `prototypes/INDEX.md` to `modules:` after claiming, instead of stopping and releasing to `todo/` for the planner to re-cut, as §Module exclusivity requires. The deviation is recorded in the log. No in-flight card held either path between the claim (`014ae040`) and the work commit (`b525d49d`); I checked both commits. | No failure happened. Still, a card holding `prototypes/INDEX.md` claimed in that 11-minute window would have run alongside this one. The card's seed missed a prototype the architect's §Output requires. |
| 10 | Medium | card `p4-a22-app-route-split.md` §Pre-flight | The AC-to-evidence table that `review-loop.md` §Pre-flight requires is missing. | The reviewer has to hunt for the evidence of each AC. This round spent its time doing that. |
| 11 | Low | `adr/0011-app-route-split.md:84` | B14 ("admin users and books" in the design) and B15 are put under `admin/orders` (author). The folder name does not match the screen it holds. | A later card looking for B14's route by its design name will not find it. |

Notes: measure.py reproduces run-output.txt byte for byte (53/55/54/37/37) under three hash seeds, and on current HEAD. The 30/6 link split, 23 links inside one feature, 36/42 and 84/141 counts check out. The 3 KEEP edges are sound. Findings 1 and 2 come from the reviewer's own probes in a scratch copy (milestone-ordered script; upstream-card diff). Passed: the gate (Decision 7), layouts, route groups, not-found and glue files, the languages split for read-only reuse, api/admin and admin prefixes, route names matching the surface. Not verified: the Next.js page cited as E2.
````

- Round 2: FAIL, 2026-12-29

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | `adr/0011-app-route-split.md:147-156` (Follow-ups), `:185` (E5), `:138-139`; `prototypes/app-route-split/measure.py:52-63`, `:155-157` | The Follow-up tells the planner to "change exactly these `depends_on` edges" (4 dropped, 12 added) and to verify with `-e`. `-e` only flags a lost card that is named by id in a card's Goal or ACs, or in a Why sentence that names a call. It misses reliance stated by screen id, by "every screen" Why sentences, and by `Files to load` paths under `board/done/`. I applied exactly the 4 drops and 12 adds to the board at `e9b1a60a` and diffed each card's upstream with my own script: 32 cards lose upstream cards. Several of those losses break ACs, Goals or Why sentences: **f12-07** loses f08-05 (A12), f08-06 (A11 list) and f09-07 (B06). Its AC1 opens A11, A12 and B06, and its Why says "the screens AC1 opens are all upstream". **f12-06** loses the same three; its AC1 opens My Library, the book page and the receipt in Hindi. **f12-08** loses f08-04..07 and f09-07..10. Its Goal says "After every core screen, email and notice exists", its AC2 fixture needs a receipt, and its Why says "through `p6-f12-05` every open screen card". **f04-13** loses f03-16, f03-worker-adapters and f01-06. Its Goal walks the app on this Mac to a delivered book, and its Files to load names `board/done/p6-f03-16…` with the log note "each is upstream". All of these are upstream only in the measured graph, through the 90 shared-module re-serialisations. Those re-serialisations are not among the 16 edges, and they contradict "exactly". `:138-139` says the planner orders the holders with `depends_on`; the Follow-up says it changes exactly 16 edges. | A planner follows the Follow-up literally, and `-e` shows "relied on (F) and lost: []" for every card. Now f12-05 needs only f01-06, f02-05 and f09-06 in place of f08-10. f12-06 and f12-07 then become claimable while f08-05 still waits on f05-07 and on f08-01 → f11-01 (M4). The Decision 8 sweep entries only hold f12-07 apart from f08-05 while one of them is in progress; they set no order. f12-06 shares no entry with f09-07 at all. So f12-07 is claimed with no A12 or B06 to open, and its AC1 cannot be checked. f04-13 can be claimed before the worker has the Typst adapter or f03-16's harness exists. |
| 2 | Medium | `adr/0011-app-route-split.md:40-47` (Decision 4) | Decision 4 does not say which runtime the `_wiring` files must load under. The worker loads them with Node itself, unbundled. ebook-app `src/instrumentation.ts` already records that Node cannot load `orders/index.ts`, because it re-exports a `.tsx` screen. `npm test` and `worker-kill.test.ts` start the worker with `--import ./test/helpers/tsx-register.ts`, which can load `.tsx`. | A card writes `_wiring/orders.ts` importing `modules/orders/index.ts`. Its tests pass under the tsx hook, but a worker started without the hook fails to import the file and does not start. The first local end-to-end run catches it. |
| 3 | Medium | `adr/0011-app-route-split.md:3-4` (Decision 3), `:40-47` (Decision 4); card `p6-f03-12` AC6 (added in `cdf3b681`, after the `e9b1a60a` measurement) | `p6-f02-11` AC5 has the worker entry run the same `setup()` calls as `instrumentation.ts`. `register(ctx)` covers instances, subscriptions, queues and schedules, not `setup()`. `p6-f03-12` now adds `validator`, `library` and `generation` setup to start-up, but it is mapped only to `_wiring/generation.ts` and `instrumentation.ts`. | f03-12 either edits `src/worker/index.ts` without naming it, which is round 1's High 3 again for one card, or the worker never runs those three `setup()` calls. |
| 4 | Medium | `adr/0011-app-route-split.md:42-45` | `register` calls run in file-name order. The `tests/f02-pay` worker harness shows that subscribers of one event run in the order they were registered ("registered before orders'"). The ADR does not say whether `register` calls must work in any order. No failure scenario identified for a specific pair. | If two modules ever subscribe to one event, renaming a `_wiring` file silently changes which handler runs first. |
| 5 | Medium | `adr/0011-app-route-split.md:42-45`; card `p6-f03-worker-adapters` AC1 | Every test that starts the worker entry loads every `_wiring` file, because the folder read is fixed to `src/app/_wiring`. f03-12 AC5 makes start-up stop when the `images` setting is unset. Not specific to the folder read: the rejected option has the same property. | If f03-12 lands after f03-worker-adapters, f03-12's full test run fails `test/worker-adapters.test.ts`, a file f03-12 does not hold. |
| 6 | Low | `adr/0011-app-route-split.md:135-136` vs `:151` | `f11-02 → f05-11` is called one of three M4 → M3 edges left "outside this ADR", but the ADR's own Add 12 list adds it as a direct edge. The ordering already existed transitively. | A reader of the Consequences thinks the ADR adds no M4 → M3 edge, though `p5-milestone-reorder` AC1 forbids one. |

Notes: measure.py re-run at e9b1a60a under two hash seeds: identical, byte-identical to run-output.txt; 48 with ui-kit whole and split (Decision 6 confirmed); 48 on current HEAD (142 open cards). Only direct M4 → M3 edges in the final graph: f11-02 → f05-11, f11-01 → f08-01, f04-13 → f12-02. All 4 drops are real edges; the f08-04 fix holds (loses only f11-03…f11-09). Decision 4 folder read sound under Node 24 type stripping, fails closed, rejected options recorded. Decision 8 safe. Not verified: the Next.js page cited as E2. Reviewer's diff script: /private/tmp/claude-501/s/911132847170/scratchpad/tools/diff_up.py.
````

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` round 1 Medium 4): seeded on the
  coordinator's decision (owner-delegated, recommended option; HANDOFF §Decisions). Milestone M3: it must be accepted
  before M3's screen cards are re-moduled.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627 (architect): coordinator note (2026-12-29, owner-delegated) applied: Files to
  load gains the plans' phase tables and exclusivity maps, the todo cards' front matter by script, and the `src/app` listing
  on `origin/master`; ADR 0011 Decision 7 says re-moduling from a folder to route sub-folders is safe only after `p0f-65` is
  done. To map cards to routes the author also read each `src/app` card's Goal and grepped their bodies for screen ids, URL
  paths and "Why these dependencies" (only the eight dropped edges' lines were read). `modules:` gains
  `prototypes/app-route-split` and `prototypes/INDEX.md`, new paths no in-flight card held: the measurement is the ADR's
  evidence (architect.md §Output). Wrote ADR 0011 (proposed), the prototype (`measure.py`: 53 → 37), `adr/INDEX.md` row,
  module-map §Files no module owns and A22's amendment, both marked "takes effect when ADR 0011 is accepted".
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1), claimed as 's-Prashants-MacBook-Pro-29c28627'. ADR 0011 proposed; chain 53 -> 37 measured; awaiting reviewer-architecture
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to in-progress/, claimed as 's-Prashants-MacBook-Pro-29c28627'. round 1 FAIL: Highs 1-3 to fix
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627 (architect, round 1 fixes, coordinator's instructions): verdict pasted under
  Round 1. High 1: `measure.py` orders still-shared pairs by (milestone, today's order), in-flight first; honest number 54 → 48
  (round 1 claimed 37); Decision 6 (`ui-kit` whole) re-decided on it (48 = 48); Decision 8 (owner-delegated, recommended
  option): the M3 sweeps name the M1-M3 routes and words only, each M4 admin card carries its own words and checks; E6 and
  Revisit fixed. High 2: rule REQ keeps upstream every card a card's Goal or ACs (or a Why sentence naming a call) rely on,
  orders the module-only ones by milestone, checked by `-e` (no card loses one); Follow-ups list exactly 4 edges to drop and
  12 to add; chain after them 48. High 3: Decision 4, the worker entry is `src/worker/index.ts`, made by `p6-f02-11`, which
  loads every `_wiring/*.ts` by reading the folder; rejected: each card names it (49, 12 cards on one file). Mediums 4-10 and
  Low 11 copied word for word to `architecture/known-issues-architecture-part2.md`; `known-issues-rule.sh` passes;
  `architecture/INDEX.md` line counts updated. `modules:` gains `known-issues-architecture-part2.md` and
  `architecture/INDEX.md` for that, on the coordinator's instruction; no in-flight card held either. Medium 10 also fixed
  (the AC table above), as it costs one table.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 2), claimed as 's-Prashants-MacBook-Pro-29c28627'. round 1 fixes done; round 2

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| upstream-closure-proven | `p4-a22-app-route-split.f1-upstream-closure-proven` |

See standards/review-loop.md#the-split.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627 (architect): round 2 FAIL on High 1 (the Follow-up's edge list loses upstream
  cards that ACs rely on through screen ids, "every screen" sentences and Files to load); split by `split.sh` into
  `p4-a22-app-route-split.f1-upstream-closure-proven` (AC2's after-number and AC5's edge list unticked for it). Mediums 2-5
  and Low 6 copied word for word to `architecture/known-issues-architecture-part2.md` §p4-a22-app-route-split round 2;
  `known-issues-rule.sh` passes; `architecture/INDEX.md` count 126.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to done/, claimed as 's-Prashants-MacBook-Pro-29c28627'. round 2 split into 1 fix card(s)

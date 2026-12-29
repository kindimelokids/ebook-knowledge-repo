---
id: p5-speedup-milestones
title: "Split test-folder claims per file; order the board by milestones M1-M4"
phase: 5
agent: planner
reviewer: reviewer-plan
status: done
modules: [projects/ebook-generator/board/todo, projects/ebook-generator/plans, projects/ebook-generator/board/HANDOFF.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-29T21:41:38+0530
branch: 
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p5-speedup-milestones: per-file test claims and milestone order

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The owner asked on 2026-12-29 for faster delivery without lowering quality, with incremental milestones. Coordinator
decision, owner-delegated: recommended option. Most code cards declare the whole folder `ebook-app/test` in
`modules:`, so `claim.sh` (exact-string match) runs them one at a time even when they never touch the same file.
Two changes fix this:
- Declare the exact test files each card writes, so independent cards run in parallel. Module exclusivity is kept at
  the file level.
- Order the board by milestones.

## Acceptance criteria

- [x] AC1. Every todo card that declares `ebook-app/test` instead declares the exact test files it creates or edits,
  for example `ebook-app/test/catalog.test.ts`, plus any helper files it changes. Read each card's ACs and Files to
  load to name them.
  - Two cards that need the same test file or helper stay exclusive: they share the path string, or one depends on
    the other.
  - Shared helpers (`test/helpers/*`) are named only by the cards that change them.
  - Each edited card gets a dated log note.
- [x] AC2. Check that `claim.sh` exclusivity still prevents two cards writing the same file. Find how `claim.sh`
  compares paths (exact string, or prefix). If a file path and a folder path for the same file could both be claimed,
  record that, and seed a factory card to make the match prefix-aware.
- [ ] AC3 (open: `p5-speedup-milestones.f1-reorder-files-complete`, round 2 High 1 on the seeded `p5-milestone-reorder`, and the `helpers/server.ts` rows of §Test files per card). Milestones, recorded in `plans/milestones.md` (new file, with an INDEX, at most 300 lines):
  - **M1 Order and pay (local):** form, topic check, quote, fake payment, order accepted.
  - **M2 First real book:** a paid order produces a validated course-book PDF in the library.
  - **M3 Full product local:** all book types, accounts, library versions, refunds, quality checks.
  - **M4 Admin and launch-ready:** admin screens, monitoring, end-to-end tests.
  - **M5 Live:** needs the owner's accounts.
  Each milestone lists its cards, in dependency order, and a demo you can run to show it works.
  - `.mN-gathered` follow-ups that are not on a milestone's critical path are listed in that milestone's
    "hardening pass". The milestone is done only when its hardening pass is done.
- [x] AC4. Add a `milestone: M1..M5` front-matter field to every todo card.
  - The HANDOFF gets a short "Milestone order" pointer.
  - No card's ACs change.
- [x] AC5. Seed a code card for one shared Postgres per test run, so test runs stop starting many embedded Postgres
  clusters. Its acceptance criteria must say test isolation is preserved, for example by a schema or database per
  test file. Put it in M1's hardening pass.

## Files to load

| File | Why |
|---|---|
| `factory/standards/claim-protocol.md` §Module exclusivity | the rule |
| `factory/scripts/claim.sh`, `lib.sh` (the module check) | how paths are compared |
| `plans/feature-*.md` phase tables | the dependencies |
| each `board/todo/*.md` with `ebook-app/test` | the edit |

## Out of scope

- Changing any card's ACs, or writing code.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29, 4 items fixed (step tables instead of card
  lists, "the plan is a table"; `p5-milestone-reorder` Files to load named four files, not a glob; shared-Postgres card
  bound to ADR 0010 Decision 8; the reorder timing, "before M2 closes", made consistent in three files).

| AC | Evidence |
|---|---|
| AC1 | Commit `6b001b11`: 23 todo cards, `ebook-app/test` → exact paths, dated log note each. `plans/milestones.md` §Test files per card (rule + table + collision check). Check: `grep -lE "^modules:.*ebook-app/test(\]\|,)" board/todo/*.md` → none. Shared helpers named only by changers (+S on screen cards per the coordinator's KNOWN note; `server.ts` by `f02-05a.m1`, `f02-11`; `course-book.ts` by `f03-01.m1`). Pairs on one file share the string. |
| AC2 | `lib.sh:259` (`module_holder`) and `lib.sh:1045` (chain guard) compare exact strings; prefix overlaps found live (`factory/agents` vs four files; `plans` vs `plans/known-issues-plans.md`). Recorded in §Claim-time check; seeded `p0f-65-claim-prefix-aware-modules` (High) and `p6-f02-map-test-file-rows` (map says `ebook-app/test` whole; carrier of known-issues-architecture tooling finding 1). In-flight `p6-f02-07` (folder) checked: its files are named only by `f02-07.m1`, which depends on it. |
| AC3 | `plans/milestones.md` (292 lines, INDEX): M1-M5, each a step table in dependency order, a demo, a hardening pass of every `.mN-gathered` card not on the path; plans/INDEX.md row 1. |
| AC4 | Commit `ebc1c373`: `milestone:` on all 137 todo cards (`grep -L "^milestone:" board/todo/*.md` → none). HANDOFF §Next action "Milestone order" pointer. No AC changed (`git diff` of the batch touches only front-matter `modules:`/`milestone:` and log lines). |
| AC5 | Seeded `p6-f02-shared-test-postgres` (M1 hardening): AC1-AC2 one cluster, one database per caller, isolation proved by a test; AC3 no leftovers; AC5 ADR 0010 Decision 8. |

Extra, found while ordering: four `depends_on` serialisation edges put 22 M3 cards behind M4 admin cards (§Dependency
conflicts); seeded `p5-milestone-reorder` (M2 hardening) rather than editing `depends_on` (outside this card's remit).
Not verified: the new test-file names are a proposal; an implementer needing another name releases per claim-protocol.

## Review

- Round 1: FAIL, 2026-12-29 (fresh `reviewer-plan`, Opus 5.5 high; pasted by the author on the coordinator's instruction)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | board/todo/p6-f02-05-topic-refusal-on-form.md:8 (`modules:`), AC3 | AC1 miss on the M1 critical path: AC3 needs a rendered test under `startApp` (`next dev`) **and** "once after `next build` + `next start`". `ebook-app/test/helpers/server.ts` `startApp` only spawns `next dev` (server.ts:31), and no other test helper does build+start. The card used to hold `ebook-app/test` whole, so it could extend the helper. It now names exact files and leaves out `test/helpers/server.ts`. `f02-05a.m1` and `f02-11` name that file, and both share `src/modules/orders` with f02-05, so naming it costs no parallelism. | f02-05 is next on the M1 path (step 1 now, since `f02-05b` is in progress). Its implementer has two choices. (a) Edit an undeclared helper, which the card's own log note says is an undeclared module. (b) Stop and release per claim-protocol, or copy about 100 lines of server, process-group and Postgres-folder handling into `orders-topic-refusal.test.ts`. Either way the M1 critical path slips. |
| 2 | High | board/todo/p5-milestone-reorder.md:8 (`modules:`) | The seeded card holds the folder `projects/ebook-generator/plans`. `p0f-55-lean-review.m2-gathered` holds `projects/ebook-generator/plans/known-issues-plans.md`. No `depends_on` orders the two, and both are claimable once this card closes: p0f-55.m2 is M1 step 1 with all its dependencies done, and reorder depends only on this card. That is the folder/file case milestones.md:285 calls "the only unsafe case", now introduced by a card this plan wrote. Default for a plan is Critical. I graded it High because the clash is a push conflict on one knowledge-repo file, and `p0f-65` (in progress) would close it once it lands. | `claim.sh` (`module_holder`, exact strings) admits both. Mediums from reorder's own review go into `plans/known-issues-plans.md` (review-loop §Follow-up cards: the list in the reviewed document's directory), the same file p0f-55.m2 edits. The two sessions' pushes conflict on it. |
| 3 | Medium | plans/milestones.md:288-291 | The known-issues accounting names one list. §Finding every list step 4 asks for every list step 1 finds: 20 under the project, each recorded as `whole`, the sections loaded, or `skipped` with a reason. No failure scenario identified: I grepped every list for the topics the plan schedules (test helpers, `startTestPg`, claim matching, milestones) and found no entry left unaccounted. | A later planner cannot tell skipped lists from unread ones. |
| 4 | Medium | plans/milestones.md:271-276; board/HANDOFF.md (owner items) | A22 is recorded correctly and not decided. But no HANDOFF owner bulk-review item and no card carries the question, so nothing puts it in front of the owner. It is the largest remaining speed lever (one 53-card serial chain). | The owner asked for faster delivery. Under the autopilot and bulk-review practice, only items listed for the gate get asked, so this choice is never asked. |
| 5 | Medium | ebook-app/tests/PENDING; board/todo/p6-f02-09, -11, -14 and the test-writer cards (`modules:`) | `tests/PENDING` is edited by every implementer that un-pends a suite ("the last implementer card ... removes its line") and by every test-writer that adds one. No card names it. This existed before this card, and it sits outside AC1's `ebook-app/test` wording, but M1 demo step 6 and M4's demo depend on it. | f02-09 (removes `tests/f02-quote`) and f03-08 (adds `tests/f03-generation`) can be in flight together, and both edit one undeclared file. |
| 6 | Low | plans/milestones.md:29 vs :66-68 | M2's "Critical path 15" in the overview table counts every non-hardening card. §M2 says the path is 7 cards after M1. | A reader reporting by phase gets two sizes for one path. |
| 7 | Low | plans/milestones.md:45-54, 72-82 | Step numbers are a snapshot of graph depth. They have already moved: `f02-migrations-path-bundles` closed after release, so every M1 path step shifted by one (f02-05 is now step 1). | Someone reading the table picks by stale step numbers. |
| 8 | Low | plans/milestones.md:248-250 | "the gap ... cannot bite it" (in-review `f02-07`, holding `ebook-app/test`) is true only while it is not split. split.sh:44 copies the parent's `modules:`, so a fix card would hold the folder beside cards that name single files. | Speculative: only if f02-07 fails round 2. |

Notes: Scope: card, plans/milestones.md, HANDOFF/INDEX diffs, the 4 seeded cards, and 17 of the 23 re-moduled cards against their ACs and Files to load. Existing cards changed only in modules:, milestone: and dated log lines; no AC or depends_on changed. By script: M1 and M2 path edges all present, step tables equal todo-graph depth at release, counts 36/19/60/20/2 = 137, the 4 M3-on-M4 edges and 22 cards confirmed, no M1 or M2 card depends on a later milestone, longest chain 53. p0f-65's description is accurate; the four new cards' fields are complete. A22 recorded without being decided. Not verified: whether f02-11 AC5's worker test needs helpers/local-pg.ts.
````

- Fix High 1: reproduced (`startApp` in `test/helpers/server.ts` runs `next dev` only; f02-05 AC3 also needs `next build` + `next start`). Changed: `p6-f02-05` `modules:` names `ebook-app/test/helpers/server.ts`, with a log line. Verified: its other holders are `p6-f02-05a.m1` (shares `src/modules/orders` with f02-05, held apart at claim) and `p6-f02-11` (after f02-05 by `depends_on`); in-flight `p6-f02-05b`, `p6-f03-02`, `p6-f03-06`, `p0f-65` do not name it.
- Fix High 2: reproduced (reorder held the `plans` folder; `p0f-55.m2` holds `plans/known-issues-plans.md`). Changed: `p5-milestone-reorder` `modules:` names 16 exact files (the four edge cards, the five M4 chain ends it may re-point, its AC5 card, `milestones.md`, the four feature plans, `known-issues-plans.md`) and `depends_on` gains `p0f-55-lean-review.m2-gathered` (claimable now; the reverse would edit another card's `depends_on`). Verified: no open card holds `board/todo` or `plans` as a folder except this card, which reorder depends on.
- Medium 4 (coordinator decision): HANDOFF §Decisions row (owner-delegated, recommended option); seeded `p4-a22-app-route-split` (architect, `reviewer-architecture` at high, M3, no code); reorder AC5 seeds the re-moduling card after ADR 0011 is accepted.
- Mediums 3, 5 and Lows 6-8: verbatim in `plans/known-issues-plans.md` §p5-speedup-milestones round 1 (2026-12-29); `known-issues-rule.sh` passes. Medium 5 also in HANDOFF §Known gaps. Lows 6 and 7 were quick and are also fixed: the glance table splits path from beside-the-path cards (M2 7 + 8), the step tables are recomputed from today's todo graph and marked as a snapshot.

- Round 2: FAIL, 2026-12-29 (fresh `reviewer-plan`, Opus 5.5 high; pasted by the author on the coordinator's instruction)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | board/todo/p5-milestone-reorder.md:8 (`modules:`), AC2-AC3; plans/feature-05-book-types.md:72-74; board/todo/p6-f05-11-case-and-picture-off-sale.md:67 (AC5) | The 16 named files do not cover what the card's ACs need. AC2's first edge (`f04-11` → `f11-09`) is the only path from `p6-f05-11` to the f11 chain. Script: with the edge, f05-11 → f04-12 → f04-11 → f11-09 → … → f11-03 and → f11-02. Without it there is no path to either. (a) feature-05's §Module exclusivity map rows m/languages, m/catalog and m/orders+src/app say f05-11 is held apart from f11-03 and the f11 cards "through f04-12 → f04-11 → f11-09". Those rows become false, and AC3 ("each affected plan's §Module exclusivity map updated") needs `plans/feature-05-book-types.md` edited. It is not in `modules:` or Files to load. (b) f05-11 AC5 lists `p6-f11-02` as a group "in this card's depends_on closure". Once the edge goes, f11-02 is outside that closure. That is the walk violation phase-5-gate.md:191-194 (round 1 High 1) fixed. AC3 forbids changing ACs, and moving `p6-f11-02` (M4) upstream needs its front matter, which is also not named. | Any valid reorder takes out edge 1, so the reorder session hits this every time. Then: either it edits feature-05's plan without declaring it (only the in-review p5-speedup card holds `plans` as a folder), or it leaves feature-05's map false and f05-11 AC5 naming a group that may not exist when f05-11 ends (f05-11 and f11-03 become claimable together on `catalog`, `src/app`, `orders` and `languages`, held apart only by exact-string match), or it re-cuts under AC2's escape hatch. All of this happens on M2's hardening pass, which "must be done before M2 closes". It is the same kind of defect as round 1 High 1. |
| 2 | Medium | board/todo/p4-a22-app-route-split.md:41-43 (AC1, AC2) vs Files to load | AC1 needs "every route folder that exists or that a todo card creates, and which feature's cards hold it". AC2 needs the whole todo chain recomputed. Files to load names no feature plan, no screen card and nothing from `ebook-app/src/app`. | Under rule 3 the architect cannot list the route folders that M3/M4 cards will create, such as admin and library. The ADR's table is then incomplete, and the AC5 re-moduling card assigns route folders from it. |
| 3 | Medium | board/todo/p5-milestone-reorder.md:50 (AC5) | The seeded `p5-a22-remodule-screens` depends only on `p4-a22-app-route-split`. p4-a22 AC3 itself says a folder entry is safe beside the file entries inside it only once `p0f-65` is done. AC5 does not make the re-module card depend on `p0f-65`. | If the owner accepts ADR 0011 before p0f-65 lands, a re-moduled todo card holding `ebook-app/src/app/library` can be claimed beside an in-flight screen card that still holds `ebook-app/src/app`. That is the folder/file case. It is unlikely, because p0f-65 is already in progress. |
| 4 | Medium | plans/milestones.md:215, :244 | §Test files per card and its collision table were not updated for the High 1 fix. The f02-05 row has no `helpers/server.ts`, and the `helpers/server.ts` row lists only `f02-05a.m1`, `f02-11` ("also share `src/instrumentation.ts`"). f02-05 holds neither that file nor the instrumentation entry, and is held apart by `src/modules/orders` and `depends_on`. | The plan's own collision check misses a holder. The next planner who uses it, such as the reorder card or a split of f02-05a.m1, works from a wrong pair list. |
| 5 | Medium | board/todo/p5-milestone-reorder.md:50 (new AC5), :47 (AC4 "step tables are recomputed"); board/todo/p4-a22-app-route-split.md (new) | The round 1 fixes go beyond the two Highs. Medium 4 was fixed in the loop (a new card, a new AC5 and a HANDOFF decision row), and Low 7 was turned into a reorder AC. Rule 6 and the rubric say Mediums and Lows are never fixed inside the review loop. This was a coordinator decision, recorded. | This scope first appears in the last round, so rows 2-3 found in it cannot be fixed in this loop. |

Notes: Scope: the card, commits 9b35b4a5 and 9aa2d786, the HANDOFF diff, all 141 open cards' modules:/depends_on, feature-05 and phase-5-gate. Both round 1 Highs closed (f02-05 names test/helpers/server.ts; reorder names 16 files and depends on p0f-55.m2; no cycle). The fixes add no unsafe pair: new same-string pairs only (f02-05 and f02-05a.m1 on server.ts; p4-a22 and p6-f02-map-test-file-rows on module-map.md and known-issues-architecture.md), which claim.sh holds apart. New folder/file pair f02-05 server.ts vs in-review p6-f02-07 holding ebook-app/test; its branch touches only billing, db and jobs tests (round 1 Low 8). Could not verify: whether phase-5-gate.md also needs updating after the reorder.
````


## Handoff log

- 2026-12-29 coordinator: seeded on the owner's request for faster delivery with milestones.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner): done AC1-AC5 in `6b001b11`, `ebc1c373`, `44efe357`, `7ddb4a69`. In flight and not edited: `p6-f02-07-per-book-payment`, `p6-f02-migrations-path-bundles` (review). Seeded `p0f-65`, `p6-f02-map-test-file-rows`, `p6-f02-shared-test-postgres`, `p5-milestone-reorder`. Next: review.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). AC1-AC5 done; pre-flight filled
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to in-progress/. round 1 FAIL: fixing Highs 1-2
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: round 1 FAIL fixed (Highs 1-2, Medium 4 by coordinator decision; the rest filed). Next: round 2.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 2). fixes done; ready for the next grading

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| reorder-files-complete | `p5-speedup-milestones.f1-reorder-files-complete` |

See standards/review-loop.md#the-split.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: round 2 FAIL. High 1 split into `p5-speedup-milestones.f1-reorder-files-complete` (filled; Medium 4 folded in as its AC4; `p5-milestone-reorder` now depends on it). Mediums 2, 3 and 5 in `plans/known-issues-plans.md` §p5-speedup-milestones round 2 (5: coordinator decision; recorded); `known-issues-rule.sh` passes. Closure: round 2 split into 1 fix card.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to done/. round 2 split into 1 fix card(s)

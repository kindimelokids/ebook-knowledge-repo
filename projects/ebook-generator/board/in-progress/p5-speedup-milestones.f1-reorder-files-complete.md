---
id: p5-speedup-milestones.f1-reorder-files-complete
title: "p5-milestone-reorder names every file its ACs edit (feature-05 plan, f05-11, f11-02 and the rest); milestones.md server.ts rows"
phase: 5
agent: planner
reviewer: reviewer-plan
status: in-progress
modules: [projects/ebook-generator/board/todo/p5-milestone-reorder.md, projects/ebook-generator/plans/milestones.md]
depends_on: []
milestone: M2
repo: knowledge-repo
severity: High
parent: p5-speedup-milestones
depth: 1
source: review of p5-speedup-milestones round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-29T22:14:00+0530
branch: 
review_round: 1
review_lines: 1
---

# p5-speedup-milestones.f1-reorder-files-complete — fix surviving finding: reorder-files-complete

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p5-speedup-milestones`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | board/todo/p5-milestone-reorder.md:8 (`modules:`), AC2-AC3; plans/feature-05-book-types.md:72-74; board/todo/p6-f05-11-case-and-picture-off-sale.md:67 (AC5) | The 16 named files do not cover what the card's ACs need. AC2's first edge (`f04-11` → `f11-09`) is the only path from `p6-f05-11` to the f11 chain. Script: with the edge, f05-11 → f04-12 → f04-11 → f11-09 → … → f11-03 and → f11-02. Without it there is no path to either. (a) feature-05's §Module exclusivity map rows m/languages, m/catalog and m/orders+src/app say f05-11 is held apart from f11-03 and the f11 cards "through f04-12 → f04-11 → f11-09". Those rows become false, and AC3 ("each affected plan's §Module exclusivity map updated") needs `plans/feature-05-book-types.md` edited. It is not in `modules:` or Files to load. (b) f05-11 AC5 lists `p6-f11-02` as a group "in this card's depends_on closure". Once the edge goes, f11-02 is outside that closure. That is the walk violation phase-5-gate.md:191-194 (round 1 High 1) fixed. AC3 forbids changing ACs, and moving `p6-f11-02` (M4) upstream needs its front matter, which is also not named. | Any valid reorder takes out edge 1, so the reorder session hits this every time. Then: either it edits feature-05's plan without declaring it (only the in-review p5-speedup card holds `plans` as a folder), or it leaves feature-05's map false and f05-11 AC5 naming a group that may not exist when f05-11 ends (f05-11 and f11-03 become claimable together on `catalog`, `src/app`, `orders` and `languages`, held apart only by exact-string match), or it re-cuts under AC2's escape hatch. All of this happens on M2's hardening pass, which "must be done before M2 closes". It is the same kind of defect as round 1 High 1. |

## Reproduction

```sh
# For each of the four edges p5-milestone-reorder AC2 removes, list the todo cards whose depends_on closure changes
# (a reachability walk over board/todo/*.md front matter with that edge dropped), and the plans whose §Module
# exclusivity map or phase-5-gate.md walk names that closure. Compare with the card's modules:.
grep '^modules:' projects/ebook-generator/board/todo/p5-milestone-reorder.md
```

Observed 2026-12-29 (reviewer): dropping `p6-f04-11` → `p6-f11-09` removes `p6-f11-02` and `p6-f11-03` from `p6-f05-11`'s closure; `plans/feature-05-book-types.md` §Module exclusivity map rows m/languages, m/catalog, m/orders+src/app and `p6-f05-11` AC5's group then go false, and neither that plan nor `p6-f11-02`'s card is in `modules:`.

## Acceptance criteria

- [ ] AC1 — The reproduction's walk is run for each of the four edges and its output recorded in this card: every todo card
  whose `depends_on` closure changes and every plan section (feature plans' §Module exclusivity map and phase table,
  `plans/phase-5-gate.md`'s walk) that names such a closure.
- [ ] AC2 — `p5-milestone-reorder`'s `modules:` and Files to load name every file AC1 lists that its AC2-AC4 would edit,
  at least `plans/feature-05-book-types.md`, `board/todo/p6-f05-11-case-and-picture-off-sale.md`,
  `board/todo/p6-f11-02-admin-refund-tests.md`, `board/todo/p6-f11-03-tier-prices-and-limits.md`, and
  `plans/phase-5-gate.md` if the reorder changes what it records; all as exact files, no folder.
- [ ] AC3 — The class: the same walk shows no other file the reorder must edit is missing; the result is recorded.
- [ ] AC4 — `plans/milestones.md` §Test files per card: the `f02-05` row names `helpers/server.ts`, and the collision row
  for `helpers/server.ts` lists `f02-05` beside `f02-05a.m1` and `f02-11`, with what holds each pair apart
  (`src/modules/orders` for f02-05 and f02-05a.m1, `depends_on` for f02-05 and f02-11, `src/instrumentation.ts` for the
  other pair) (round 2 Medium 4, same table).
- [ ] AC5 — No card's acceptance criteria change; `p5-milestone-reorder` gets a dated log note.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/planner.md` | role |
| `projects/ebook-generator/board/todo/p5-milestone-reorder.md` | the card to fix |
| `projects/ebook-generator/board/done/p5-speedup-milestones.md` §Review (round 2) | the verdict |
| `projects/ebook-generator/plans/milestones.md` §Dependency conflicts, §Test files per card | the four edges; AC4 |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Module exclusivity map | rows the edge removal falsifies |
| `projects/ebook-generator/board/todo/p6-f05-11-case-and-picture-off-sale.md` §Acceptance criteria (AC5) | the group in its closure |
| `projects/ebook-generator/plans/phase-5-gate.md` (grep -n `walk`) | whether the gate's walk records these closures |

## Out of scope

- The parent card's other scope — it is closed.
- Round 2 Mediums 2, 3 and 5 → `plans/known-issues-plans.md` §p5-speedup-milestones round 2.
- Doing the reorder itself → `p5-milestone-reorder`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29, 2 items fixed (two Files to load rows
  cited sections by names the plans do not use; corrected to §Risks and open questions and §3 No overlapping tasks).

**The walk (AC1).** Over the front matter of every open card (todo, in-progress, review), each edge dropped in turn; a
card is listed when its `depends_on` closure changes. Then each such card's text above its handoff log was searched for
the ids it loses, and every plan for the edge targets.

| Edge dropped | Closures that change | Texts that rely on a lost card |
|---|---|---|
| `f04-11` → `f11-09` | 19 cards lose up to 32 (f04-11, -12, -13; f05-04, -06 to -11; f08-03 to -08; f12-01, -02, -04) | `f05-11` (AC5's `p6-f11-02` group; line 42 via `f11-03` on `catalog`), `f04-12` (loads `done/` f03-13, f03-14), `f04-13` (loads `done/` f03-16); plans feature-05 map rows m/languages, m/catalog, m/orders + src/app and Risks row 3, feature-04 map rows m/languages, src/app and Risks row 10, `phase-5-gate.md` §1 item 28 and §3 (f05-11 AC5's nine groups) |
| `f08-01` → `f11-01` | `f08-01` loses 50 | `f08-01` (its Why: the closure holds f03-02, f03-15, f01-07; loads `done/` f03-02); feature-08 plan |
| `f12-02` → `f04-13` | `f12-02` loses 2, `f12-09` loses 1 | `f12-02` (its Why); feature-12 map row m/validator |
| `f12-05` → `f08-10` | `f12-05`, `-06`, `-07` lose 82, `f12-08` loses 9 | `f12-05` (loads `done/` f01-06), `f12-06` ("all in its closure": f01-02, f01-07, f03-09), `f12-07` (f03-09's tests); feature-12 map row src/app… and Risks row 12 |

| AC | Evidence |
|---|---|
| AC1 | The walk above, run with a script over `board/{todo,in-progress,review}/*.md` front matter on 2026-12-29. |
| AC2 | `p5-milestone-reorder` `modules:` gains `plans/feature-05-book-types.md`, `plans/phase-5-gate.md` (it records f05-11 AC5's closure, which edge 1 can change) and the cards `p6-f05-11`, `p6-f11-02`, `p6-f11-03`, `p6-f04-12`, `p6-f12-06`, `p6-f12-07`; 24 exact files, no folder. Files to load: one row each, with why; the walk is cited from this card. |
| AC3 | Every card and plan in the walk's third column is now in its `modules:` (the four edge cards, f04-13, f11-01, f11-09, f08-09, f08-10, f04-12, f05-11, f11-02, f11-03, f12-06, f12-07; plans feature-04, -05, -08, -11, -12, phase-5-gate, milestones, known-issues-plans). feature-01 and feature-09 maps end their chains at f09-10 and are unchanged by the four edges. |
| AC4 | `plans/milestones.md` §Test files per card: the f02-05 row names `helpers/server.ts`; the `helpers/server.ts` collision row lists f02-05, f02-05a.m1 and f02-11 with what holds each pair apart. |
| AC5 | No criterion changed: the reorder card's diff touches `modules:`, Files to load and its log only; dated log note added. |

Not verified: which replacement edges the reorder will choose; a choice that reaches a card outside this list is still a
re-cut under its AC2.

## Review

- Reviewer agent: `reviewer-plan`
- Round 1: FAIL, 2026-12-29 (fresh `reviewer-plan`, Opus 5.5 medium; pasted by the author on the coordinator's instruction)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | board/review/p5-speedup-milestones.f1-reorder-files-complete.md (Pre-flight walk, edge-3 row; AC3 evidence); board/todo/p6-f12-09-hindi-end-to-end.md:43, :61-62 (AC5); board/todo/p5-milestone-reorder.md:8 | Edge 3 (`f12-02` → `f04-13`) removes `p6-f04-13` from `p6-f12-09`'s closure. The card's own walk shows "`f12-09` loses 1", but its text column lists only `f12-02`. f12-09's "Why these dependencies" puts `tests/f04-e2e` upstream through "`p6-f12-02`'s `p6-f04-13`", and its AC5 runs `tests/f04-e2e` (`p6-f04-13`) "with no edit after every f12 card". `p6-f12-09` is not in the reorder card's `modules:` or Files to load. This is the same defect as the parent's round-2 High (f05-11 AC5 / f11-02). | Any reorder that removes or re-points edge 3 takes f04-13 out of f12-09's closure. f12-09 can then be claimed and run AC5 while `tests/f04-e2e` does not exist yet, or does not pass yet. Keeping f04-13 upstream means adding it to f12-09's `depends_on`, a file the reorder card does not hold. That is a re-cut under its AC2, the outcome this split card was meant to prevent. |
| 2 | High | board/todo/p6-f08-03-version-rules-tests.md:36 (§Why these dependencies); review card Pre-flight edge-1 row | Edge 1 (`f04-11` → `f11-09`) removes `p6-f03-15` (`library`, still in todo) from `p6-f08-03`'s closure. f08-03's only dependency reason is that "its closure holds `p6-f03-15` (`library`)…", so every check its `library.addVersion` suite needs exists before the suite is written. The walk lists f08-03 among the 19 changed closures, but not in the "texts that rely on a lost card" column. It is not in the reorder card's `modules:` either. | After the reorder, f08-03 can be claimed before f03-15 builds `library`, and the test-writer writes the rule-6 suite against an `addVersion` that is not there yet. The alternative is to keep f03-15 upstream by editing f08-03's `depends_on`, a file the reorder card does not hold, which forces a re-cut. |
| 3 | Medium | board/todo/p6-f05-04-lay-out-case-book.md:41-44 (§Why these dependencies) | f05-04's Why says every other open card on `languages` reaches `p6-f05-11` "through `p6-f04-12`, `p6-f04-11`, `p6-f11-09` and `p6-f09-10`". Edge 1 breaks that path: f05-11 loses f09-10 and f11-09. f05-04 is not named. | After the reorder, the collision reasoning in f05-04's Why is false. Nothing outside f05-04 is corrupted, but the reorder card's AC3 ("no other file the reorder must edit is missing") is not met. |
| 4 | Medium | board/todo/p5-milestone-reorder.md Files to load table; review card Pre-flight AC2 evidence ("Files to load: one row each, with why") | Six of the 24 `modules:` entries have no Files to load row: `p6-f04-13` (in the walk's text column: it loads `done/` f03-16, which leaves its closure), `p6-f11-01`, `p6-f11-09`, `p6-f08-09`, `p6-f08-10` and `plans/known-issues-plans.md`. | A reorder session that follows rule 3 never opens f04-13, so its stale Why survives the reorder. The AC2 evidence claim is false. |
| 5 | Low | review card Pre-flight walk table | The closure-loss counts are off. Over open cards (todo, in-progress, review) the walk gives f08-01 losing 63, not 50, and f12-05/06/07 losing 95, not 82 (62 and 94 over todo only). | Cosmetic. The lists of affected cards match, so no decision changes. |

Notes: Walk re-run by script over front matter in board/{todo,in-progress,review,blocked}, dropping each edge in turn, then text search of each changed card's body for lost ids. Edge 1 changes 19 cards, edge 2 f08-01, edge 3 f12-02 and f12-09, edge 4 f12-05 to f12-08, matching the card's list; the text search adds f12-09, f08-03 and f05-04 (rows 1-3). Plan rows named are covered. All 24 modules: entries are exact paths; p5-a22-remodule-screens.md does not exist yet (AC5 creates it), acceptable. Only p0f-55.m2 and this card hold any of the 24 files and both are in reorder's depends_on; none of the named card files can be claimed now. milestones.md collision rows :215 and :244 correct. Not verified: which replacement edges the reorder will choose.
````

- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: created by split.sh from p5-speedup-milestones round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: filled from round 2 High 1 on the coordinator's instruction; Medium 4 (same table) folded in as AC4. Milestone M2: `p5-milestone-reorder` now depends on it.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: done AC1-AC5 (walk recorded in Pre-flight). Next: review.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). AC1-AC5 done; pre-flight filled
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to in-progress/. round 1 FAIL: fixing Highs 1-2

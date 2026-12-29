---
id: p5-speedup-milestones.f1-reorder-files-complete
title: "p5-milestone-reorder names every file its ACs edit (feature-05 plan, f05-11, f11-02 and the rest); milestones.md server.ts rows"
phase: 5
agent: planner
reviewer: reviewer-plan
status: done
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
review_round: 2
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

- [x] AC1 — The reproduction's walk is run for each of the four edges and its output recorded in this card: every todo card
  whose `depends_on` closure changes and every plan section (feature plans' §Module exclusivity map and phase table,
  `plans/phase-5-gate.md`'s walk) that names such a closure.
- [x] AC2 — `p5-milestone-reorder`'s `modules:` and Files to load name every file AC1 lists that its AC2-AC4 would edit,
  at least `plans/feature-05-book-types.md`, `board/todo/p6-f05-11-case-and-picture-off-sale.md`,
  `board/todo/p6-f11-02-admin-refund-tests.md`, `board/todo/p6-f11-03-tier-prices-and-limits.md`, and
  `plans/phase-5-gate.md` if the reorder changes what it records; all as exact files, no folder.
- [x] AC3 — The class: the same walk shows no other file the reorder must edit is missing; the result is recorded.
- [x] AC4 — `plans/milestones.md` §Test files per card: the `f02-05` row names `helpers/server.ts`, and the collision row
  for `helpers/server.ts` lists `f02-05` beside `f02-05a.m1` and `f02-11`, with what holds each pair apart
  (`src/modules/orders` for f02-05 and f02-05a.m1, `depends_on` for f02-05 and f02-11, `src/instrumentation.ts` for the
  other pair) (round 2 Medium 4, same table).
- [x] AC5 — No card's acceptance criteria change; `p5-milestone-reorder` gets a dated log note.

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

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29 (after round 1), 2 items fixed (the
  round-1 Highs: `p6-f12-09` and `p6-f08-03` were missing; the first walk's text search matched only full ids, so it missed
  short ids such as `p6-f03-15`). Earlier pass, same date: 2 Files to load section names corrected.

**The walk (AC1, AC3), re-run by script after round 1** over the front matter of `board/{todo,in-progress,review,blocked}`:
each edge dropped in turn; for every card whose `depends_on` closure changes, its body above the handoff log is searched
for each lost id, full (`p6-f03-15-library-being-made`) or short (`p6-f03-15`, `f03-15`). Counts are as of this run (the
board moves; round 1's Low 5).

```
== drop f04-11-characters-show -> f11-09-admin-billing-country
  f04-11-characters-show: loses 32; text names: f09-10-pending-and-extra-payment-failed, f11-09-admin-billing-country
  f04-12-passed-and-disclaimer-shown: loses 32; text names: f02-14-deadlines-and-delay-notice, f03-13-progress-page, f03-14-ready-notice, f11-01-admin-gate, f11-07-overdue-orders, f11-09-admin-billing-country
  f04-13-validator-e2e: loses 32; text names: f03-16-every-order-ends-e2e
  f05-04-lay-out-case-book: loses 32; text names: f09-10-pending-and-extra-payment-failed, f11-09-admin-billing-country
  f05-06-lay-out-how-to-book: loses 32; text names: —
  f05-07-lay-out-picture-book: loses 32; text names: —
  f05-08-type-attempt-tests: loses 32; text names: —
  f05-09-attempt-makes-every-type: loses 32; text names: —
  f05-10-every-type-e2e: loses 22; text names: —
  f05-11-case-and-picture-off-sale: loses 32; text names: f09-01-refund-tests, f09-06-public-prices, f09-08-billing-country, f11-02-admin-refund-tests, f11-03-tier-prices-and-limits, f11-09-admin-billing-country
  f08-03-version-rules-tests: loses 32; text names: f03-15-library-being-made
  f08-04-download-a-version: loses 8; text names: —
  f08-05-book-page: loses 8; text names: —
  f08-06-my-library-list: loses 8; text names: —
  f08-07-remake-a-missing-file: loses 8; text names: —
  f08-08-rules-across-versions: loses 8; text names: —
  f12-01-language-check-tests: loses 32; text names: —
  f12-02-book-text-in-its-language: loses 32; text names: —
  f12-04-theme-fonts-draw-every-character: loses 32; text names: —
== drop f08-01-download-link-tests -> f11-01-admin-gate
  f08-01-download-link-tests: loses 49; text names: f01-07-refusals-and-sign-out, f03-02-first-version-in-library, f03-15-library-being-made, f11-01-admin-gate
== drop f12-02-book-text-in-its-language -> f04-13-validator-e2e
  f12-02-book-text-in-its-language: loses 2; text names: f04-12-passed-and-disclaimer-shown, f04-13-validator-e2e
  f12-09-hindi-end-to-end: loses 1; text names: f04-13-validator-e2e
== drop f12-05-public-pages-in-my-language -> f08-10-admin-files-not-made
  f12-05-public-pages-in-my-language: loses 81; text names: f01-06-sign-in-screens, f02-05-topic-refusal-on-form, f08-10-admin-files-not-made, f09-06-public-prices
  f12-06-change-app-language: loses 81; text names: f01-02-google-sign-in, f01-07-refusals-and-sign-out, f03-09-notify-by-email-and-in-app
  f12-07-titles-in-their-own-script: loses 81; text names: f01-04-email-link-sign-in, f03-09-notify-by-email-and-in-app
  f12-08-every-word-in-english-and-hindi: loses 9; text names: —
CARDS HIT: f04-11-characters-show f04-12-passed-and-disclaimer-shown f04-13-validator-e2e f05-04-lay-out-case-book f05-11-case-and-picture-off-sale f08-01-download-link-tests f08-03-version-rules-tests f12-02-book-text-in-its-language f12-05-public-pages-in-my-language f12-06-change-app-language f12-07-titles-in-their-own-script f12-09-hindi-end-to-end
```

Every card hit is named in `p5-milestone-reorder`'s `modules:` and Files to load, except `p6-f05-04` (its Why only;
round 1 Medium 3, filed verbatim in `plans/known-issues-plans.md` on the coordinator's instruction: no Medium-only card is
added). Plans: feature-04, -05, -08, -11, -12 maps and Risks rows, `phase-5-gate.md`, `milestones.md` are named;
feature-01 and feature-09 maps end at `f09-10` and are unchanged by the four edges.

| AC | Evidence |
|---|---|
| AC1 | The walk above. |
| AC2 | `p5-milestone-reorder` `modules:` (26 exact files) names `plans/feature-05-book-types.md`, `plans/phase-5-gate.md`, and the cards `p6-f05-11`, `p6-f11-02`, `p6-f11-03`, `p6-f04-12`, `p6-f12-06`, `p6-f12-07`, `p6-f12-09`, `p6-f08-03`, each with a Files to load row saying why. Six older entries still have no load row (round 1 Medium 4, filed). |
| AC3 | The walk's "text names" column against `modules:`: every hit is named but `p6-f05-04` (Medium 3, filed). |
| AC4 | `plans/milestones.md` §Test files per card: the f02-05 row names `helpers/server.ts`; the collision row lists f02-05, f02-05a.m1, f02-11 and what holds each pair apart (round 1 notes: correct). |
| AC5 | No criterion changed: the reorder card's diffs touch `modules:`, Files to load and its log only; dated log notes added. |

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

- Fix High 1: reproduced (edge 3 takes `p6-f04-13` out of `p6-f12-09`'s closure; its AC5 runs `tests/f04-e2e`). Changed: `p6-f12-09` added to the reorder card's `modules:` and Files to load. Verified: the walk above.
- Fix High 2: reproduced (edge 1 takes `p6-f03-15` out of `p6-f08-03`'s closure; its Why relies on it). Changed: `p6-f08-03` added the same way. Verified: the walk above.
- Mediums 3-4, Low 5: verbatim in `plans/known-issues-plans.md` §p5-speedup-milestones.f1-reorder-files-complete round 1; `known-issues-rule.sh` passes.
- Round 2: PASS, 2026-12-29 (fresh `reviewer-plan`, Opus 5.5 medium; pasted by the author on the coordinator's instruction)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | board/todo/p6-f12-08-every-word-in-english-and-hindi.md §Why these dependencies ("through `p6-f12-05` every open screen card: plan Risk 12"); board/todo/p5-milestone-reorder.md:8 | Edge 4 (`f12-05` → `f08-10`) takes 9 cards out of f12-08's closure: `p6-f08-01`, `-02`, `-04`, `-05`, `-06`, `-07`, `-09`, `-10` and `p6-f11-10`. Its Why says every open screen card is upstream through f12-05, but it names none of them by id. So the id text search cannot find it, and f12-08 is not in `modules:` or Files to load. AC2 ("every `page.tsx` ... opened") still runs: it checks fewer pages, and later pages are still caught when its test re-runs. So this is not an upstream test need. | After the reorder, f12-08's dependency reasoning is false. A reorder session that follows rule 3 never opens f12-08, so the stale Why survives. The reorder card's AC3 says no other file the reorder must edit is missing, and this card is one. Nothing outside f12-08 is corrupted. This is the same class as round 1 Medium 3 (f05-04). |

Notes: Walk re-run by own script over front matter in board/{todo,in-progress,review,blocked,done}, each of the 4 edges dropped in turn; each changed card's body above its handoff log searched for every lost id, full and short. Edge 1 changes 19 cards, edge 2 f08-01, edge 3 f12-02 and f12-09, edge 4 f12-05 to f12-08, matching the card's list. Every card whose text names a lost id is in modules:, except p6-f05-04 (filed Medium 3); p6-f02-01-order-form.f1/.m1 hits are false positives. High 1 closed (p6-f12-09 in modules: and Files to load). High 2 closed (p6-f08-03 in both). No other open card holds the two new files. Closure counts differ because the board moved (filed Low 5). Not verified: which replacement edges the reorder will choose.
````

Closure: Passed round 2; Medium 1 filed in `plans/known-issues-plans.md` §p5-speedup-milestones.f1-reorder-files-complete round 2.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: created by split.sh from p5-speedup-milestones round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: filled from round 2 High 1 on the coordinator's instruction; Medium 4 (same table) folded in as AC4. Milestone M2: `p5-milestone-reorder` now depends on it.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: done AC1-AC5 (walk recorded in Pre-flight). Next: review.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). AC1-AC5 done; pre-flight filled
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to in-progress/. round 1 FAIL: fixing Highs 1-2
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: round 1 Highs fixed, walk re-run with short-id search. Next: round 2.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 2). fixes done; ready for the next grading
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: round 2 PASS; Medium 1 filed. Parent AC3 ticked. Closing.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to done/. Passed: round 2 VERDICT: PASS

---
id: p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications
title: "B's `f08-07` extends C's `notifications` module before `f03-09` creates it"
phase: 5
agent: planner
status: done
modules: [projects/ebook-generator/plans/milestones.md, projects/ebook-generator/plans/INDEX.md, projects/ebook-generator/plans/known-issues-plans.md, projects/ebook-generator/plans/feature-02-order.md, projects/ebook-generator/plans/feature-03-generation.md, projects/ebook-generator/plans/feature-08-library.md, projects/ebook-generator/plans/feature-04-validator.md, projects/ebook-generator/board/todo/p6-f08-07-remake-a-missing-file.md, projects/ebook-generator/board/todo/p6-f08-02-remake-tests.md, projects/ebook-generator/board/todo/p6-f08-06-my-library-list.md, projects/ebook-generator/board/todo/p6-f02-09-price-shown-and-held.md, projects/ebook-generator/board/todo/p6-f03-09-notify-by-email-and-in-app.md, projects/ebook-generator/board/todo/p6-f03-14-ready-notice.md, projects/ebook-generator/board/todo/p6-f04-12-passed-and-disclaimer-shown.md]
depends_on: [p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order]
repo: knowledge-repo
severity: High
milestone: B
reviewer: reviewer-plan
parent: p5-reorder-milestones-b-to-e
depth: 1
source: review of p5-reorder-milestones-b-to-e round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-6ecbcbef
claimed_at: 2026-12-30T15:00:42+0530
branch: 
review_round: 1
review_lines: 1
---

# p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications — fix surviving finding: f08-07-needs-notifications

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

Round 2 of `p5-reorder-milestones-b-to-e`, unedited:

> | # | Severity | File:line | Finding | Concrete failure |
> |---|----------|-----------|---------|------------------|
> | 2 | High | board/todo/p6-f08-07-remake-a-missing-file.md:36, :40, :42-43 (AC1, AC3, AC4); p6-f08-02-remake-tests.md:43 (AC4); plans/feature-08-library.md:76; ebook-app `src/modules/` (no `notifications`, no `messaging`) | It is the same cause on `notifications`. `f08-07` (B, the last step of B's path) extends `notifications.notify` with `{key, inAppOnly}`. AC3 and AC4 send `file-ready` and `file-not-available` through it. AC1 needs "the tests `p6-f03-09` and `p6-f03-14` wrote" to pass unchanged. `notify` and the module are created by C's `f03-09`, which now follows `f08-07`. The feature-08 map (:76) now reads "m/notifications: 07, then C's f03-09", so the module is extended before it exists. `f08-07`'s Why (:36), which this card did not edit, still says that its closure holds `p6-f04-12`, "last on `notifications`". That is false now: `f04-12` and `f03-09` are both downstream. | When B's last card is claimed, `ebook-app/src/modules/notifications` does not exist (checked at `c969741`), and neither does the email path through `messaging`. `f08-07` cannot meet AC1, AC3 or AC4 unless it builds `f03-09`'s module. B's demo step "delete a stored file and see it remade" (milestones.md §B) therefore waits on C's `f03-09`, 5 cards into a chain that starts after `f08-07`. B does not close. |

## Reproduction

```sh
cd projects/ebook-generator
grep -n '^milestone\|^depends_on' board/todo/p6-f08-07-remake-a-missing-file.md board/todo/p6-f02-09-price-shown-and-held.md \
  board/todo/p6-f02-10-sensitive-tick-or-confirm.md board/todo/p6-f02-11-pay-accepts-order.md \
  board/todo/p6-f02-12-order-record.md board/todo/p6-f03-09-notify-by-email-and-in-app.md
grep -n 'notify\|p6-f03-09\|p6-f03-14\|p6-f04-12' board/todo/p6-f08-07-remake-a-missing-file.md   # Why, AC1, AC3, AC4
grep -n 'm/notifications' plans/feature-08-library.md
ls ../../../ebook-app/src/modules/ | grep -c 'notifications\|messaging'   # 0
```

Observed 2026-12-30 (at `73c794f8`): the B card `f08-07` (AC1, AC3, AC4) extends `notifications.notify` and needs the
suites of `f03-09` and `f03-14`, but the path runs the other way: `f03-09` (C) → `f02-12` (C) → `f02-11` (C) →
`f02-10` (C) → `f02-09` (C) → `f08-07` (B). `ebook-app/src/modules/` has no `notifications` or `messaging`; the
feature-08 map reads "m/notifications | 07, then C's f03-09, f03-14, f04-12".

## Acceptance criteria

- [x] AC1 — Given `p6-f08-07` AC1, AC3 and AC4 (the reproduction), then the B card no longer needs a C card's
      work that runs after it, in one of two ways, the choice and its reason in this card's log: (a) `f08-07` moves
      to C per the parent's AC2, after `f03-09` and `f03-14` (and `f04-12` if it stays last on `notifications`
      before it), with the edge `f02-09` → `f08-07` replaced so no cycle forms, and B's demo step "delete a stored
      file and see it remade" moved to §C in `plans/milestones.md`; or (b) `f08-07` stays B and none of its criteria
      needs `notifications` or the `f03-09`/`f03-14` suites, because the notice clauses are carried by a card that is
      in C and reaches `f03-09` (a changed criterion is recorded as an exception to the parent's "no criteria
      change", by coordinator decision). Either way `f08-07`'s Why and the feature-08 map's `m/notifications` row
      name a creator of the module that comes first. Shown by the reproduction: no B card extends or tests a module
      whose creating card it does not reach.
- [x] AC2 — The class: for every module a `todo/` B card holds, the card that creates it (no directory under
      `ebook-app/src/modules/` yet) is found, and each B card that holds a module whose creator is a later-milestone
      card it does not reach is listed in this card's log and fixed the same way.
- [x] AC3 — Given the board after the fix, then (a) the backward-edge count stays 0: no `todo/` card of milestone X
      depends, directly or through its dependencies, on a card of a later milestone (A < B < C < D < E < F, `side`
      unordered), by the parent's measure (its handoff log), counts before and after in this card's log; (b) no cycle;
      (c) no new module collision: the collision pairs, compared with `comm` against the count at this card's claim,
      show 0 added; (d) every edited card's `## Why these dependencies` names the module or criterion behind each
      changed edge and gets a dated log line, and the phase table and §Module exclusivity map of every edited feature
      plan match `depends_on`; (e) `plans/milestones.md` (at most 300 lines) records each moved card in §Dependency
      conflicts and §B/§C (Delivers, Demo, path), with the B and C chains measured again, and `plans/INDEX.md`'s row
      is current. Only files in `modules:` are edited; one more is a re-cut (claim-protocol §Module exclusivity).
- [x] AC4 — A regression check fails without the fix: the reproduction above, run at the parent's tip (`73c794f8`),
      shows the dependency path in the Observed line; run after the fix it shows the state AC1 requires. Both outputs
      are in this card's handoff log.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/todo/p6-f08-07-remake-a-missing-file.md` | the waiting card: Why, AC1, AC3, AC4 |
| `projects/ebook-generator/board/todo/p6-f03-09-notify-by-email-and-in-app.md` | creates `notifications`, `messaging` |
| front matter and `## Why these dependencies` of `p6-f02-09`, `p6-f03-14`, `p6-f04-12`, `p6-f08-02`, `p6-f08-06` | the edge `f02-09` → `f08-07` and the `notifications` chain |
| `projects/ebook-generator/plans/feature-08-library.md` §Module exclusivity map (row `m/notifications`) | the map the finding names |
| `projects/ebook-generator/plans/milestones.md` §B, §C, §Dependency conflicts | where moves are recorded |
| `projects/ebook-generator/plans/feature-02-order.md`, `feature-03-generation.md`, `feature-04-validator.md` §Phase table, §Module exclusivity map | AC3 (d) |
| `factory/skills/plan-feature/SKILL.md` §Module exclusivity | the collision rule |
| `projects/ebook-generator/board/done/p5-reorder-milestones-b-to-e.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- `f03-15`'s need of `f02-15` → `p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order` (this card waits on it: both edit `f02-09`, `f08-07` and the plans).
- Round 2's Medium and Low findings 3-9 → `plans/known-issues-plans.md` §p5-reorder-milestones-b-to-e round 2.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist (two kinds: **Plans** applied; **Operations card** not applicable, no sweep) on 2026-12-30, 1 item fixed: feature-08's phase-table row 07 lacked `src/worker`, which the card has held since `p5-generation-interface-decisions` D1; added, with a `src/worker` row in §Module exclusivity map.

| AC | Evidence | Met? |
|---|---|---|
| AC1 | Way (a), owner-delegated 2026-12-30: recommended option (reason in the log). `f08-07` and its test-first `f08-02` B → C, no criterion changed. `f08-07` depends on `f08-02`, `f09-10`; `f02-09`'s `f08-07` → `f08-06`; `f04-12`'s `f09-10` → `f08-07`; `f08-02`'s `f03-15` → `f03-14`. Script: `f08-07` reaches `f03-09`, `f03-14`: True, True; `f04-12` reaches `f08-07`: True; no cycle. `f08-07`'s Why names `f03-09` as the creator of `notifications`; feature-08 map `m/notifications`: "C's f03-09 (creates it), f03-14, then 07, f04-12". `milestones.md`: the remake demo step is in §C | yes |
| AC2 | Class script over every `todo/` B card's `ebook-app/src/modules/*` entries absent from ebook-app `origin/master` (`c969741`): at the claim (`ecb253d3`) one hit, `f08-07` × `notifications` (first holder; `f03-09`, `f03-14`, `f04-12` (C) not reached); after: none. Every other module a B card holds exists on `origin/master`; no B card holds `messaging` | yes |
| AC3 | (a) direct 0 → 0, waiting 0 → 0; (b) no cycle; (c) pairs 468 → 468, `comm` 0 added, 0 removed (vs `ecb253d3`); (d) the 4 edited cards each have a new Why and a dated log line; phase tables feature-02 row 7, feature-04 row 8, feature-08 rows 02, 07 and the maps of feature-02, -03, -04, -08 match `depends_on`; (e) `milestones.md` 298 lines: glance table (B 17 cards, chain 9; C 45, 33, 24 own), §B, §C (Delivers, Demo, path, Beside), §Dependency conflicts (row, measure line), §Next speed lever; `INDEX.md` rows 1, 9, 12. Every edited file is in `modules:`; stale text outside them in `known-issues-plans.md` F2-1, F2-2 | yes |
| AC4 | Reproduction at `73c794f8` and after, both in the log | yes |

## Review

- Reviewer agent: `reviewer-plan`
- Round 1: PASS, 2026-12-30 (fresh `reviewer-plan`; graded neither round of the parent)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/plans/known-issues-plans.md:294 (tag) vs :25 (INDEX line 18) | The new `.f2` paragraph sits inside .f1's section 18 and adds its own `Modules: library, app, languages`. The INDEX line for section 18 names only `orders`, `library`, `app`, so `languages` is in the section's tag but not on its INDEX line. review-loop §Finding every list says the two must match exactly. `known-issues-rule.sh` still passes, apparently because it reads only the section's first tag paragraph. | A planner whose plan schedules `languages` but none of `orders`/`library`/`app` picks sections from the INDEX, skips section 18, and misses F2-1 (stale `m/languages` rows in feature-01 and feature-05). That planner could re-add `f02-09` → `f08-07`, which would now be a cycle. Unlikely, because almost every such plan also holds `app`. |
| 2 | Low | projects/ebook-generator/plans/milestones.md:289 | The known-issues accounting row for `known-issues-f08` still says the remake entries were dropped as "(B, E)". The remake is C's now. | A reader looking for where the remake's known issues go is sent to B or E instead of C. No claim is affected. |
| 3 | Low | projects/ebook-generator/plans/milestones.md:263-264 | The §Method snapshot still gives "B 19, C 43 … B 10". The glance table (:29-30) and the measure line (:214) now say B 17 / chain 9 and C 45. The snapshot is dated, so it is not false, but the stale numbers sit next to the new ones. | Someone reporting progress from §Method gives B's chain as 10 cards. |

Notes: I checked commit 14e5a61d against the claim at ecb253d3 and the parent's tip 73c794f8, after `git pull --rebase` to e5ce3955. I edited nothing; my scratch scripts are in /private/tmp/claude-501/s/911132847170/scratchpad/rv/. All four acceptance criteria are met:
- Measurements: all of them reproduce, from my own script over todo, in-progress, review and blocked:
  - 155 open cards.
  - Edges to a later milestone: 0 → 0, direct and through dependencies. No cycle.
  - Collision pairs 468 → 468 when modules are matched by path prefix (384 → 384 by exact string); 0 added and 0 removed either way.
  - Chains: B 10 → 9 (all 9 are B's); C 33 → 33 (24 are C's); D 38; E 51. Card counts B 19 → 17, C 43 → 45.
  - The reproduction at 73c794f8 and at 14e5a61d matches the log word for word.
- New order is sound: `f08-07` now reaches `f03-09`, `f03-14`, `f08-06`, `f08-04` and `f09-04`, which covers every module it holds (`src/app`, `src/worker`, `library`, `blob-store`, `notifications`, `languages`). `f04-12` reaches `f08-07`, and `f08-02` reaches `f03-09` and `f03-15`.
- No B card needs a later milestone: no B card holds a module that is missing from ebook-app `origin/master` (c969741). I read the Goal, ACs and Files to load of every B card: each mention of a C, D or E card is a pointer or an out-of-scope line, not a need.
- No orphaned behaviour: 40+ cards no longer have `f08-07`/`f08-02` upstream. None of them mentions `remake`, `images.read`, `inAppOnly`, `unavailableFiles` or `blob-store.list`/`remove` in its criteria. `f08-08`, `-09` and `-10` still reach `f08-07`.
- Sibling .f1: its rows are intact in `milestones.md` §B and §Dependency conflicts (the `f03-15` row and both `f08-0x` rows), in its measure line, in `known-issues-plans.md` R2-1 to R2-4, in its INDEX wording and in `f02-09`'s log.
- Scope: every edited file is in `modules:`.
- Not verified: the stale rows F2-1 and F2-2 are outside the card's `modules:`. The author filed them as known issues and I confirmed they exist, but did not grade them further.
````

- Round 2: not needed

Closure: Passed (round 1). Medium 1 folded (coordinator decision, a recorded exception to rule 6: `languages` added to `known-issues-plans.md`'s INDEX line 18, and to the section's first `Modules:` line, which is the one `known-issues-rule.sh` reads; the script then passes with no FAIL). Lows 2-3 to `plans/known-issues-plans.md` §p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order: gaps found (rows F2-3, F2-4), word for word, not fixed.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-312bee73: created by split.sh from p5-reorder-milestones-b-to-e round 2 (depth 1).
- 2026-12-30 (planner, closing the parent): finding, reproduction and criteria filled in; milestone B, reviewer `reviewer-plan`.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef (planner): done, ready for review.
  **AC1, the choice: (a)**, owner-delegated 2026-12-30: recommended option. `f08-07` and `f08-02` move B → C. Why (a):
  `f08-07` is B's last card and nothing in B follows it, so moving it costs B one card and no criterion. `f08-02` (its
  test-first card) moves too: its AC2-AC4 drive `notify` and `notices`, and it loads `board/done/p6-f03-09`. (b) would
  change criteria on `f08-07`, `f08-02` and a C card, and that C card would also need `library` in its `modules:`. That
  is more criterion changes and a new collision risk, all to keep a remake demo in B that has no notice. B's cost: the demo
  step "delete a stored file and see it remade" moves to §C. Placement: `notifications` runs `f03-09` → … → `f03-14` →
  `f04-12` along C's line on `src/app`, so `f08-07` goes between `f09-10` (C's tail on `src/app`, `languages`; its closure
  holds `f03-09`, `f03-14`, `f09-04`, the last on `src/worker`) and `f04-12`. `f04-12` now depends on `f08-07`. `f02-09`'s
  edge `f08-07` → `f08-06`, B's last on `src/app`, `languages`, `orders`, so no cycle forms. `f08-02` depends on `f03-14`
  (its closure holds `f03-09`, `f03-15`). C's chain stays 33: `f08-06` replaces `f08-07` at its head and `f08-07` joins
  its tail, so 24 C cards are on it. `f08-07`'s AC1 suites (`f08-01`, `f08-04` to `-06`, `f03-03`, `f03-09`, `f03-14`)
  are all upstream now.
  **AC2, the class** (script `creators.py`: every `ebook-app/src/modules/*` entry of a `todo/` B card that is absent
  from `ebook-app` `origin/master` `c969741`, then the other open holders of it, in or out of the card's closure). At
  `ecb253d3` there was one hit: `f08-07` × `notifications`, with `f08-07` the first holder and `f03-09`, `f03-14`,
  `f04-12` (C) not reached. After the move there are none. No B card holds `messaging`. Closures that lost `f08-02`,
  `f08-07` (the C cards upstream of `f09-10` and beside it, and E's `f03-16`, `f05-10`, `f09-11`, `f11-02`) were grepped
  for `remake`, `images.read`, `inAppOnly`, `unavailableFiles`, `file-ready`, `file-not-available`, `f08-02` and `f08-07`.
  The only hit was `f02-09`'s Why, rewritten here. `f08-08` and `f08-09` still depend on `f08-07`, and their Whys hold
  stale text outside `modules:` (F2-2).
  **AC3 measure** (the parent's method, `measure.py` over todo, in-progress, review and blocked, extended to read the
  working tree). Claim `ecb253d3` → after: 155 open both times; direct 0 → 0; waiting 0 → 0; no cycle; pairs 468 → 468,
  `comm -13` 0, `comm -23` 0; chains B 10 → 9, C 33 → 33, D 38, E 51; counts B 19 → 17, C 43 → 45. The 11 existing
  pairs on `f08-07` (with side `…m1-gathered` cards) are unchanged. Outside `modules:`, stale but right in `depends_on`:
  feature-01 map rows :82-83, feature-05 :72 (F2-1); `f08-08`, `f08-09` Whys (F2-2). Both are filed in
  `known-issues-plans.md`.
  **AC4, before** (`git show 73c794f8:`, the reproduction's files):
```
p6-f08-07-remake-a-missing-file:9:depends_on: [p6-f08-02-remake-tests, p6-f08-06-my-library-list]
p6-f08-07-remake-a-missing-file:10:milestone: B
p6-f02-09-price-shown-and-held:9:depends_on: [p6-f02-03-quote-tests, p6-f02-08-form-complete-and-pages, p6-f02-map-sync, p6-f02-17-local-order-makes-the-book, p6-f08-07-remake-a-missing-file]
p6-f02-09-price-shown-and-held:10:milestone: C
p6-f03-09-notify-by-email-and-in-app:9:depends_on: [p6-f02-12-order-record]
p6-f03-09-notify-by-email-and-in-app:10:milestone: C
34:| 5 | p6-f08-07-remake-a-missing-file | A file that cannot be served is made again from stored content; told in the app | implementer (high) | high | src/app, m/library, m/blob-store, m/images, m/n
76:| m/notifications | 07, then C's f03-09, f03-14, f04-12 | 5 | No — C's f02-09 follows 07 (`p5-reorder-milestones-b-to-e` round 2) |
```
  **After** (the working tree; `ls ebook-app/src/modules | grep -c notifications\|messaging` is still 0, but its creator `f03-09` is now upstream of `f08-07`):
```
p6-f08-07-remake-a-missing-file:9:depends_on: [p6-f08-02-remake-tests, p6-f09-10-pending-and-extra-payment-failed]
p6-f08-07-remake-a-missing-file:10:milestone: C
p6-f08-02-remake-tests:9:depends_on: [p6-f03-14-ready-notice]
p6-f08-02-remake-tests:10:milestone: C
p6-f02-09-price-shown-and-held:9:depends_on: [p6-f02-03-quote-tests, p6-f02-08-form-complete-and-pages, p6-f02-map-sync, p6-f02-17-local-order-makes-the-book, p6-f08-06-my-library-list]
p6-f02-09-price-shown-and-held:10:milestone: C
p6-f04-12-passed-and-disclaimer-shown:9:depends_on: [p6-f04-07-version-validation-record, p6-f08-07-remake-a-missing-file]
p6-f04-12-passed-and-disclaimer-shown:10:milestone: C
p6-f03-09-notify-by-email-and-in-app:9:depends_on: [p6-f02-12-order-record]
p6-f03-09-notify-by-email-and-in-app:10:milestone: C
34:| 5 | p6-f08-07-remake-a-missing-file | A file that cannot be served is made again from stored content; told in the app | implementer (high) | high | src/app, src/worker, m/library, m/blob-store, m
79:| m/notifications | C's f03-09 (creates it), f03-14, then 07, f04-12 | 5 | No — 07 → f09-10 → … → f03-14 → … → f03-09; f04-12 → 07 (`p5-reorder-milestones-b-to-e.f2-f08-07-needs-n
0
```
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: released to review/ (round 1). f08-07, f08-02 moved B -> C (f08-07 after f09-10, before f04-12); class: no other B card holds an uncreated module; next: fresh reviewer-plan round 1
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef (planner, closing): round 1 PASS. Medium 1 folded by coordinator decision (INDEX line 18 += `languages`); Lows 2-3 filed word for word as F2-3, F2-4 in `plans/known-issues-plans.md`. To keep the list at 300 lines, the `.f2` paragraph now runs straight into its table, with no blank line between them. Next: `p0f-55-lean-review.m2-gathered`, `p0f-65-claim-prefix-aware-modules.m2-gathered`, `p5-a22-remodule-screens` no longer wait on this card.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: released to done/. Passed (round 1). Medium 1 folded (INDEX line 18 += languages); Lows 2-3 to plans/known-issues-plans.md F2-3, F2-4

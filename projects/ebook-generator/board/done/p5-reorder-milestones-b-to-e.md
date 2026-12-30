---
id: p5-reorder-milestones-b-to-e
title: "Re-order the shared-module chains so no B-E card waits on a card of a later milestone"
phase: 5
agent: planner
reviewer: reviewer-plan
status: done
modules: [projects/ebook-generator/plans/milestones.md, projects/ebook-generator/plans/INDEX.md, projects/ebook-generator/plans/known-issues-plans.md, projects/ebook-generator/plans/feature-01-accounts.md, projects/ebook-generator/plans/feature-03-generation.md, projects/ebook-generator/plans/feature-04-validator.md, projects/ebook-generator/plans/feature-05-book-types.md, projects/ebook-generator/plans/feature-08-library.md, projects/ebook-generator/plans/feature-11-admin.md, projects/ebook-generator/plans/feature-12-languages.md, projects/ebook-generator/board/todo/p6-f08-01-download-link-tests.md, projects/ebook-generator/board/todo/p6-f05-09-attempt-makes-every-type.md, projects/ebook-generator/board/todo/p6-f04-11-characters-show.md, projects/ebook-generator/board/todo/p6-f03-15-library-being-made.md, projects/ebook-generator/board/todo/p6-f08-03-version-rules-tests.md, projects/ebook-generator/board/todo/p6-f04-12-passed-and-disclaimer-shown.md, projects/ebook-generator/board/todo/p6-f05-11-case-and-picture-off-sale.md, projects/ebook-generator/board/todo/p6-f05-02-shared-front-pages.md, projects/ebook-generator/board/todo/p6-f12-02-book-text-in-its-language.md, projects/ebook-generator/board/todo/p6-f01-06-sign-in-screens.md, projects/ebook-generator/board/todo/p6-f12-05-public-pages-in-my-language.md, projects/ebook-generator/board/todo/p6-f05-04-lay-out-case-book.md, projects/ebook-generator/board/todo/p6-f12-08-every-word-in-english-and-hindi.md, projects/ebook-generator/board/todo/p5-a22-remodule-screens.md, projects/ebook-generator/board/todo/p6-f04-02-disclaimer-page-drawn.md, projects/ebook-generator/board/todo/p6-f04-07-version-validation-record.md, projects/ebook-generator/board/todo/p6-f03-14-ready-notice.md, projects/ebook-generator/board/todo/p6-f11-01-admin-gate.md, projects/ebook-generator/board/todo/p6-f03-16-every-order-ends-e2e.md, projects/ebook-generator/board/todo/p6-f11-09-admin-billing-country.md, projects/ebook-generator/board/todo/p6-f04-13-validator-e2e.md, projects/ebook-generator/board/todo/p6-f08-10-admin-files-not-made.md, projects/ebook-generator/plans/feature-02-order.md, projects/ebook-generator/board/todo/p6-f02-09-price-shown-and-held.md, projects/ebook-generator/board/todo/p6-f12-04-theme-fonts-draw-every-character.md, projects/ebook-generator/board/todo/p6-f03-11-save-only-a-passing-book.md, projects/ebook-generator/board/todo/p6-f08-04-download-a-version.md, projects/ebook-generator/board/todo/p6-f01-04-email-link-sign-in.md, projects/ebook-generator/board/todo/p6-f08-08-rules-across-versions.md]
depends_on: [p5-replan-milestones-a-f]
milestone: B
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-30T13:05:03+0530
branch: 
created: 2026-12-30
review_round: 2
review_lines: 1
---

# p5-reorder-milestones-b-to-e — B before C before D before E on the shared-module chains

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The feature plans chained every card on `src/app`, `languages`, `ui-kit`, `validator`, `layout` and `package.json` in
feature order (f02, f03, f01, f09, f11, then f08, f04, f12). Under milestones A-F (owner, 2026-12-30) eleven
`depends_on` edges make a card wait on a card of a later milestone (`plans/milestones.md` §Dependency conflicts), so B
(book types, library) cannot finish before C, and D before E. This card re-orders those chains with the same
exclusivity. It is the successor of `p5-milestone-reorder` (M3 before M4), folded 2026-12-30, and carries its
re-module seed. It runs beside A: it edits only the board.

## Acceptance criteria

- [x] AC1 — Given the board after this card, then no `todo/` card with milestone X depends, directly or through its
  dependencies, on a card of a later milestone (A < B < C < D < E < F; `side` is not ordered); a script run recorded in
  the handoff log shows it, with the count before and after.
- [ ] AC2 — Given each of the eleven edges in `plans/milestones.md` §Dependency conflicts, then it is removed or
  replaced: a replacement keeps the dependent card behind the last earlier card on every module the two share, and its
  `## Why these dependencies` says so; where an edge is a real test need, not serialisation, the card says why and the
  dependent card's milestone moves instead, recorded in `plans/milestones.md`. Only cards in `modules:` are edited; one
  more is a re-cut (claim-protocol §Module exclusivity).
  Unticked: broken by round 2's Highs, carried by `p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order`
  (`f03-15` → `f02-15`, a real need reversed) and `p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications`
  (`f08-07` → `f03-09`'s `notifications`).
- [x] AC3 — Given every module, then no two cards that can be claimable at once share it (the collision check, run and
  recorded), and each affected feature plan's §Module exclusivity map and phase table match the new `depends_on`; no
  card's acceptance criteria change, and each edited card gets a dated log line.
- [x] AC4 — Given `plans/milestones.md`, then §Dependency conflicts lists only the edges AC2 kept, the B-E critical paths
  and chain lengths are measured again, the file stays at most 300 lines, and `plans/INDEX.md`'s row is current.
- [x] AC5 — Given `plans/known-issues-plans.md` §p5-milestone-reorder, folded and §4-§7, then every entry is accounted
  (applied here, or dropped with a reason); and `board/todo/p5-a22-remodule-screens.md` is seeded as that section
  words it (depends on `p4-a22-languages-only`; first criterion "ADR 0011 is `accepted`, or the card is released
  untouched"; the edge list re-derived with `measure.py -v` and applied only when `diff_up.py` exits 0).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/planner.md` | role |
| `factory/skills/plan-feature/SKILL.md` §Module exclusivity | the collision rule |
| `projects/ebook-generator/plans/milestones.md` | milestones, §Dependency conflicts |
| `projects/ebook-generator/plans/known-issues-plans.md` §4-§7 and §p5-milestone-reorder, folded | AC5 |
| `projects/ebook-generator/architecture/module-map.md` §Files no module owns | exact module strings |
| `projects/ebook-generator/prototypes/app-route-split/README.md` §Edge list | the re-module seed's method |
| the front matter and `## Why these dependencies` of each card in `modules:` and of each card an edge points at | AC2 |
| each feature plan in `modules:`, §Phase table and §Module exclusivity map | AC3 |

## Out of scope

- Re-moduling `languages` per feature (ADR 0011, proposed) → `p5-a22-remodule-screens`, seeded here, after the owner accepts it.
- A's path → done by `p5-replan-milestones-a-f`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-30, 3 items fixed.
- [x] Round 2: checked again against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-30, 3 items fixed (a
  collision on `src/worker` between `f01-06` and `f03-worker-adapters` once `f01-06` left `f03-16`; a cycle risk,
  `f04-11` → `f12-04` against `f12-04` AC5, which names `f04-11`'s suite: reversed; `f05-11` AC3 needs C's routes: moved to C).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | scratch script (rules in the handoff log) on the board after commit `a2b3d843`: direct edges to a later milestone 0, todo cards waiting on one directly or not 0 (claim `e735cec2`: 11, 35) | yes |
| AC2 | the eleven, each in the handoff log (round 2 line); moves and removed needs in `plans/milestones.md` §Dependency conflicts; each edited card's Why names the module behind every edge; only `modules:` cards edited, after the round-2 re-cut (log) | yes |
| AC3 | collision pairs 425 → 422, 0 added (`comm` against the round-2 baseline; the 16 pairs on `p0f-67-faster-card-cycle` are not this card's); no cycle; phase tables and exclusivity maps of plans 01, 02, 03, 04, 05, 08, 11, 12 match; one criterion changed, `f08-01` AC4's test setup, by coordinator decision (owner-delegated: recommended option); every edited card has a dated log line | yes, with that recorded exception |
| AC4 | `plans/milestones.md` §Dependency conflicts lists no kept edge (none left); §B-§E paths and chains B 10, C 33, D 38, E 51 measured; 289 lines; `plans/INDEX.md` row current | yes |
| AC5 | `plans/known-issues-plans.md` §Accounted by p5-reorder-milestones-b-to-e; `board/todo/p5-a22-remodule-screens.md` seeded (AC1 "ADR 0011 is `accepted`, or the card is released untouched"; AC2 `measure.py -v`, `diff_up.py` exit 0) | yes |

**Round 1 fixes** (Highs 1-3; Medium 5 and Low 6 by coordinator decision; Medium 4 filed in `known-issues-plans.md`):

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 AC1 | yes: script at `efe511f2`, 7 direct, 29 transitive | re-cut (+6 cards, feature-02 plan); every shared module ordered B, C, D, E: `f02-09` → B's `f08-07`; `f04-11` → C's `f05-11`; `f11-01` → D's `f12-08` | script: 0 direct, 0 transitive; B 10, C 33, D 38, E 51 |
| 2 AC2 real needs | yes: the four kept edges | waiting card moved: `f05-11`, `f08-03`, `f08-08` B → C, `f12-02` D → E; need removed: `f08-01` (AC4 test setup, coordinator decision), `f01-06` (`f03-16` runs after it with Risk 3's setting); `f03-16`, `f04-13` back to E; `f04-02` stays B as scope (each B type card's AC draws or tests its page) | script; `grep -n '^milestone' board/todo/p6-{f05-11,f08-03,f08-08,f12-02,f03-16,f04-13}*.md` |
| 3 ordering-only edges | yes: `f05-11` → `f03-13`, `f05-04` → `f04-10`, `f08-01` → `f11-08` | all three removed; `f12-04` → `f04-11` (L1's need, and its AC5); `f08-04` → `f03-15` on its own card | script: 0 backward edges, 0 added pairs |
| 5 Pre-flight | yes | the AC table above | this section |
| 6 stale A counts | yes: `f03-17b` done at `c5157bf2` | `milestones.md` A 1, 154 open | `grep -n 'f03-17b' plans/milestones.md` |

| Item | Evidence |
|---|---|
| Collision check (first) | script run below: 410 pairs before and after, the same set (`comm` of the two pair lists: 0 added, 0 removed); every pair on an edited card is with a side `.m-gathered` card none of this card edits. Fixed: the seeded `p5-a22` made 2 new pairs (with `p0f-55…m2`, `p0f-65…m2` on the plans files), so it now depends on both |
| Cycle | none. Fixed: putting B's type cards after C's refunds made a cycle through `f03-16` → `f03-05a` → `f05-07`; the type cards go after `f03-13` instead |
| Feature criteria covered | no card's criteria, scope or review level changed; no card dropped |
| Finding every list | `known-issues-rule.sh` passes; `known-issues-plans.md` §4-§7, §10, §12, §14 (addressed to this card) loaded; each entry in its new §Accounted by p5-reorder-milestones-b-to-e |
| Seeded card fields | `p5-a22-remodule-screens`: id, agent, 45 `modules:` (no folder but the two plans files' and README's paths), `depends_on`, 5 criteria, Files to load by file, log line |
| Dependencies real | each changed edge says why in the card's Why: serialisation on named modules, or a real test need named by criterion (`f08-01` AC4, `f04-13` AC1/AC4, `f03-16` AC2, `f12-02` AC5); two edges protect cards outside `modules:` (`f05-04` → `f04-10` for `f12-04`; `f08-01` → `f11-08` for `f08-04`), said so. Fixed: `f03-16` E → D, as it waits only on D or earlier cards |
| Table, not prose | phase tables and exclusivity maps of plans 01, 03, 04, 05, 08, 11, 12 updated; `milestones.md` 300 lines |

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high`. Author: `planner`, Opus 5.5 at `high`.
- Round 1: FAIL, 2026-12-30 (fresh `reviewer-plan`, Opus 5.5 high)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | board/review/p5-reorder-milestones-b-to-e.md:42-44 (AC1); plans/milestones.md:198-211, :221 | AC1 is not met. 29 todo cards still wait, directly or through their dependencies, on a later milestone (35 at claim `e735cec2`), and 7 direct edges remain (11). Every ordered pair is still blocked. B's type cards `f05-04`, `-06`, `-07`, `-08` and `-09` each wait on 22 C cards, and B's library (`f08-01`, `-04` to `-08`) waits on 51 C and E cards. C's `f01-06`, `-07`, `f04-12` and `f09-04` to `-10` wait on D's `f03-05a` and `f03-16`. D's `f12-05` to `-08` wait on 8 E cards (`f11-01` to `-08`). The Goal, B before C and D before E, is not reached. The card names the undeclared modules it needed (`f02-09`, `f12-04`), but went to review with the criterion open instead of being re-cut (claim-protocol.md:267-269). | No milestone from B to D can be finished or demoed before the next one. B's demo (milestones.md:119-120) needs `f08-04` to `-07`, which follow C's sign-in and E's admin screens. A session following §Picking cards (:44) finds B's remaining cards unclaimable until C and most of E are done. That is the condition this card was cut to remove. |
| 2 | High | plans/milestones.md:193-207; board/todo/p6-f08-01-download-link-tests.md:9; p6-f08-03-version-rules-tests.md:9; p6-f05-09-attempt-makes-every-type.md:9; p6-f01-06-sign-in-screens.md:9 | AC2 says that where an edge is a real test need, "the dependent card's milestone moves instead". The four kept real-need edges do not follow it: `f08-01` (B) → `f11-01` (E), `f08-03` (B) → `f04-07` (C), `f05-09` (B) → `f04-05` (C) and `f01-06` (C) → `f03-16` (D). The plan either moves the card waited on (`f03-16` E→D, `f04-13` E→D, `f04-02` C→B) or moves nothing. It also writes a different rule into milestones.md:194-196 ("moving the dependent would take C's sign-in or B's library out"). | `f01-06` (C) still waits on `f03-16`, now in D, so C's sign-in cannot close before D's Hindi PDFs (`f03-05a`). `f08-01` still holds B's whole library behind E's admin gate. The milestone labels say B and C, the graph says otherwise, and milestones.md's B and C "Delivers" cannot be delivered in that order. |
| 3 | High | board/todo/p6-f05-11-case-and-picture-off-sale.md:9; p6-f05-04-lay-out-case-book.md:9; p6-f08-01-download-link-tests.md:9; plans/milestones.md:202-203, :206 | Replacements and additions create new backward edges, against AC2's "keeps the dependent card behind the last earlier card". `f05-11` (B) → `f04-12` (C) is replaced by `f05-11` → `f03-13`, which is still C and is serialisation, not a test need. `f05-04` (B) → `f04-10` (C) and `f08-01` (B) → `f11-08` (E) are new edges and not among the eleven. Of the 7 direct edges left, 5 were written by this card. | Measured against `e735cec2`, the later-milestone cards `f08-01` waits on grow from 36 to 51, and those of `f03-15` and `f08-02` grow from 14 to 22. A card meant to remove such waits pushes three B cards further behind C and E. The headline "11 → 7" hides this. |
| 4 | Medium | plans/milestones.md:105, :153-156; board/todo/p6-f03-16-every-order-ends-e2e.md AC2; p6-f04-13-validator-e2e.md AC1; board/done/p6-f02-16-form-refuses-what-a-cannot-make.md AC2-AC3 | The lift of A's English-only refusal, which this card's log line of 2026-12-30 hands it, has no card. The output records it as owed. It does not record that `f03-16` AC2 and `f04-13` AC1 each need a Hindi order, which `orders` refuses at the draft (f02-16 AC3). Both now wait on `f03-05a` but on no lifting card. | `f03-16` cannot pass AC2 until some uncarded card lifts the refusal. `f01-06` (C) waits on `f03-16`, so C's sign-in waits on work no card holds, and `f12-02` (D) waits the same way on `f04-13`. Medium only because the gap is recorded as owed; the orchestrator should judge whether a card is due now. |
| 5 | Medium | board/review/p5-reorder-milestones-b-to-e.md:78-90 | The Pre-flight has the reviewer-checklist table but no AC-to-evidence table (review-loop.md §Pre-flight: one row per AC with Met?). AC1's partial status appears only in the handoff log. | A reviewer or closer reading the Pre-flight sees every item ticked and no AC marked unmet. |
| 6 | Low | plans/milestones.md:28, :35, :215, :265 | A is given as "2 (`f02-17` in progress, `f03-17b` in review)", with 155 open cards. `f03-17b` went to done at `c5157bf2` (13:22:17), before this card's first commit, and the board at `f0f59746` has 154 open cards and A 1. | A reader waits on, or tries to finish, `f03-17b`, which is already closed. |

Notes: Scope: the five commits 3bfbd138, 300e49b4, f75b4e32, f0f59746 and 9be7c079, checked with my own front-matter script over todo/, in-progress/ and review/, done/ excluded, and module overlap by whole path segment as lib.sh `module_overlap` does. Measured: (a) todo cards waiting on a later milestone 35 → 29, direct 11 → 7. (b) No cycle at e735cec2 or efe511f2. (c) Pairs 410 at e735cec2 and 425 at efe511f2. The +16 all involve `p0f-67-faster-card-cycle` (seeded by another card, 6f1d1c8f), and the −1 is `f03-17b`, closed. This card adds 0 pairs, `p5-a22` is in none, and every pair on an edited card is with a side `.m-gathered` card, so collision-wise AC3 holds. (d) No acceptance-criteria section changed in these commits. The one AC change in the range is `f03-17…m1-gathered`, by bd6bf0af, another card. Milestone fields changed: `f04-02` C→B, `f03-16` E→D, `f04-13` E→D. (e) Chains B 42, C 28, D 45, E 51 (before 42/33/47/48), with own cards on each path 10/23/5/13, all matching milestones.md:29-32. milestones.md is 300 lines. Every edited file is in `modules:`. The plan tables and exclusivity maps I spot-checked (f03, f04, f05, f08, f01, f11, f12 rows) match `depends_on`. known-issues-rule.sh passes, and §4-§7, §10, §12 and §14 are each accounted. `p5-a22-remodule-screens` is seeded as AC5 words it. E's chain grew by 3 (recorded, with the alternative measured). I did not re-run the L1/L2 lever measurements.
````

- Round 2: FAIL, 2026-12-30 (fresh `reviewer-plan`, Opus 5.5 high; did not grade round 1)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | board/todo/p6-f03-15-library-being-made.md:36, :42 (AC3); p6-f02-15-failed-order-refund.md:47 (AC2); p6-f02-09-price-shown-and-held.md (depends_on `p6-f08-07`) | Round 2 puts all of C's chain after B's `f08-07` (`f02-09` → `f08-07`). This reverses a real test need on B's path. `f03-15` (B, path step 6) AC3 is "when `p6-f02-15`'s handler marks the order failed, then in that same `db.tx` `orders` calls `library.dropUnmade`". `f02-15` AC2 likewise calls `f03-15`'s `dropUnmade` "a later step" in its own `db.tx`. Up to `0b99cbe8`, `f03-15` reached `f02-15` through its dependencies. Now `f02-15` reaches `f03-15`. The Why (:36) names only module serialisation. AC2 says a real need moves the waiting card. | A B session claims `f03-15` and finds no `JobEnded` handler, no failed mark and no `billing.refund` (C's `f09-03`, `f02-15`). It cannot test AC3 without writing C's handler inside a B card. The alternative is FAIL or split. B's path stops at step 6 until C's chain, which now starts after B's last card, gets past `f02-15`. The 0/0 count holds on `depends_on`, but B still cannot finish before C. That was round 1's High 1 and 2. |
| 2 | High | board/todo/p6-f08-07-remake-a-missing-file.md:36, :40, :42-43 (AC1, AC3, AC4); p6-f08-02-remake-tests.md:43 (AC4); plans/feature-08-library.md:76; ebook-app `src/modules/` (no `notifications`, no `messaging`) | It is the same cause on `notifications`. `f08-07` (B, the last step of B's path) extends `notifications.notify` with `{key, inAppOnly}`. AC3 and AC4 send `file-ready` and `file-not-available` through it. AC1 needs "the tests `p6-f03-09` and `p6-f03-14` wrote" to pass unchanged. `notify` and the module are created by C's `f03-09`, which now follows `f08-07`. The feature-08 map (:76) now reads "m/notifications: 07, then C's f03-09", so the module is extended before it exists. `f08-07`'s Why (:36), which this card did not edit, still says that its closure holds `p6-f04-12`, "last on `notifications`". That is false now: `f04-12` and `f03-09` are both downstream. | When B's last card is claimed, `ebook-app/src/modules/notifications` does not exist (checked at `c969741`), and neither does the email path through `messaging`. `f08-07` cannot meet AC1, AC3 or AC4 unless it builds `f03-09`'s module. B's demo step "delete a stored file and see it remade" (milestones.md §B) therefore waits on C's `f03-09`, 5 cards into a chain that starts after `f08-07`. B does not close. |
| 3 | Medium | plans/feature-03-generation.md:43 | The phase-table row of `f03-14` lists Depends on "13, f01-04". The card depends on `f03-13` only, and since round 2 `f01-04` depends on `f03-14`. This is the round-1 edge, left stale. AC3 requires the phase tables to match. | A replanner or session that trusts the plan table writes `f03-14` → `f01-04` back. With `f01-04` → `f03-14` that is a cycle. Or a session waits on C's sign-in before the ready notice. The front matter is correct, so `claim.sh` order is unaffected. |
| 4 | Medium | board/todo/p6-f05-09-attempt-makes-every-type.md:44 (AC1); p6-f05-11-case-and-picture-off-sale.md:64 (AC5), :81; p6-f08-04-download-a-version.md:40; p6-f08-05-book-page.md:36, :40; p6-f08-06-my-library-list.md:40 | After the reversal, several "pass unchanged" criteria name suites of cards that are no longer upstream, and some Whys and loading rows are stale. `f05-09` AC1 names `f03-08`'s suite, which stays in `tests/PENDING` until C's `f03-11` and `-12`. `f05-11` AC5 names `f03-16` and `f11-02` (E). `f08-04` names `f01-01` and `f03-16`. `f08-05` names `f04-12`, and its Why says `f05-11` and `f04-07` are "both in its closure". `f08-06` names `f01-06` and `f03-16`. `f05-11` loads `board/done/p6-f11-03…`, which is E and will not be in `done/` yet. This card may not change criteria (AC3), so the stale text stays. | Each of those sessions has to decide whether a clause about a suite that does not exist yet counts as met. A literal reviewer FAILs `f05-09` AC1 when running `f03-08`'s suite by hand, because it fails until C. A wasted round each time. |
| 5 | Medium | board/todo/p6-f08-01-download-link-tests.md:44 (AC4) | One criterion changed against this card's own AC3 ("no card's acceptance criteria change"). The change is recorded as a coordinator decision, owner-delegated (recommended option). The tested behaviour is unchanged (B 404, visitor 401 while a recent link serves, admin gets a link); only the source of the test setup changed. No failure scenario identified. | It goes to the owner's bulk review as a recorded exception to AC3. |
| 6 | Medium | board/todo/p6-f03-11-save-only-a-passing-book.md (modules `writer`); p6-f12-03-writer-keeps-the-book-language.md; plans/milestones.md:205 | `f03-11` (C) and `f12-03` (D) share `ebook-app/src/modules/writer`, and neither reaches the other. The pair is older than this card and outside its `modules:` on the `f12-03` side. milestones.md says that "3 writer pairs on `f03-11`" were ordered, but does not record this fourth one. | Once both are claimable, `claim.sh` exit 3 decides by race: D's `f12-03` can take `writer` before C's `f03-11`, which is the reverse of milestone order. |
| 7 | Low | plans/milestones.md:124, :132, :33-41 | §C Delivers still lists "`f04-02` to `-10`", but `f04-02` is B. B's path begins "A's `f02-17` →", but `f04-02` has no such edge, and chain 10 does not count it. The counts read 154 open with 53 side. The board at `f5ddee65` has 155 with 54, because `f02-17…m1` was seeded at `0b99cbe8`. | A reader looks for `f04-02` in C, or waits on `f02-17`, which is now done. |
| 8 | Low | board/review/p5-reorder-milestones-b-to-e.md (Pre-flight AC1 row) | The AC1 evidence cites commit `a2b3d843`. That is the pre-rebase twin of `a5af9b3d` and is on no branch. | Another clone cannot check out that evidence. |
| 9 | Low | board/review/p5-reorder-milestones-b-to-e.md front matter, handoff log (round 2 re-cut) | `modules:` was widened by seven entries during the fix step, without the release to `todo/` that claim-protocol §Module exclusivity describes. Round 1 named the re-cut. The goal and criteria did not change. None of the seven was in flight, and a card in `review/` holds its modules. No failure scenario identified. | — |

Notes: Scope: diff `0b99cbe8..f5ddee65` (a5af9b3d, 2341f72a, 087e2d17, f5ddee65), round 1's findings, the sections they touch, and the B/C AC text of cards whose former upstream became downstream. My own front-matter script, run over todo/, in-progress/ and review/ with done/ excluded and overlap by whole path segment as in `module_overlap`. (a) Backward: direct 11 → 7 → 0; todo cards waiting directly or transitively 35 → 29 → 0 (e735cec2 / 0b99cbe8 / f5ddee65). (b) No cycle at any of these. (c) Pairs 471 → 468: 0 added, 3 removed (`f03-11` × `f05-01`, `-03`, `-05` on `writer`). Without the 46 on `f02-17…m1-gathered`, 425 → 422. 16 are on `p0f-67` in both. Non-side pairs: 8 at the claim, 5 now. (d) In these commits only `f08-01` AC4 changed (finding 5). Since the claim, `p5-a22` was seeded and three cards were edited by other cards. (e) B 10, C 33, D 38, E 51. Own cards on each path: 10, 23, 5, 13. All match milestones.md (289 lines). Round 1: High 1 is met as measured, but findings 1-2 above show B still needs C. High 2: `f08-03`, `f08-08` → C, `f12-02` → E and `f03-16`, `f04-13` → E are fixed. `f05-09` → `f04-05` was dropped (only the AC1 wording remains, finding 4). `f01-06` no longer waits on `f03-16`: sound, because `f01-06` AC5 keeps the stand-in in the test runner and Risk 3's setting covers `f03-16`. `f04-02` staying in B is accepted: it is B's scope, it waits only on done `f03-05`, and moving `f05-02` would empty B. High 3 is fixed. Every edited file is in `modules:`. known-issues-rule.sh passes. Plans 01, 02, 04, 05, 08, 11 and 12 match `depends_on`; feature-03 has one row off (finding 3). The pre-existing `f03-15` AC2 (sign out and in, C's `f01-07`) is not counted. The card still has `review_round: 1` and no `- Round 2:` line from release.sh. I added this line; the coordinator should check the round count before `split.sh`.
````

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): seeded as B's first card, the
  successor of `p5-milestone-reorder` under milestones A-F. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (`p5-replan-milestones-a-f` round 1, finding 5): `modules:` adds the waited-on side of each of the eleven edges (`f04-02`, `f04-07`, `f03-14`, `f11-01`, `f03-16`, `f11-09`, `f04-13`, `f08-10`; `f04-12` and `f04-11` were already in), so a reversed edge can be written on both cards.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f.f2-english-only-in-a`; coordinator decision, owner-delegated: recommended option): milestone A refuses any book language but English at the form (`p6-f02-16` AC2). Give the lift of that refusal to a D card that holds `orders` (as `p6-f02-10` and `p6-f05-11` lift the other two), after `p6-f03-05a-render-hindi`, and record it in `plans/milestones.md` §A's "What A leaves out".
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner): done, ready for review. Measured with a scratch script (not
  committed: no module holds it) over `board/{todo,in-progress,review,blocked}`, done cards excluded: depth = 1 + the
  deepest open `depends_on`; a backward edge = a card of milestone X waiting on Y later (A<…<F, `side` unordered); a
  collision pair = two open cards with module entries equal or one a path-segment prefix of the other, neither reaching
  the other through `depends_on`, not both in flight. Before (claim commit `e735cec2`): chains B 42, C 33, D 47, E 48;
  direct backward edges 11; todo cards waiting on a later milestone, directly or not, 35; pairs 410. After: B 42, C 28,
  D 45, E 51; direct 7; waiting 29; pairs 410 (same set). Key cards' depth before → after: `f05-07` 37 → 16, `f05-09`
  39 → 18, `f03-05a` 38 → 17, `f04-11` 32 → 29, `f12-02` 35 → 31, `f03-15` 13 → 17, `f01-06` 16 → 20.
  The eleven: `f05-02`→`f04-02` kept, `f04-02` C → B · `f05-09`→`f04-07` replaced by →`f04-05`, `f04-07`→`f05-09` ·
  `f03-15`→`f03-14` replaced by →`f05-07`, `f03-14`→`f01-04` · `f08-03`→`f04-12` replaced by →`f04-07` (real) ·
  `f04-11`→`f11-09` replaced by →`f04-12`, `f12-04`; `f11-01`→`f04-11` · `f12-05`→`f08-10` replaced by →`f08-07`;
  `f11-09`→`f12-08` · `f05-11`→`f04-12` replaced by →`f03-13` · `f08-01`→`f11-01` kept (AC4), +`f11-08` ·
  `f04-12`→`f04-11` replaced by →`f09-10` · `f01-06`→`f03-16` kept (Risk 3), `f03-16` E → D · `f12-02`→`f04-13` kept
  (AC5), `f04-13` E → D. Added real needs: `f03-16`, `f04-13` → `f03-05a` (their Hindi orders).
  AC1 is not met in full: 29 todo cards still wait on a later milestone, each through a kept conflict in `milestones.md`
  §Dependency conflicts. Clearing them needs cards outside `modules:` (`f02-09`, `f12-04`) or a criterion change
  (`f08-01` AC4), listed there as levers L1-L3 with measured chains. E is 3 longer (48 → 51): D's screens now precede
  E's last admin screens (edge 11 replaced); keeping that edge instead gives B 43, C 28, D 48, E 49. The English-only
  lift (log line above) has no card: no criterion may change here; named as owed in `milestones.md` §A.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, round 2 fixes): re-cut (claim-protocol §Module exclusivity), coordinator-directed: `modules:` += `plans/feature-02-order.md`, `p6-f02-09`, `p6-f12-04`, `p6-f03-11`, `p6-f08-04`, `p6-f01-04`, `p6-f08-08`, the cards a B-first order must edit. None was in flight (checked: `in-progress/` empty, `review/` holds `p6-f02-17` and the `f03-01…m1` `.f1` only).
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, round 2 fixes): done, for round 2. The eleven, as they stand:
  `f05-02`→`f04-02` kept, `f04-02` B (scope) · `f05-09`→`f04-07` removed (C's `generation` cards follow via `f03-11`→`f05-09`)
  · `f03-15`→`f03-14` replaced by →`f05-07`; C's chain follows B's library (`f02-09`→`f08-07`) · `f08-03`→`f04-12`
  replaced by →`f04-07`, `f08-03` and `f08-08` → C · `f04-11`→`f11-09` replaced by →`f05-11` (C's last on `languages`) ·
  `f12-05`→`f08-10` replaced by →`f04-11`; `f11-01`→`f12-08` · `f05-11`→`f04-12` kept, `f05-11` → C (AC3) ·
  `f08-01`→`f11-01` removed (AC4 test setup) · `f04-12`→`f04-11` replaced by →`f09-10` · `f01-06`→`f03-16` removed,
  `f03-16`→`f01-06` · `f12-02`→`f04-13` kept, `f12-02` → E (AC5). Measures: claim `e735cec2` B 42, C 33, D 47, E 48,
  direct 11, waiting 35, pairs 410; now B 10, C 33, D 38, E 51, direct 0, waiting 0, pairs 422 (baseline 425 at
  round 2's start, 0 added). E is 3 longer: every admin screen follows D, so `f11-10`, `f08-11` sit on its path.

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| f03-15-waits-on-failed-order | `p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order` |
| f08-07-needs-notifications | `p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications` |

See standards/review-loop.md#the-split.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73: round 2 FAIL; split into 2 fix card(s). Remaining scope closed, not parked.
- 2026-12-30 (planner, closing): fix cards `.f1`, `.f2` filled in (finding verbatim, reproduction, criteria; milestone B, `reviewer-plan`; `.f2` waits on `.f1`, both edit `f02-09`, `f08-07` and the plans). Round 2's Mediums 3-6 and Lows 7-9 recorded word for word in `plans/known-issues-plans.md` §p5-reorder-milestones-b-to-e round 2, findings 3-9. AC2 left unticked with both fix cards' ids. Note for the coordinator: `p5-a22-remodule-screens`, `p0f-65…m2-gathered` and `p0f-55…m2-gathered` share plans files with the fix cards and do not wait on them.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73: released to done/. round 2 split into 2 fix card(s)

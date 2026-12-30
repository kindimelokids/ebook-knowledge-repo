---
id: p5-a22-remodule-screens
title: "Re-module every todo card's languages entry per feature (ADR 0011), and its src/app entry per route once ADR 0013 is accepted, in one pass"
phase: 5
agent: planner
reviewer: reviewer-plan
status: review
modules: [projects/ebook-generator/plans/milestones.md, projects/ebook-generator/plans/known-issues-plans.md, projects/ebook-generator/prototypes/app-route-split/README.md, projects/ebook-generator/board/todo/p6-languages-catalogue-per-feature.md, projects/ebook-generator/board/todo/p6-f01-04-email-link-sign-in.md, projects/ebook-generator/board/todo/p6-f01-06-sign-in-screens.md, projects/ebook-generator/board/todo/p6-f01-07-refusals-and-sign-out.md, projects/ebook-generator/board/todo/p6-f02-01-order-form.m2-gathered.md, projects/ebook-generator/board/todo/p6-f02-09-price-shown-and-held.md, projects/ebook-generator/board/todo/p6-f02-10-sensitive-tick-or-confirm.md, projects/ebook-generator/board/todo/p6-f02-11-pay-accepts-order.md, projects/ebook-generator/board/todo/p6-f02-12-order-record.md, projects/ebook-generator/board/todo/p6-f02-14-deadlines-and-delay-notice.md, projects/ebook-generator/board/todo/p6-f02-15-failed-order-refund.md, projects/ebook-generator/board/todo/p6-f03-09-notify-by-email-and-in-app.md, projects/ebook-generator/board/todo/p6-f03-12-attempts-to-the-callers-policy.md, projects/ebook-generator/board/todo/p6-f03-13-progress-page.md, projects/ebook-generator/board/todo/p6-f03-14-ready-notice.md, projects/ebook-generator/board/todo/p6-f03-15-library-being-made.md, projects/ebook-generator/board/todo/p6-f04-11-characters-show.md, projects/ebook-generator/board/todo/p6-f04-12-passed-and-disclaimer-shown.md, projects/ebook-generator/board/todo/p6-f05-04-lay-out-case-book.md, projects/ebook-generator/board/todo/p6-f05-06-lay-out-how-to-book.md, projects/ebook-generator/board/todo/p6-f05-07-lay-out-picture-book.md, projects/ebook-generator/board/todo/p6-f05-11-case-and-picture-off-sale.md, projects/ebook-generator/board/todo/p6-f08-04-download-a-version.md, projects/ebook-generator/board/todo/p6-f08-05-book-page.md, projects/ebook-generator/board/todo/p6-f08-06-my-library-list.md, projects/ebook-generator/board/todo/p6-f08-07-remake-a-missing-file.md, projects/ebook-generator/board/todo/p6-f08-09-admin-downloads.md, projects/ebook-generator/board/todo/p6-f08-10-admin-files-not-made.md, projects/ebook-generator/board/todo/p6-f08-12-download-the-pdf-locally.m1-gathered.md, projects/ebook-generator/board/todo/p6-f09-03-refund-decided-and-issued.md, projects/ebook-generator/board/todo/p6-f09-04-refund-sweep-and-stop.md, projects/ebook-generator/board/todo/p6-f09-06-public-prices.md, projects/ebook-generator/board/todo/p6-f09-07-receipt.md, projects/ebook-generator/board/todo/p6-f09-08-billing-country.md, projects/ebook-generator/board/todo/p6-f09-09-duplicate-payment-refunded.md, projects/ebook-generator/board/todo/p6-f09-10-pending-and-extra-payment-failed.md, projects/ebook-generator/board/todo/p6-f11-01-admin-gate.md, projects/ebook-generator/board/todo/p6-f11-03-tier-prices-and-limits.md, projects/ebook-generator/board/todo/p6-f11-04-orders-and-order-page.md, projects/ebook-generator/board/todo/p6-f11-05-admin-refunds-a-book.md, projects/ebook-generator/board/todo/p6-f11-06-owner-refund-calls.md, projects/ebook-generator/board/todo/p6-f11-07-overdue-orders.md, projects/ebook-generator/board/todo/p6-f11-08-book-cost.md, projects/ebook-generator/board/todo/p6-f11-09-admin-billing-country.md, projects/ebook-generator/board/todo/p6-f12-05-public-pages-in-my-language.md, projects/ebook-generator/board/todo/p6-f12-06-change-app-language.md, projects/ebook-generator/board/todo/p6-f12-07-titles-in-their-own-script.md, projects/ebook-generator/board/todo/p6-f12-08-every-word-in-english-and-hindi.md]
depends_on: [p4-a24-app-route-split-remeasured, p4-a22-languages-only, p0f-65-claim-prefix-aware-modules, p5-reorder-milestones-b-to-e, p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications, p0f-55-lean-review.m2-gathered, p0f-65-claim-prefix-aware-modules.m2-gathered]
milestone: B
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-cf9b085a
claimed_at: 2026-12-30T18:25:13+0530
branch: 
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p5-a22-remodule-screens — `languages` per feature, and `src/app` per route if ADR 0013 passes, in one pass

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

ADR 0011 (accepted 2026-12-30) lets a card hold its own feature's words (`…/languages/catalogue/<fNN>`, plus `index.ts`
for a card that changes `languages`' code) instead of `languages` whole. ADR 0013 (proposed 2026-12-30, pending the owner)
lets a card hold the `src/app` route folders and root files it edits instead of `src/app` whole. This card re-modules every
todo card once, applies the `depends_on` edges the split frees, and seeds the one code card the re-moduled cards need first.
Measured on the board at `78f3ffb2` (`prototypes/app-route-split` README §Results), the chains to finish B, C, D, E go from
9/33/38/51 to 7/29/33/46 with ADR 0011, and to 7/26/30/42 with ADR 0013 too. Seeded by `p5-reorder-milestones-b-to-e` AC5;
re-carded by `p4-a24-app-route-split-remeasured` (AC4). The `modules:` list is the 47 todo cards that held
`ebook-app/src/modules/languages` or `ebook-app/src/app` whole at `78f3ffb2` (every card an edge of either list touches is
among them); a card that leaves `todo/` before this runs is not edited.

## Why these dependencies

`p4-a24-app-route-split-remeasured` wrote ADR 0013 and re-derived both edge lists; `p4-a22-languages-only` wrote ADR 0011.
`p0f-65-claim-prefix-aware-modules` makes a folder entry hold the paths under it, so `…/languages/catalogue/f08` beside
`…/languages`, and `…/src/app/new` beside `…/src/app`, are held apart (known-issues-plans §5 finding 3).
`p5-reorder-milestones-b-to-e` re-ordered the same cards' `depends_on` and holds `plans/milestones.md`.
`p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications`, `p0f-55-lean-review.m2-gathered` (`known-issues-plans.md`)
and `p0f-65-claim-prefix-aware-modules.m2-gathered` (`milestones.md`) are the cards before this one on those files.

## Acceptance criteria

- [x] AC1 — Given ADR 0011 `accepted` (it is, 2026-12-30), when the card starts, then it reads ADR 0013's status and logs it:
  `accepted` → this pass applies both (§Edge list, ADR 0013); `proposed` or `rejected` → ADR 0011 alone (§Edge list), every
  `src/app` entry stays as it is, and, if still `proposed`, a log line says the route pass is left for a follow-up card the
  planner seeds once the owner accepts ADR 0013.
- [x] AC2 — Given the board as it then stands, before any `depends_on` changes, then the list this pass applies and its
  whitelist are re-derived with `python3 -I ../prototypes/app-route-split/measure.py -v` (run from `board/`, or on a
  `git archive` copy of it so no other session moves it mid-run) and copied into README; no edge that another card has
  already removed or replaced is applied; and the list is applied only when `diff_up.py` (ADR 0011 alone) or
  `diff_up.py --0013` (both) exits 0 (exit 2: the board moved, re-derive). The command, the board commit and both exits
  are in the handoff log.
- [x] AC3 — Given every todo card that holds `ebook-app/src/modules/languages`, then it names `…/languages/catalogue/<fNN>`
  for its feature (and `…/languages/index.ts` only if its criteria change `languages`' code); `p6-f12-08` names
  `index.ts`, `catalogue/core` and every A-D feature folder (ADR 0011 Decision 4). If ADR 0013 is applied, every todo card
  that holds `ebook-app/src/app` names its route folders and root files by ADR 0013 Decisions 1-3, starting from
  `measure.py`'s `R` and checked against the card's criteria, its Goal's design ids and module-map-surface §Routes (the
  wider folder where the card leaves it open); otherwise `src/app` entries are unchanged. `ui-kit` entries are unchanged.
- [x] AC4 — Given the board after this card, then the collision check (every pair of open cards sharing a module entry by
  prefix is ordered by `depends_on`, or both are in flight) finds no new pair, no cycle, and no todo card of milestone X
  waits on a later milestone it did not wait on before; `plans/milestones.md`'s chain lengths are measured again
  (file at most 300 lines).
- [x] AC5 — Given each edited card, then its `## Why these dependencies` names the module behind every edge it keeps, it
  gets a dated log line, and no acceptance criterion changes.
- [x] AC6 — Given the re-moduled cards, then the code card `p6-languages-catalogue-per-feature` is seeded in `todo/`
  before them, and every re-moduled card that names a catalogue folder `depends_on` it: it moves the catalogue to
  `src/modules/languages/catalogue/<fNN>/` and `catalogue/core/` with `catalogue/index.ts` listing f01-f12 and core from
  the start, and a test that no key is defined twice (ADR 0011 Follow-ups); if ADR 0013 is applied, it also adds a test
  that `src/app`'s root holds only the files ADR 0013 Decision 2 lists, read from a list in the test, so a new root file
  fails until a card names it. It holds `ebook-app/src/modules/languages` whole, so it follows the in-flight cards on it;
  its effect on the chains is in AC4's measurement.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/planner.md` | role |
| `projects/ebook-generator/adr/0011-app-route-split.md` §Decision, §Consequences Follow-ups | the `languages` rules, the code card |
| `projects/ebook-generator/adr/0013-app-route-split-per-route.md` §Decision | status (AC1), the route rules (AC3) |
| `projects/ebook-generator/prototypes/app-route-split/README.md` §Edge list, §Edge list, ADR 0013, both §Whitelist, §Commands, §Rules | AC2 |
| `projects/ebook-generator/architecture/module-map.md` §Files no module owns; `module-map-surface.md` §Routes | the exact module strings (AC3) |
| `projects/ebook-generator/plans/milestones.md` §Dependency conflicts, §Next speed lever | AC4 |
| the front matter and `## Why these dependencies` of each card in `modules:` | AC3, AC5 |

## Out of scope

- Splitting `ui-kit` or the shared screen test files (ADR 0013 §Alternatives rejected: no gain).
- Any edit to a card's acceptance criteria.
- The code card's code: `p6-languages-catalogue-per-feature` writes it.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-30, 3 items fixed (the two gathered cards
  had no `## Why these dependencies`, added with an INDEX row; the code card's AC1 now says who owns a new `nav.*` key,
  known-issues-architecture-part2 §6 f7 and §9 f2; the first speed-lever sentence claimed no link holds a catalogue folder
  alone, but `f04-12` → `f04-11` does).

| AC | Evidence |
|---|---|
| AC1 | ADR 0013 `status: accepted` (owner, 2026-12-30): both ADRs applied; handoff log below |
| AC2 | `measure.py -v -w -d` on a `git archive` copy of `board/` at `e5f64719` (seeds 1 and 7, same bytes); README §Edge list, both whitelists; `diff_up.py` 0, `--0013` 0, `--upper` 1; README §Applied |
| AC3 | 46 cards re-moduled, `f02-01.m2` kept whole (Decision 3, 5); README §Applied table: the four rows that differ from `R` |
| AC4 | collision check 376 → 302 unordered pairs, none new; no cycle; 0 later-milestone waits; `milestones.md` 300 lines, chains B 6, C 25, D 29, E 41 |
| AC5 | each card's Why gains the entry behind each kept edge and a dated log line; the 47 cards' `## Acceptance criteria` sections compared byte for byte against `9157525f`: unchanged |
| AC6 | `todo/p6-languages-catalogue-per-feature.md` (commit `9157525f`), before the cards (`59fdf83a` onward); every card with a catalogue folder `depends_on` it |

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high`. Author: `planner`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` AC5): seeded from
  `known-issues-plans.md` §p5-milestone-reorder, folded, item 2. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (coordinator): depends on `p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications` (which follows `.f1`): both fix cards edit `plans/milestones.md` and `plans/known-issues-plans.md`, which this card holds too.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (coordinator): ADR 0011 accepted by the owner; waits on `p4-a24-app-route-split-remeasured`, which re-derives this card for one re-module pass (ADR 0011 now, the route split once ADR 0013 is accepted).
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (architect, `p4-a24-app-route-split-remeasured` AC4): re-carded for one pass (ADR 0011 now, ADR 0013 once accepted): AC1 (which ADRs apply), AC2 (`measure.py -v`, `diff_up.py` or `--0013` exit 0), AC3 (route entries), AC6 (the code card first); `modules:` re-derived at `78f3ffb2` (42 → 47 cards: `languages` or `src/app` whole). AC4, AC5 unchanged. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner): AC1: ADR 0013 is `accepted` (owner, 2026-12-30), so the pass
  applies ADR 0011 and ADR 0013 together. AC2: `cd board && python3 -I ../prototypes/app-route-split/measure.py -v -w -d`
  on a `git archive` copy at `e5f64719` (133 open; `PYTHONHASHSEED` 1 and 7 give the same bytes): both edge lists unchanged,
  whitelists re-derived (93, 151 losses: `f03-08a`, `f09-01` done; `f09-01.m1`, `.m2` new) and copied into README; then
  `diff_up.py` exit 0, `diff_up.py --0013` exit 0, `--upper` exit 1 (board `e5f64719`). The first run at `335b7b44`
  exited 1 on both (unwhitelisted `f03-08a`, `f09-01.m1`): the board had moved, re-derived as above.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner): commits `9157525f` (README re-derived, code card seeded),
  `59fdf83a`, `c5d2c5e8`, `33f73a7e`, `4ffee0cd` (the 47 cards, four batches), `c8f5681c` (milestones.md, README after),
  `f811af74` (known-issues accounting). Every listed card was still in `todo/`; none skipped. Owner-delegated
  2026-12-30, recommended option: `f02-01.m2` keeps `src/app` whole (its AC5 list for `src/app` has no path); `f08-07`
  + `api/library`, `f11-03`, `-04`, `-06`, `-07` + `admin/page.tsx`, `f12-07`, `-08` + six screens no open card held
  (known-issues-adr §ADR 0013 findings 1, 2, 4); two gathered cards gain a Why section. ADR 0013 Revisit check: E gains
  4 over ADR 0011 alone at `e5f64719` (45 → 41), not under 3. Left: known-issues-adr §ADR 0013 f3 (ADR 0011's status
  line names only Decision 2 as superseded) and part2 §9 f4 (`p6-f02-05…m1` AC2 cites `_wiring`), both outside this
  card's `modules:`. Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: released to review/ (round 1). 47 todo cards re-moduled (ADR 0011 + ADR 0013), code card seeded; diff_up 0 and --0013 0 at e5f64719; chains B 6, C 25, D 29, E 41; collision check: none new

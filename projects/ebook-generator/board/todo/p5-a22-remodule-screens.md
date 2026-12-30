---
id: p5-a22-remodule-screens
title: "Once ADR 0011 is accepted, re-module every todo card's languages entry to its feature's catalogue folder"
phase: 5
agent: planner
reviewer: reviewer-plan
status: todo
modules: [projects/ebook-generator/plans/milestones.md, projects/ebook-generator/plans/known-issues-plans.md, projects/ebook-generator/prototypes/app-route-split/README.md, projects/ebook-generator/board/todo/p6-f01-04-email-link-sign-in.md, projects/ebook-generator/board/todo/p6-f01-06-sign-in-screens.md, projects/ebook-generator/board/todo/p6-f01-07-refusals-and-sign-out.md, projects/ebook-generator/board/todo/p6-f02-09-price-shown-and-held.md, projects/ebook-generator/board/todo/p6-f02-10-sensitive-tick-or-confirm.md, projects/ebook-generator/board/todo/p6-f02-11-pay-accepts-order.md, projects/ebook-generator/board/todo/p6-f02-12-order-record.md, projects/ebook-generator/board/todo/p6-f02-14-deadlines-and-delay-notice.md, projects/ebook-generator/board/todo/p6-f02-15-failed-order-refund.md, projects/ebook-generator/board/todo/p6-f02-16-form-refuses-what-a-cannot-make.m1-gathered.md, projects/ebook-generator/board/todo/p6-f03-13-progress-page.md, projects/ebook-generator/board/todo/p6-f03-14-ready-notice.md, projects/ebook-generator/board/todo/p6-f03-15-library-being-made.md, projects/ebook-generator/board/todo/p6-f04-11-characters-show.md, projects/ebook-generator/board/todo/p6-f04-12-passed-and-disclaimer-shown.md, projects/ebook-generator/board/todo/p6-f05-04-lay-out-case-book.md, projects/ebook-generator/board/todo/p6-f05-06-lay-out-how-to-book.md, projects/ebook-generator/board/todo/p6-f05-07-lay-out-picture-book.md, projects/ebook-generator/board/todo/p6-f05-11-case-and-picture-off-sale.md, projects/ebook-generator/board/todo/p6-f08-04-download-a-version.md, projects/ebook-generator/board/todo/p6-f08-05-book-page.md, projects/ebook-generator/board/todo/p6-f08-06-my-library-list.md, projects/ebook-generator/board/todo/p6-f08-07-remake-a-missing-file.md, projects/ebook-generator/board/todo/p6-f08-09-admin-downloads.md, projects/ebook-generator/board/todo/p6-f08-10-admin-files-not-made.md, projects/ebook-generator/board/todo/p6-f09-03-refund-decided-and-issued.md, projects/ebook-generator/board/todo/p6-f09-06-public-prices.md, projects/ebook-generator/board/todo/p6-f09-07-receipt.md, projects/ebook-generator/board/todo/p6-f09-08-billing-country.md, projects/ebook-generator/board/todo/p6-f09-09-duplicate-payment-refunded.md, projects/ebook-generator/board/todo/p6-f09-10-pending-and-extra-payment-failed.md, projects/ebook-generator/board/todo/p6-f11-01-admin-gate.md, projects/ebook-generator/board/todo/p6-f11-03-tier-prices-and-limits.md, projects/ebook-generator/board/todo/p6-f11-04-orders-and-order-page.md, projects/ebook-generator/board/todo/p6-f11-05-admin-refunds-a-book.md, projects/ebook-generator/board/todo/p6-f11-06-owner-refund-calls.md, projects/ebook-generator/board/todo/p6-f11-07-overdue-orders.md, projects/ebook-generator/board/todo/p6-f11-08-book-cost.md, projects/ebook-generator/board/todo/p6-f11-09-admin-billing-country.md, projects/ebook-generator/board/todo/p6-f12-05-public-pages-in-my-language.md, projects/ebook-generator/board/todo/p6-f12-06-change-app-language.md, projects/ebook-generator/board/todo/p6-f12-08-every-word-in-english-and-hindi.md]
depends_on: [p4-a24-app-route-split-remeasured, p4-a22-languages-only, p0f-65-claim-prefix-aware-modules, p5-reorder-milestones-b-to-e, p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications, p0f-55-lean-review.m2-gathered, p0f-65-claim-prefix-aware-modules.m2-gathered]
milestone: B
repo: knowledge-repo
claimed_by:
claimed_at:
branch:
created: 2026-12-30
---

# p5-a22-remodule-screens — `languages` per feature on the board, after the owner accepts ADR 0011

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

ADR 0011 (proposed) lets a card hold its own feature's words (`…/languages/catalogue/<fNN>`, plus `index.ts` for a card
that changes `languages`' code) instead of `languages` whole; `src/app` and `ui-kit` stay whole. Once the owner accepts
it, this card re-modules every todo card's `languages` entry and applies the `depends_on` edges the split frees, so B to
E's screen cards stop queueing on `languages` alone. Seeded by `p5-reorder-milestones-b-to-e` AC5, from
`plans/known-issues-plans.md` §p5-milestone-reorder, folded, item 2. The `modules:` list is the 42 todo cards that held
`languages` on 2026-12-30; a card that leaves `todo/` before this runs is not edited.

## Why these dependencies

`p4-a22-languages-only` wrote ADR 0011 and the prototype's edge list. `p0f-65-claim-prefix-aware-modules` makes a folder
entry hold the paths under it, so `…/languages/catalogue/f08` beside `…/languages` is safe (known-issues-plans §5 finding
3). `p5-reorder-milestones-b-to-e` re-ordered the same cards' `depends_on` and holds `plans/milestones.md`. `p0f-55-lean-review.m2-gathered` (`known-issues-plans.md`) and `p0f-65-claim-prefix-aware-modules.m2-gathered`
(`milestones.md`) are the side cards before this one on those files.

## Acceptance criteria

- [ ] AC1 — ADR 0011 is `accepted`, or the card is released untouched (a log line says so).
- [ ] AC2 — Given the board as it then stands, before any `depends_on` changes, then README §Edge list and §Whitelist are
  re-derived with `python3 -I ../prototypes/app-route-split/measure.py -v` (run from `board/`), no edge that
  `p5-reorder-milestones-b-to-e` already removed or replaced is applied, and the list is applied only when
  `diff_up.py` exits 0 (exit 2: the board moved, re-derive); both runs are recorded in the handoff log.
- [ ] AC3 — Given every todo card that holds `ebook-app/src/modules/languages`, then it names `…/languages/catalogue/<fNN>`
  for its feature (and `…/languages/index.ts` only if its criteria change `languages`' code); `p6-f12-08` names
  `index.ts`, `catalogue/core` and every feature folder it checks; `src/app` and `ui-kit` entries are unchanged.
- [ ] AC4 — Given the board after this card, then the collision check (every pair of open cards sharing a module entry by
  prefix is ordered by `depends_on`, or both are in flight) finds no new pair, no cycle, and no todo card of milestone X
  waits on a later milestone it did not wait on before; `plans/milestones.md`'s chain lengths are measured again
  (file at most 300 lines).
- [ ] AC5 — Given each edited card, then its `## Why these dependencies` names the module behind every edge it keeps, it
  gets a dated log line, and no acceptance criterion changes.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/planner.md` | role |
| `projects/ebook-generator/adr/0011-app-route-split.md` | status, the decision, follow-ups |
| `projects/ebook-generator/prototypes/app-route-split/README.md` §Edge list, §Whitelist, §Commands, §Rules | AC2 |
| `projects/ebook-generator/architecture/module-map.md` §Files no module owns | the exact module strings (AC3) |
| `projects/ebook-generator/plans/milestones.md` §Dependency conflicts, §Next speed lever | AC4 |
| the front matter and `## Why these dependencies` of each card in `modules:` | AC3, AC5 |

## Out of scope

- Splitting `src/app` or `ui-kit` (ADR 0011 keeps both whole).
- Any edit to a card's acceptance criteria.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-plan.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high`. Author: `planner`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` AC5): seeded from
  `known-issues-plans.md` §p5-milestone-reorder, folded, item 2. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (coordinator): depends on `p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications` (which follows `.f1`): both fix cards edit `plans/milestones.md` and `plans/known-issues-plans.md`, which this card holds too.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (coordinator): ADR 0011 accepted by the owner; waits on `p4-a24-app-route-split-remeasured`, which re-derives this card for one re-module pass (ADR 0011 now, the route split once ADR 0013 is accepted).

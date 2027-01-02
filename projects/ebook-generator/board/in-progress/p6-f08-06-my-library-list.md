---
id: p6-f08-06-my-library-list
title: "See My Library: every book with its versions, refunded orders marked, the terms, and an empty state"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/app/library, ebook-app/src/app/terms, ebook-app/src/modules/library, ebook-app/src/modules/orders, ebook-app/src/modules/languages/catalogue/f08, ebook-app/src/modules/ui-kit]
depends_on: [p6-f08-05-book-page, p6-languages-catalogue-per-feature]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2027-01-02T05:53:01+0530
branch: card/p6-f08-06-my-library-list
created: 2026-12-29
---

# p6-f08-06-my-library-list — My Library: every book with its versions, refunded entries, the terms, the empty state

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

`/library` (A11) lists every book of the signed-in user with each version's number, time and origin, linking to its book page; keeps `p6-f03-15`'s being-made entry; lists a failed order, refunded, as the order with no file (feature-08 AC4, A7); shows the empty state; and links to `/terms`, which says the user owns the books (AC21, R21). `library.list` gains versions (plan §Library interface row 7). An admin-refunded book's mark is E's `p6-f11-05` (D7), which adds that state.

## Why these dependencies

`p6-f08-05` is the card before this one on `src/app`, `library`, `orders`, `languages`, `ui-kit` and adds `orders.listFor`.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/library`, `src/app/terms`; `languages` is now `catalogue/f08`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f08-05-book-page` (`languages/catalogue/f08`, `library`, `orders`, `src/app/library`, `ui-kit`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given `p6-f08-04`'s and `p6-f08-05`'s tests and the tests `p6-f03-15` wrote, then each passes unchanged; the commands and results are in this card's handoff log.
- [ ] AC2 — Given a signed-in user with books, when they open My Library, then `library.list(userId)` as row 7 shows every book with every version (number, time, origin in words), each linking to `/library/books/<bookId>`, and a book being made as `p6-f03-15` shows it (feature-08 AC1, AC3; A11 `#s-success`, `#s-progress`); later versions in tests are made as `p6-f08-05` AC2.
- [ ] AC3 — Given `orders.listFor` with a `failed` order (its job ended; the test drops its unmade book with `library.dropUnmade`, as `p6-f02-15` AC2 (C) will), then it is listed by its topic, marked "refunded", linking to its order's page, with no file and no book (AC4, A7).
- [ ] AC4 — Given a user with no book and no order, then the empty state with a way to start a book (A11 `#s-empty`; no balance, plan Risk 19); user B never sees A's books or orders; a visitor opening `/library` gets `302 /sign-in?returnTo=/library` (AC11, AC12).
- [ ] AC5 — Given the terms link, then `/terms` says the user owns the books and may sell, print and publish them anywhere (R21; AC21); its words and My Library's come from `languages` in English and Hindi, and the phone view has no sideways scroll at 360 px (A11 `#s-phone`).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-08-library.md` §Library interface (rows 4, 6, 7), §Risks rows 6, 8, 9, 19 | the calls; the AC4 reading; terms; balance later |
| `projects/ebook-generator/specs/features/feature-08-library.md` §Acceptance criteria (AC1-AC4, AC6, AC11, AC12, AC21), §Assumptions (A7), §Open questions (D5, D7) | the behaviour |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Acceptance criteria (AC16) | no book from a failed order |
| `projects/ebook-generator/board/done/p6-f03-15-library-being-made.md` §Acceptance criteria | the screen this card extends |
| `projects/ebook-generator/specs/SPEC.md` §Core flows (F8, the R21 sentence) | what the terms say |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `library`, `orders`) | interfaces |
| `projects/ebook-generator/design/app/direction-2/a11-my-library.html` (`#s-empty`, `#s-progress`, `#s-success`, `#s-phone`) | A11 |
| `projects/ebook-generator/design/app/direction-2/tokens.md` | the only values a screen uses |
| `projects/ebook-generator/specs/features/known-issues-f08.md` whole | by the rule; each entry is accounted in the plan, none is this card's criterion; §4 (p5-06-plan-f08-library round 1, findings 1-14, this plan's review) added 2026-12-29 by the coordinator's loading edit |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9; §p5-02-plan-f03-generation round 2, findings 3-7; §p5-02-plan-f03-generation.f2-fence-decides-outcome round 1, findings 2, 4-6; §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 1, findings 4-13; §p5-03-plan-f04-validator round 2, findings 3-6; §p5-03-plan-f04-validator.f1-suite-walk-upstream-only round 1, findings 1-2; §p5-03-plan-f04-validator.f2-never-shown-not-pictographic round 1, findings 4-5; §p5-03-plan-f04-validator.f2-never-shown-not-pictographic round 2, findings 1-5 | by the rule; each entry is accounted in the plan, none is this card's criterion; §6-§8 (tagged `validator`, `languages`) added 2026-12-29 by the coordinator (p5-06 round 1 finding 1) |
| `projects/ebook-generator/specs/features/known-issues-f02.md` whole | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f01.md` §p5-07-plan-f01-accounts round 2, findings 3-6; §p5-07-plan-f01-accounts round 1, findings 4-6; §p5-07-plan-f01-accounts.f2-link-reason-after-24h round 1, findings 1-6 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10; §p5-04-plan-f05-book-types round 2, findings 2-5; §p5-04-plan-f05-book-types.f1-off-sale-card-payment-depth round 1, findings 1-2 | by the rule; each entry is accounted in the plan, none is this card's criterion; §6 (tagged `orders`) added 2026-12-29 by the coordinator (p5-06 round 1 finding 1) |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-10; §p5-05-plan-f09-payments round 2, findings 11-15 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7 | by the rule (§4 tagged `orders`, `languages`); §4 finding 4 is AC3 |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule; each entry is accounted in the plan, none is this card's criterion |

Known-issues lists by the rule for `library`, `orders`, `app`, `languages`, `ui-kit` (re-run 2026-12-29): the 9 above; no other list or section names them (re-checked 2026-12-29 after p5-06 round 1 finding 1). `specs/known-issues-spec.md` is read at planning cards, not build cards; `architecture/known-issues-architecture.md` §5 and §7 are tagged none.

## Out of scope

- The credit balance on the screen → feature 09's credits slice. Free previews (AC5) → the later previews plan.
- A book whose order the admin refunded, marked "refunded" with its versions (AC6, D7) → `p6-f11-05` AC2 (E), which adds `refunded-by-admin`.
- A book refunded as unfixable → feature 10's plan, shown the same way. Full terms of service → the owner and a lawyer (plan Risk 9).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-06-plan-f08-library` (plan `plans/feature-08-library.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: coordinator-delegated loading edit after `p5-06-plan-f08-library` round 1 (PASS): Files to load now names known-issues-f08 §4 (p5-06-plan-f08-library round 1, findings 1-14) named in its whole-list row; known-issues-f04 §6, §7, §8; known-issues-f05 §6. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f03-15`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2`): `orders.listFor` is now built by `p6-f02-11`, not this card (map `orders` row; f08 plan row 6, Risk 13); this card reads it. No criterion changed. (Superseded 2026-12-30 by `p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order`: B runs before C, so `p6-f08-05` builds `listFor` and `p6-f02-11` reads it; the map's `orders` row is the architect's, `known-issues-plans.md` G3.)
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order` AC2, the class; criterion change by coordinator decision, the fix card's AC1 (b), an exception to the parent's "no criteria change"): AC1 no longer names the tests `p6-f01-06` (C) wrote or `tests/f03-e2e` (`p6-f03-16`, E), with plan Risk 6's note on `f03-16` AC4: neither exists before this card, which reaches neither (known-issues-plans §p5-reorder-milestones-b-to-e round 2, finding 4). AC3's failed order: the test drops the unmade book itself, since the drop in the refund `db.tx` moved from `p6-f03-15` to `p6-f02-15` AC2 (C). AC3's `refunded-by-admin` book still needs E's `p6-f11-05`, which no B card reaches: outside this card's modules, handed to the coordinator (the fix card's log). depends_on unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `.f1-f03-15-waits-on-failed-order` round 1, High 1; coordinator decision, owner-delegated 2026-12-30: recommended option): AC3's `refunded-by-admin` clause (a state only E's `p6-f11-05` makes) moved to `p6-f11-05` AC2; AC3 keeps B's `failed` order. Goal and Out of scope follow. `listFor` is `p6-f08-05`'s (M2). In the running B app a failed order shows here as "refunded" and its book as being made, with no refund made until C (`known-issues-plans.md` G2). depends_on unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/library`, `src/app/terms`; `catalogue/f08`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7 (implementer, `p6-f03-15-library-being-made` round 1, Medium 5; owner-delegated 2026-12-31: recommended option): `p6-f03-15`'s tests assert My Library's "Download" link as the local route `/library/versions/<versionId>/screen.pdf` and open it in local mode (`test/library-being-made.test.ts`, round 1 review at :210 and :294, now :243 and :343-349 at branch head `d478953`, each under a comment naming `p6-f08-04` as the card to replace it). When this card replaces that route with the 15-minute link, its AC1 ("`p6-f03-15`'s tests pass unchanged") allows updating those link assertions, and only those. No criterion changed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7 (implementer, `p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts`): the link assertions of the line above are now at `test/library-being-made.test.ts` :280 and :380-386 (branch `card/p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts` at `5422b12`), each still under its comment naming `p6-f08-04`. `entryOf` now finds a card by its `data-book`, whatever its last control, so a Download button in place of the link leaves the card's other assertions standing; `listFor`'s `acceptedAt` and `endedAt` are ISO 8601 UTC strings (`endedAt` null while running), as the f08 plan's §Library interface says.
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.

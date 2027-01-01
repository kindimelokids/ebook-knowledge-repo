---
id: p6-f08-05-book-page
title: "Open a book's page: every version, what made it, its check, and a screen PDF download for each"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/app/library, ebook-app/src/modules/library, ebook-app/src/modules/orders, ebook-app/src/modules/languages/catalogue/f08, ebook-app/src/modules/ui-kit]
depends_on: [p6-f08-04-download-a-version, p6-languages-catalogue-per-feature]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2027-01-02T02:37:04+0530
branch: card/p6-f08-05-book-page
created: 2026-12-29
---

# p6-f08-05-book-page — A book's page: its versions, what made each, its check, a download per version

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

`/library/books/<bookId>` (A12) lists a book's versions newest first, each with its number, when it was made and what made it (D5), "Passed our quality checks" and any disclaimer page added and why, from its record (feature-04 AC24, AC28; feature-04 plan Risk 6), and a "Download screen PDF" control that calls `p6-f08-04`'s route and opens the link. It adds `orders.listFor` (plan §Library interface row 6) with the order states B has; `p6-f08-06` and C's `p6-f02-11` read it. A book whose order the admin refunded is marked "refunded" here by E's `p6-f11-05` (D7), which adds that state.

## Why these dependencies

`p6-f08-04` is the card before this one on `src/app`, `library`, `languages`, `ui-kit` and gives the route the button calls; through it `p6-f03-15` is the last card before this one on `orders`. No C card is in its closure (`p5-reorder-milestones-b-to-e` round 2: B before C): AC3's record is stored by its own test (`library.addVersion` takes any record, `p6-f03-02`, done), and `p6-f04-07` (C) later makes `generation` write that shape.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/library`; `languages` is now `catalogue/f08`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f08-04-download-a-version` (`languages/catalogue/f08`, `library`, `ui-kit`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given `p6-f08-01`'s suite, `p6-f08-04`'s tests and the tests `p6-f03-15` wrote, then each passes unchanged; the commands and results are in this card's handoff log.
- [ ] AC2 — Given a signed-in owner of a book with versions 1 to k (the test's later versions are copies of version 1's content with origins `edit`, `rewrite` and `fix` and `madeFrom` version 1, so `p6-f08-08`'s rules keep them valid), when they open its page, then every version is listed newest first with its number, its time and its origin in words, each with one "Download screen PDF" that gets a link from `POST /api/library/download` and opens it; no other format and no delete control are shown (feature-08 AC1, AC2, AC7, AC25; A12 `#s-success`).
- [ ] AC3 — Given a version's record (`library.version(id)`, feature 04's `ValidationRecord`, stored by the test with `library.addVersion` in feature-04 plan §Validator interface's shape), then the page shows "Passed our quality checks" and, when `disclaimer` is set, that a disclaimer page was added and why: the user's tick, or the AI judge with the kinds found (feature-04 AC24, AC28).
- [ ] AC4 — Given `orders.listFor(userId)`, built here with row 6's shape and the states B has (`accepted`, `delivered`, `failed`; `refunded-by-admin` comes with E's `p6-f11-05`), then it answers the user's accepted orders, newest first, and never another user's; another user's book id shows the same not-found page as an unknown one; a visitor gets `302 /sign-in?returnTo=<path>` (AC11, AC12).
- [ ] AC5 — Given English or Hindi and a 360 px window, then the words come from `languages`, times show in the user's language, and the phone view has no sideways scroll, as `p6-f02-01` AC5 (A12 `#s-phone`).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-08-library.md` §Library interface (rows 1, 4, 6, 7), §Risks rows 8, 13 | the calls; `listFor`, built here |
| `projects/ebook-generator/specs/features/feature-08-library.md` §Acceptance criteria (AC1, AC2, AC6, AC7, AC11, AC12, AC25), §Open questions (D5, D7) | the behaviour |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §Acceptance criteria (AC24, AC28) | what the version tells |
| `projects/ebook-generator/plans/feature-04-validator.md` §Validator interface (row `ValidationRecord`) | the record read |
| `projects/ebook-generator/plans/feature-11-admin.md` §Admin interface (row `orders.order`) | the order states |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `library`, `orders`) | interfaces |
| `projects/ebook-generator/design/app/direction-2/a12-book-page.html` (`#s-success`, `#s-phone`) | A12 (`#s-refunded` is `p6-f11-05`'s) |
| `projects/ebook-generator/design/app/direction-2/tokens.md` | the only values a screen uses |
| `projects/ebook-generator/specs/features/known-issues-f08.md` whole | by the rule; each entry is accounted in the plan, none is this card's criterion; §4 (p5-06-plan-f08-library round 1, findings 1-14, this plan's review) added 2026-12-29 by the coordinator's loading edit |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9; §p5-02-plan-f03-generation round 2, findings 3-7; §p5-02-plan-f03-generation.f2-fence-decides-outcome round 1, findings 2, 4-6; §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 1, findings 4-13; §p5-03-plan-f04-validator round 2, findings 3-6; §p5-03-plan-f04-validator.f1-suite-walk-upstream-only round 1, findings 1-2; §p5-03-plan-f04-validator.f2-never-shown-not-pictographic round 1, findings 4-5; §p5-03-plan-f04-validator.f2-never-shown-not-pictographic round 2, findings 1-5 | by the rule; each entry is accounted in the plan, none is this card's criterion; §6-§8 (tagged `validator`, `languages`) added 2026-12-29 by the coordinator (p5-06 round 1 finding 1) |
| `projects/ebook-generator/specs/features/known-issues-f02.md` whole | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f01.md` §p5-07-plan-f01-accounts round 2, findings 3-6; §p5-07-plan-f01-accounts round 1, findings 4-6; §p5-07-plan-f01-accounts.f2-link-reason-after-24h round 1, findings 1-6 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10; §p5-04-plan-f05-book-types round 2, findings 2-5; §p5-04-plan-f05-book-types.f1-off-sale-card-payment-depth round 1, findings 1-2 | by the rule; each entry is accounted in the plan, none is this card's criterion; §6 (tagged `orders`) added 2026-12-29 by the coordinator (p5-06 round 1 finding 1) |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-10; §p5-05-plan-f09-payments round 2, findings 11-15 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7 | by the rule (§4 tagged `orders`, `languages`); §4 finding 4 is AC4 |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule; each entry is accounted in the plan, none is this card's criterion |

Known-issues lists by the rule for `library`, `orders`, `app`, `languages`, `ui-kit` (re-run 2026-12-29): the 9 above; no other list or section names them (re-checked 2026-12-29 after p5-06 round 1 finding 1). `specs/known-issues-spec.md` is read at planning cards, not build cards; `architecture/known-issues-architecture.md` §5 and §7 are tagged none.

## Out of scope

- My Library's list → `p6-f08-06`. Being made again (A12 `#s-progress`) → `p6-f08-07`.
- A book whose order the admin refunded, marked "refunded" and still downloading (D7; A12 `#s-refunded`) → `p6-f11-05` AC2 (E), which adds `refunded-by-admin`.
- Deleting a book (A12 `#s-delete`), print files, EPUB, the wrap cover's printer → feature 08's later slice.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-06-plan-f08-library` (plan `plans/feature-08-library.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: coordinator-delegated loading edit after `p5-06-plan-f08-library` round 1 (PASS): Files to load now names known-issues-f08 §4 (p5-06-plan-f08-library round 1, findings 1-14) named in its whole-list row; known-issues-f04 §6, §7, §8; known-issues-f05 §6. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2`): `orders.listFor` is now built by `p6-f02-11`, not this card (map `orders` row; f08 plan row 6, Risk 13); this card reads it. No criterion changed. (Superseded 2026-12-30 by `p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order`: B runs before C, so `p6-f08-05` builds `listFor` and `p6-f02-11` reads it; the map's `orders` row is the architect's, `known-issues-plans.md` G3.)
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order` AC2, the class; criterion change by coordinator decision, the fix card's AC1 (b), an exception to the parent's "no criteria change"): AC1 no longer names the tests `p6-f04-12` (C) wrote: they do not exist before this card, which does not reach it (known-issues-plans §p5-reorder-milestones-b-to-e round 2, finding 4). AC3 says its record is stored by the test in the plan's `ValidationRecord` shape, so it needs no `p6-f04-07` (C), as `p6-f08-01` AC4's own setup (parent round 2). Why rewritten: `p6-f05-11` and `p6-f04-07` are C and no longer in its closure; `orders` comes through `p6-f08-04` → `p6-f03-15`. AC4's `refunded-by-admin` order still needs E's `p6-f11-05`, which no B card reaches: outside this card's modules, handed to the coordinator (the fix card's log). depends_on unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `.f1-f03-15-waits-on-failed-order` round 1, High 1; coordinator decision, owner-delegated 2026-12-30: recommended option): AC4's `refunded-by-admin` clause (a state only E's `p6-f11-05` makes) moved to `p6-f11-05` AC2; AC4 now tests `listFor`, which this card builds with B's states only (M2: one builder, this card; `p6-f02-11` reads it). Goal, the A12 loading row and Out of scope follow. No E order state is built in B. depends_on unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/library`; `catalogue/f08`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.

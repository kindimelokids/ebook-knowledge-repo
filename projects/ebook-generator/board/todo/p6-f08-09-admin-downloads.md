---
id: p6-f08-09-admin-downloads
title: "Download any version's screen PDF as the admin, from an order's page"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/admin/orders, ebook-app/src/app/api/admin/library, ebook-app/src/modules/admin, ebook-app/src/modules/languages/catalogue/f08]
depends_on: [p6-f08-07-remake-a-missing-file, p6-f11-10-admin-e2e, p6-f12-08-every-word-in-english-and-hindi, p6-languages-catalogue-per-feature]
milestone: E
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f08-09-admin-downloads — The admin downloads any version's screen PDF from an order's page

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

The admin's order page (`p6-f11-04`) shows each version of the order's book with "Download screen PDF"; `POST /api/admin/library/download` passes `admin.guard`, then calls `library.download({admin: adminId}, versionId, 'screen')`, and the link works for 15 minutes as the user's does (feature-08 AC13; plan §Library interface rows 1, 4). A download reads only: no `admin_actions` row.

## Why these dependencies

`p6-f08-07` is the card before this one on `catalogue/f08`. `p6-f12-08-every-word-in-english-and-hindi` (D) holds `catalogue/f08` too; it is a direct edge now that `p6-f11-01` no longer waits on it (README §Edge list, ADR 0013). `p6-f11-10` is feature 11's end-to-end card, after `p6-f11-09`, the last on `admin`, so its suite can be walked.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/admin/orders`, `src/app/api/admin/library`; `languages` is now `catalogue/f08`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f08-07-remake-a-missing-file` (`languages/catalogue/f08`); `p6-f11-10-admin-e2e` (no shared entry: the need above); `p6-f12-08-every-word-in-english-and-hindi` (`languages/catalogue/f08`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given `p6-f11-01`'s route tests (they find the new route by its folder), `tests/f11-e2e` (`p6-f11-10`), `p6-f08-01`'s suite and `p6-f08-04`'s tests, then each passes unchanged; the commands and results are in this card's handoff log.
- [ ] AC2 — Given the admin on a delivered order's page, when they choose a version's "Download screen PDF", then the route answers `200 {link, expiresAt}` from `library.download({admin: adminId}, versionId, 'screen')`, and the link serves the file for 15 minutes and is refused as expired after, as AC9 and AC10 (feature-08 AC13).
- [ ] AC3 — Given a user or a visitor, then the route answers `403 {error: 'not-admin'}` or `401 {error: 'sign-in'}` through `admin.guard` and gives no link; a download writes no `admin_actions` row and no charge (feature-11 plan §Admin interface).
- [ ] AC4 — Given a version whose file is missing, then the admin's request answers `202 {remaking: {requestedAt}}` and the page shows it being made again, as the user's book page does (`p6-f08-07`).
- [ ] AC5 — Given English or Hindi and a 360 px window, then the words come from `languages` and the phone view has no sideways scroll.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-08-library.md` §Library interface (rows 1, 4), §Risks row 1 | the call; why here |
| `projects/ebook-generator/specs/features/feature-08-library.md` §Acceptance criteria (AC9, AC10, AC13) | the behaviour |
| `projects/ebook-generator/plans/feature-11-admin.md` §Admin interface (rows `admin.guard`, Admin routes, `orders.order`), §Risks row 11 | the guard and the page |
| `projects/ebook-generator/board/done/p6-f11-04-orders-and-order-page.md` §Acceptance criteria | the order page extended |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `admin`, `library`) | interfaces |
| `projects/ebook-generator/design/app/direction-2/tokens.md` | the only values a screen uses |
| `projects/ebook-generator/specs/features/known-issues-f08.md` §p5-06-plan-f08-library round 1, findings 1-14 | by the rule (tagged `admin`, `app`, `languages`); added 2026-12-29 by the coordinator's loading edit; read before building, not yet this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f11.md` whole | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10; §p5-04-plan-f05-book-types round 2, findings 2-5 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f01.md` §p5-07-plan-f01-accounts round 1, findings 4-6; §p5-07-plan-f01-accounts round 2, findings 3-6; §p5-07-plan-f01-accounts.f2-link-reason-after-24h round 1, findings 1-6 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 1, findings 4-13; §p5-03-plan-f04-validator round 2, findings 3-6; §p5-03-plan-f04-validator.f1-suite-walk-upstream-only round 1, findings 1-2; §p5-03-plan-f04-validator.f2-never-shown-not-pictographic round 1, findings 4-5; §p5-03-plan-f04-validator.f2-never-shown-not-pictographic round 2, findings 1-5 | by the rule; each entry is accounted in the plan, none is this card's criterion; §6-§8 (tagged `validator`, `languages`) added 2026-12-29 by the coordinator (p5-06 round 1 finding 1) |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 2, findings 11-15 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule; each entry is accounted in the plan, none is this card's criterion |

Known-issues lists by the rule for `admin`, `app`, `languages` (re-run 2026-12-29): the 9 above; no other list or section names them (re-checked 2026-12-29 after p5-06 round 1 finding 1). `specs/known-issues-spec.md` is read at planning cards, not build cards; `architecture/known-issues-architecture.md` §5 and §7 are tagged none.

## Out of scope

- The list of files not made → `p6-f08-10`. Downloads of other formats → feature 08's later slice.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-06-plan-f08-library` (plan `plans/feature-08-library.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: coordinator-delegated loading edit after `p5-06-plan-f08-library` round 1 (PASS): Files to load now names known-issues-f08 §4 (p5-06-plan-f08-library round 1, findings 1-14); known-issues-f04 §6, §7, §8. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f11-04`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/admin/orders`, `src/app/api/admin/library`; `catalogue/f08`. depends_on: + `p6-f12-08-every-word-in-english-and-hindi` (README §Edge list, ADR 0013); + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.

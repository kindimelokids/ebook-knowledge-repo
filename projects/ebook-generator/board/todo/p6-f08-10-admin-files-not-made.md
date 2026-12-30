---
id: p6-f08-10-admin-files-not-made
title: "See on the admin's overdue list each file not made again within 30 minutes"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/admin/overdue, ebook-app/src/modules/admin, ebook-app/src/modules/languages/catalogue/f08]
depends_on: [p6-f08-09-admin-downloads, p6-languages-catalogue-per-feature]
milestone: E
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f08-10-admin-files-not-made — The admin's overdue list shows each file not made at 30 minutes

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

The admin's overdue list (B18, `p6-f11-07`) gains a section listing `library.unavailableFiles()`: each version and format whose remake ended "not available yet" (feature-08 AC23, F8.13), so the owner can act; an entry leaves once a later request makes the file (plan §Library interface row 8).

## Why these dependencies

`p6-f08-09` is the card before this one on `src/app`, `admin` and `languages`; its closure holds `p6-f08-07` (`unavailableFiles`) and `p6-f11-07` (the overdue list).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/admin/overdue`; `languages` is now `catalogue/f08`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f08-09-admin-downloads` (`admin`, `languages/catalogue/f08`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given `p6-f11-07`'s tests, `tests/f11-e2e` (`p6-f11-10`) and `p6-f08-02`'s suite, then each passes unchanged; the commands and results are in this card's handoff log.
- [ ] AC2 — Given files in `library.unavailableFiles()`, when the admin opens the overdue list, then a "Files not made" section lists each, newest request first: the user's id, the book's title, the version's number, the format, when it was requested and the attempts made (B18 `#s-progress`; feature-08 AC23).
- [ ] AC3 — Given a later round that makes one of them, then it leaves the list; with none, the section says there are none (B18 `#s-empty`).
- [ ] AC4 — Given a user or a visitor, then the page is refused through `admin.guard` as `p6-f11-01` sets out; the section only reads, writing no row.
- [ ] AC5 — Given English or Hindi and a 360 px window, then the words come from `languages` and the phone view has no sideways scroll (B18 `#s-phone`).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-08-library.md` §Library interface (row 8), §Risks rows 1, 5 | the list and why here |
| `projects/ebook-generator/specs/features/feature-08-library.md` §Acceptance criteria (AC23) | the behaviour |
| `projects/ebook-generator/board/done/p6-f11-07-overdue-orders.md` §Acceptance criteria | the list extended |
| `projects/ebook-generator/plans/feature-11-admin.md` §Admin interface (rows `admin.guard`, Admin routes) | the guard |
| `projects/ebook-generator/design/app/direction-2/b18-admin-overdue-list.html` (`#s-progress`, `#s-empty`, `#s-phone`) | B18 |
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

- Acting on a listed file (the admin remaking it by hand) → none: a later request remakes it (D4).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-06-plan-f08-library` (plan `plans/feature-08-library.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: coordinator-delegated loading edit after `p5-06-plan-f08-library` round 1 (PASS): Files to load now names known-issues-f08 §4 (p5-06-plan-f08-library round 1, findings 1-14); known-issues-f04 §6, §7, §8. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f11-07`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/admin/overdue`; `catalogue/f08`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.

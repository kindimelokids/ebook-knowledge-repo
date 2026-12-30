---
id: p6-f11-01-admin-gate
title: "Only the admin opens the admin view: a visitor is sent to sign in, a user is refused, an admin action from anyone else changes nothing"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/admin, ebook-app/src/app/api/admin, ebook-app/src/modules/admin, ebook-app/src/modules/languages/catalogue/f11, ebook-app/src/modules/ui-kit]
depends_on: [p6-f01-03-owner-is-admin, p6-f12-07-titles-in-their-own-script, p6-languages-catalogue-per-feature]
milestone: E
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f11-01-admin-gate — Only the admin opens the admin view: a visitor is sent to sign in, a user is refused, an admin action from anyone else changes nothing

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

The owner, signed in with the configured owner address, opens the admin view and sees its home with the parts the core
has; anyone else is sent to sign in or refused, and no admin action sent on their behalf changes anything (f11 AC1-AC4).
It creates the `admin` module: `admin.guard(request) → {adminId} | {refused: 'sign-in' | 'not-admin'}` and
`admin.act(request, action, target, fn)`, which runs the guard, then `fn(adminId)` and one `admin_actions` row
`{id, adminId, action, targetKind, targetId, at, outcome}` in one `db.tx` (`plans/feature-11-admin.md` §Admin interface).
Every later admin card's route sits under the two folders this card's test walks.

## Why these dependencies

`p6-f12-07-titles-in-their-own-script` (D) is the card before this one on `ui-kit` (it changes the font stacks); through it every open screen card of A to D, `p6-f01-07` (`ui-kit`, sign-in screens) and every f02, f03, f09 screen card. `p6-f12-08` (D, the word sweep) no longer comes first (README §Edge list, ADR 0013): it holds A-D's route and catalogue folders, none of which this card holds, and its test reads the whole catalogue and every `page.tsx`, so an admin page is checked whichever lands first (ADR 0011 Decision 4). `p6-f01-03-owner-is-admin`: `accounts.isAdmin` (`p5-reorder-milestones-b-to-e` round 2: B before C before D before E).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/admin`, `src/app/api/admin`; `languages` is now `catalogue/f11`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f01-03-owner-is-admin` (no shared entry: the need above); `p6-f12-07-titles-in-their-own-script` (`ui-kit`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given a visitor with no session, when they open any page under `src/app/admin/` or send any request under
  `src/app/api/admin/`, then a page answers `302 /sign-in?returnTo=<path>` and a request `401 {error: 'sign-in'}`, and no
  body holds admin data (f11 AC1; B10 `#s-recov`). The tests set the owner address through the configuration
  `p6-f01-03` reads; this card adds no setting and no start-up refusal, so local runs and the test runner start as before.
- [ ] AC2 — Given a signed-in user who is not the admin, when they open an admin page, then it answers `403` with B10's
  "this page is for the admin only" and no admin data; a request answers `403 {error: 'not-admin'}` (f11 AC2; B10 `#s-fatal`).
- [ ] AC3 — Given every route file under those two folders, found by the test from the file system, when the guard test
  runs, then each answers as AC1 and AC2, and for each request that changes anything, nothing changed: no `admin_actions`
  row, the target untouched. A later card's route is so covered with no edit to the test (f11 AC3).
- [ ] AC4 — Given the admin, when they open `/admin`, then the home (B11) opens with its strip of parts, to which each
  later admin card adds its own link (prices, orders, refunds that need the owner, the overdue list), so the home never
  links a page not built; it shows no user's data; its words come from `languages` in English and Hindi, and a 360 px
  window has no sideways scroll (f11 AC4, core part).
- [ ] AC5 — Given `admin.act`, when an admin action runs, then the guard runs first and a refusal runs and writes
  nothing; `fn` and the `admin_actions` row commit in one `db.tx` or neither; the table is made by `admin`'s own migration
  through `db.migrate` and holds ids and action names only, no contact, topic or free text (map rule 8;
  `known-issues-f09.md` §p5-05 round 1, finding 6).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Per-card-kind gates (**Code — an implementation card**) | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-11-admin.md` §Phase table, §Admin interface (rows `admin.guard`, `admin.act`, Admin routes), §Risks rows 8, 15 | the shapes; the erasure check left to the deletion plan; local sign-in |
| `projects/ebook-generator/specs/features/feature-11-admin.md` §Acceptance criteria (AC1-AC4), §Assumptions (A1), §States and edge cases | the behaviour |
| `projects/ebook-generator/specs/SPEC.md` §Users and roles | the admin is the owner |
| `projects/ebook-generator/plans/feature-01-accounts.md` §Accounts interface (rows `session`, `isAdmin`), §Risks rows 3, 4 | the guard's calls; the stand-in user |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `admin`, `accounts`, `app`), §Allowed calls (row `admin`), §Rules every module keeps (2, 8, 9) | boundaries |
| `projects/ebook-generator/design/app/direction-2/b10-admin-gate.html`, `b11-admin-home.html` | the screens |
| `projects/ebook-generator/specs/features/known-issues-f11.md` whole; `known-issues-f12.md` whole | by the rule (headers name `admin`, `languages`); every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7 | by the rule (tagged `admin`, `accounts`, `languages`; findings 2 (a visitor in tests: the stand-in user, `known-issues-f01.md` §6 finding 1) and 7 (a refusal's `admin_actions` row) bear on this card) |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7; `known-issues-f01.md` §p5-07-plan-f01-accounts round 1, findings 4-6 and round 2, findings 3-6; `known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9; `known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-10 and round 2, findings 11-15 | by the rule (tagged `app`, `languages`, `ui-kit`); f09 round 1 finding 6 is AC5; the rest accounted in the plan |

## Out of scope

- Every admin screen beyond the home → `p6-f11-03` to `-09`. The `accounts.isErasing` read the map asks of an action for
  a user → the deletion plan (plan Risk 8). Users, findings and wording parts of the home → later (plan Risk 11).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written by `p5-09-plan-f11-admin` (plan `plans/feature-11-admin.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator-delegated loading edit after `p5-09-plan-f11-admin` round 1 (PASS): Files to load gains `known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7, the section the rule selects for this card's modules. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): depends_on `p6-f09-10` → `p6-f04-11` (D's card before it on `languages`; `p6-f09-10` stays upstream). Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): depends_on `p6-f04-11` → `p6-f12-08` (D's last card on `src/app`, `languages`). Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/admin`, `src/app/api/admin`; `catalogue/f11`. depends_on: − `p6-f12-08-every-word-in-english-and-hindi`, + `p6-f12-07-titles-in-their-own-script` (README §Edge list, ADR 0013); + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.

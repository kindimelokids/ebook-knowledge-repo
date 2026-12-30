---
id: p6-f08-07-remake-a-missing-file
title: "Make a file that cannot be served again from the version's stored content, and tell the user in the app"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/library, ebook-app/src/app/composition.ts, ebook-app/src/app/api/library, ebook-app/src/worker, ebook-app/src/modules/library, ebook-app/src/modules/blob-store, ebook-app/src/modules/images, ebook-app/src/modules/notifications, ebook-app/src/modules/languages/catalogue/f08]
depends_on: [p6-f08-02-remake-tests, p6-f09-04-refund-sweep-and-stop, p6-languages-catalogue-per-feature]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f08-07-remake-a-missing-file — A file that cannot be served is made again from stored content; told in the app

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

A download request for a version whose stored screen file is missing starts one remake round on `library.remake`: the file is rendered again from the stored content and pictures, with no AI call or charge, checked for N to N+2 pages, stored under a new key and announced by an in-app notice; failures get 3 more attempts; by 30 minutes the round ends ready or "not available yet", listed by `library.unavailableFiles()`; a later request starts again (feature-08 AC22, AC23, D4; plan §Library interface rows 8-11, Risk 5). It adds `blob-store.list` and `remove`, `images.read`, `notify`'s `inAppOnly`, the queue's registration in the worker, and A12's being-made state.

## Why these dependencies

`p6-f08-02` is its test-first card. `p6-f09-04-refund-sweep-and-stop` is the card before this one on `src/worker` and `src/app/composition.ts`; its closure holds `p6-f03-09`, which creates `notifications` (`notify`) and `messaging`, `p6-f03-14` (`notices`; the card before this one on `notifications`), whose suites AC1 runs and whose `notify` AC3 and AC4 extend with `inAppOnly`; `p6-f08-06` (last on `library`), `p6-f08-04` (last on `blob-store` and `src/app/api/library`) and `p6-f03-03` (`images`, done). `p6-f09-10` no longer comes first (README §Edge list, ADR 0013): it was here as the card before this one on `src/app` and `languages`, and now shares no entry with it. `p6-f04-12` follows this card on `notifications`. Milestone C since `p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications`: in B, `notifications` did not exist yet.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/library`, `src/app/composition.ts`, `src/app/api/library`; `languages` is now `catalogue/f08`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f08-02-remake-tests` (no shared entry: the need above); `p6-f09-04-refund-sweep-and-stop` (`src/app/composition.ts`, `src/worker`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given `p6-f08-02`'s suite, then each test passes; `p6-f08-01`'s suite and the tests `p6-f08-04` to `-06`, `p6-f03-03`, `p6-f03-09` and `p6-f03-14` wrote pass unchanged (`notify` with no `inAppOnly` still sends its email); the commands and results are in this card's handoff log.
- [ ] AC2 — Given a version whose file `blob-store.list('library', key)` does not return, when its owner asks to download, then the route answers `202 {remaking: {requestedAt}}`, the book page shows it being made again (A12 `#s-progress`), and under the file row's lock one round starts with its attempt and deadline entries enqueued in that `db.tx` (row 8); a second request while `making` starts nothing (feature-08 AC22).
- [ ] AC3 — Given an attempt, then it renders the stored content through `library`'s render port with each picture from `images.read` (rows 9, 11; the stand-in mark returned, known-issues-adr §2 finding 2), with no AI call or charge; fewer than N or more than N+2 pages fails it; the file is put outside any `db.tx` under a key not used before, then under the row lock, if the round is still `making`, the row takes the key and `notify(userId, 'file-ready', params, {key, inAppOnly: true})` keeps an in-app notice and sends no email; otherwise the put file is removed (AC14, AC22; known-issues-f03 §5 finding 3).
- [ ] AC4 — Given a failed attempt, then the next follows at once, up to the 4th; the 4th failure, or the deadline entry run while `making`, ends the round `unavailable` once under the row lock, with the `file-not-available` notice and an entry in `unavailableFiles()`; the deadline is decided when its entry runs, so tests run it directly (known-issues-f03 §5 finding 5, f01 §7 finding 5); a later request starts the next round (AC23, D4).
- [ ] AC5 — Given `library.remake`, then `library` defines it with ADR 0002's row and the worker entry `src/worker/index.ts` registers it; its payloads hold ids only (known-issues-adr §5 finding 3); each step is safe to repeat after a kill or a sleep, keys per round and attempt and `put` answering `exists` (known-issues-adr §3 finding 3); `giveUp` ends the round as AC4 (plan Risk 5); the notices' words come from `languages` in English and Hindi.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-08-library.md` §Library interface (rows 1, 8-11), §Risks rows 5, 11, 12, 15 | the shapes; attempts; pictures; cost |
| `projects/ebook-generator/specs/features/feature-08-library.md` §Acceptance criteria (AC14, AC15, AC22, AC23), §Open questions (D4) | the behaviour |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Decision (3-5), §Queues, capacity and the scheduler (row `library.remake`) | queue settings; steps safe to repeat; render in the worker |
| `projects/ebook-generator/adr/0006-data-and-storage.md` §Decision (2, 3) | new keys; cached reads of `images/` |
| `projects/ebook-generator/adr/0003-render-engine.md` §Decision (2, 5) | pictures as bytes; pages from the PDF |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `library`, `blob-store`, `images`, `notifications`, `jobs`), §Rules every module keeps (2, 6, 8, 9) | interfaces and rules |
| `projects/ebook-generator/board/done/p6-f08-02-remake-tests.md` §Acceptance criteria | the suite to pass |
| `projects/ebook-generator/design/app/direction-2/a12-book-page.html` (`#s-progress`) | being made again, or not available yet |
| `projects/ebook-generator/design/app/direction-2/tokens.md` | the only values a screen uses |
| `projects/ebook-generator/specs/features/known-issues-f08.md` whole | by the rule; each entry is accounted in the plan, none is this card's criterion; §4 (p5-06-plan-f08-library round 1, findings 1-14, this plan's review) added 2026-12-29 by the coordinator's loading edit |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9; §p5-02-plan-f03-generation round 2, findings 3-7; §p5-02-plan-f03-generation.f2-fence-decides-outcome round 1, findings 2, 4-6; §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5; §p5-02-plan-f03-generation.f1-image-count-per-chapter round 1, findings 2-4 | by the rule; §5 findings 3, 5 are AC3, AC4 |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7; §Medium | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 1, findings 4-13; §p5-03-plan-f04-validator round 2, findings 3-6; §p5-03-plan-f04-validator.f1-suite-walk-upstream-only round 1, findings 1-2; §p5-03-plan-f04-validator.f2-never-shown-not-pictographic round 1, findings 4-5; §p5-03-plan-f04-validator.f2-never-shown-not-pictographic round 2, findings 1-5 | by the rule; each entry is accounted in the plan, none is this card's criterion; §6-§8 (tagged `validator`, `languages`) added 2026-12-29 by the coordinator (p5-06 round 1 finding 1) |
| `projects/ebook-generator/specs/features/known-issues-f06.md` whole | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0005 round 1, findings 3-6; §ADR 0005 round 2, findings 1-2; §ADR 0002 round 1, findings 3-9; §ADR 0002 fix card .f1-retention-sweep, round 1, findings 1-6 | by the rule (`images`, `jobs`); §2 finding 2 is AC3; §3 finding 3 and §5 finding 3 are AC5 |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §Medium; §p5-04-plan-f05-book-types round 2, findings 2-5 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-10; §p5-05-plan-f09-payments round 2, findings 11-15 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f01.md` §p5-07-plan-f01-accounts round 1, findings 4-6; §p5-07-plan-f01-accounts round 2, findings 3-6; §p5-07-plan-f01-accounts.f2-link-reason-after-24h round 1, findings 1-6 | by the rule (tagged `app`, `jobs`); §7 finding 5 is AC4 |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule; each entry is accounted in the plan, none is this card's criterion |

Known-issues lists by the rule for `library`, `blob-store`, `images`, `notifications`, `app`, `languages`, `jobs` (re-run 2026-12-29): the 11 above; no other list or section names them (re-checked 2026-12-29 after p5-06 round 1 finding 1). `specs/known-issues-spec.md` is read at planning cards, not build cards; `architecture/known-issues-architecture.md` §5 and §7 are tagged none.

## Out of scope

- The admin's list → `p6-f08-10`. Other formats' remakes, the wrap cover's printer → feature 08's later slice.
- The rules across versions → `p6-f08-08` (it reuses this card's render port and `images.read`).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high` (plan Risk 10: the page count is page fit).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-06-plan-f08-library` (plan `plans/feature-08-library.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: coordinator-delegated loading edit after `p5-06-plan-f08-library` round 1 (PASS): Files to load now names known-issues-f08 §4 (p5-06-plan-f08-library round 1, findings 1-14) named in its whole-list row; known-issues-f04 §6, §7, §8. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f08-02`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `p5-generation-interface-decisions` round 1 finding 1; coordinator decision D1 of 2026-12-30, owner-delegated): the worker entry is `ebook-app/src/worker/index.ts` (map row `app`), not in `src/app`; this card registers `library.remake` there, so `ebook-app/src/worker` is added to `modules:`; AC5's "the worker entry in `src/app`" corrected. No criterion's behaviour changed.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef (planner, `p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications`, AC1 way (a)): milestone B → C; depends_on `p6-f08-06` → `p6-f09-10` (C's tail on `src/app`, `languages`; its closure holds `p6-f03-09`, `p6-f03-14`, which AC1, AC3 and AC4 need); `p6-f04-12` now depends on this card. Why rewritten; no criterion changed. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/library`, `src/app/composition.ts`, `src/app/api/library`; `catalogue/f08`. depends_on: − `p6-f09-10-pending-and-extra-payment-failed`, + `p6-f09-04-refund-sweep-and-stop` (README §Edge list, ADR 0013); + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.

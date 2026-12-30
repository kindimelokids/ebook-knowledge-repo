---
id: p6-f08-01-download-link-tests
title: "Write failing tests for downloading a version's screen PDF through a 15-minute link, and its refusals"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/tests/f08-download]
depends_on: []
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-1f155ad0
claimed_at: 2026-12-30T14:30:12+0530
branch: card/p6-f08-01-download-link-tests
created: 2026-12-29
---

# p6-f08-01-download-link-tests — Failing tests: a version's screen PDF through a 15-minute link; expired, another user's, a visitor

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

Tests, written before the code, for the download link of plan §Library interface rows 1-5: a signed-in owner gets a link that serves the version's stored screen PDF for 15 minutes from issue, through `GET /d/<token>` and a 60-second storage address (ADR 0006 Decision 3); an expired link, another user's request and a visitor are refused. `p6-f08-04` makes them pass. A test-first card: its deliverable is a failing suite.

## Why these dependencies

None open. The suite drives `library.addVersion` and `blob-store` (`p6-f03-02`, done); per AC4 it makes user B and the visitor by its own test setup, so it needs no sign-in card and not `p6-f11-01` (owner-delegated 2026-12-30: recommended option, for the owner's bulk review; `p5-reorder-milestones-b-to-e` round 2). `p6-f08-04` is the card that makes it pass.

## Acceptance criteria

- [ ] AC1 — Given a signed-in owner and a version kept by `library.addVersion` (`p6-f03-02`), when `POST /api/library/download {versionId, format: 'screen'}` runs, then the tests expect `200 {link: '/d/<token>', expiresAt}`, `expiresAt` 900 s after issue on `library`'s injected clock, one `library_links` row holding the token's SHA-256 and never the token, and `GET /d/<token>` answering `302` to an address that serves the stored bytes unchanged; no `billing` row is written (feature-08 AC7-AC9; plan §Library interface rows 1-4).
- [ ] AC2 — Given that link, when it is opened at 899 s, then the file is served; at 900 s and later the answer is `302 /link-refused?reason=expired` with no file; an unknown or malformed token answers `302 /link-refused?reason=invalid` (AC10).
- [ ] AC3 — Given a storage address the link redirected to before 900 s, when it is fetched after 900 s but within its 60 s, then the file is served whole (D6; known-issues-f08 l1); after its `exp`, or with its `sig`, key or `exp` changed, it answers `403` (row 5).
- [ ] AC4 — Given user B signed in and a visitor, each made by this suite's own test setup (no sign-in card and not `p6-f11-01`'s tests: owner-delegated 2026-12-30, recommended option), when B asks for user A's version, then `404 {error: 'not-found'}`, the same answer as for a version that does not exist; given a visitor, the request answers `401 {error: 'sign-in'}` while a link given in the last 15 minutes still serves (AC11, AC12); `library.download({admin: adminId}, …)` gets a link for any version (row 1).
- [ ] AC5 — Given the suite run before `p6-f08-04`, then every test fails naming the missing behaviour, not an import error; the fixtures include a 0-byte file, a 300-page book's file and a malformed token; the exact command and the expected failures are in this card's handoff log.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `factory/standards/definition-of-done.md` §Code — a test-first card | the gate: a failing suite |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-08-library.md` §Library interface (rows 1-5), §Risks rows 3, 4, 7 | the shapes under test; the link, the local address, D6 |
| `projects/ebook-generator/specs/features/feature-08-library.md` §Acceptance criteria (AC7-AC12), §Open questions (D6) | the behaviour |
| `projects/ebook-generator/adr/0006-data-and-storage.md` §Decision (3, 5) | link checked in the database, then a 60 s fresh address |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `library`, `blob-store`) | the interfaces |
| `projects/ebook-generator/board/done/p6-f03-02-first-version-in-library.md` §Acceptance criteria | how a version is kept for the fixtures |
| `projects/ebook-generator/plans/feature-01-accounts.md` §Accounts interface (row `session`), §Risks row 3 | the stand-in user in the test runner, and the session the suite's own setup makes for user B and the visitor (AC4) |
| `projects/ebook-generator/specs/features/known-issues-f08.md` whole | by the rule (its header names `library`); l1 is AC3, every other entry is accounted in the plan; §4 (p5-06-plan-f08-library round 1, findings 1-14, this plan's review) added 2026-12-29 by the coordinator's loading edit |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9; §p5-02-plan-f03-generation round 2, findings 3-7; §p5-02-plan-f03-generation.f2-fence-decides-outcome round 1, findings 2, 4-6; §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 1, findings 4-13 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f01.md` §p5-07-plan-f01-accounts round 1, findings 4-6; §p5-07-plan-f01-accounts round 2, findings 3-6; §p5-07-plan-f01-accounts.f2-link-reason-after-24h round 1, findings 1-6 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 2, findings 2-5 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 2, findings 11-15 | by the rule; each entry is accounted in the plan, none is this card's criterion |

Known-issues lists by the rule for `library`, `blob-store`, `app` (re-run 2026-12-29): the 7 above; no other list or section names them (re-checked 2026-12-29 after p5-06 round 1 finding 1; known-issues-f01 §6's `tests` is feature 01's test cards, not a module-map module, so it is not loaded). `specs/known-issues-spec.md` is read at planning cards, not build cards; `architecture/known-issues-architecture.md` §5 and §7 are tagged none.

## Out of scope

- The code → `p6-f08-04`. A missing file → `p6-f08-02`, `p6-f08-07`. The admin's route → `p6-f08-09`.
- Other formats → feature 08's later slice. G12's 60-second edge window → not reproducible locally (plan Risk 20).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `test-writer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-06-plan-f08-library` (plan `plans/feature-08-library.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: coordinator-delegated loading edit after `p5-06-plan-f08-library` round 1 (PASS): Files to load now names known-issues-f08 §4 (p5-06-plan-f08-library round 1, findings 1-14) named in its whole-list row. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names these 2 upstream cards in `board/done/`, not `board/todo/` (`p6-f03-02`, `p6-f11-01`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 1 High 1; coordinator decision 2026-12-29, owner-delegated: fail closed): every `library.addVersion` call this card makes or tests passes `{originRef, createdAt}`, stored as `Version.createdAt`, never stamped by `library` (map rows `validator`, `library`; choices A24; known-issues-architecture-part2.md open item 3). No criterion changed here; the coordinator brings the AC text level.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC4): `milestone: M3`, but `depends_on` holds `p6-f11-01-admin-gate` (M4), a shared-module serialisation edge; `p5-milestone-reorder` re-orders it (`plans/milestones.md` §Dependency conflicts). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): depends_on += `p6-f11-08` (keeps `p6-f08-04` behind the f11 cards on `src/app`); the edge to `p6-f11-01` is kept as a real test need (AC4). Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): AC4's test setup only: user B and the visitor are made by this suite's own setup, not by `p6-f11-01`'s tests (coordinator decision, owner-delegated 2026-12-30: recommended option, for the owner's bulk review; the behaviour tested is unchanged). depends_on `p6-f11-01`, `p6-f11-08` → none; Files to load: the `p6-f11-01` row replaced.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: claimed.

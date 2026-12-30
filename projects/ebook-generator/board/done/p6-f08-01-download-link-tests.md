---
id: p6-f08-01-download-link-tests
title: "Write failing tests for downloading a version's screen PDF through a 15-minute link, and its refusals"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: done
modules: [ebook-app/tests/f08-download, ebook-app/tests/PENDING]
depends_on: []
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-1f155ad0
claimed_at: 2026-12-30T14:30:12+0530
branch: card/p6-f08-01-download-link-tests
created: 2026-12-29
review_round: 2
review_lines: 1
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (test-first) on 2026-12-30, 2 items fixed (a test read one response body twice; a tamper case, `sig` upper-cased, over-specified hex case and was dropped).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `tests/f08-download/link.test.ts:16` (200 `{link, expiresAt}`, +900 s on the app clock), `:31` (one `library_links` row, SHA-256, never the token), `:51` (only that row written: no billing row), `:63` (302 to the address, bytes unchanged, 0-byte, 40-page, 300-page); `invariants.test.ts:28`, `:51`, `:69` | yes: fails today naming the missing route |
| AC2 | `link.test.ts:72` (899 s served; 900 s, +1 ms, 1 h, 30 days `expired`, no file), `:87` (expired for anyone), `:121` (13 unknown or malformed tokens `invalid`, each self-checked to decode to other bytes than the real token); `invariants.test.ts:18` (12 offsets), `:87` | yes: fails today naming the missing route |
| AC3 | `address.test.ts:21` (shape, `exp` within 60 s), `:34` (made at 899 s, fetched at 930 s: the 300-page file whole), `:43` (403 after `exp`), `:56` (10 tampered addresses 403), `:90` | yes: fails today naming the missing route |
| AC4 | `who.test.ts:19` (B: `404 {error: 'not-found'}`, identical to no version), `:30` (visitor `401 {error: 'sign-in'}`), `:41` (a 15-minute link serves a visitor and B), `:52`, `:63` (`library.download({admin})`); B and the visitor are the suite's own sessions (`support.ts` §Who asks) | yes: fails today naming the missing route or `library.download` |
| AC5 | `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f08-download/**/*.test.ts'`: 24 tests, 24 fail, 0 import errors (handoff log); fixtures `support.ts` `FILES` (0 bytes, 1.6 MB, 300 pages 24 MB) and `link.test.ts` `badTokens` | yes |

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `test-writer`, Sonnet 5.5 at `medium`.
- Round 1: FAIL, 2026-12-30 (fresh `reviewer-code`). High 1 fixed for round 2; no Medium or Low.

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | tests/f08-download/link.test.ts:98 (used at :117) | The "real token with its last character changed" fixture gives a different result from run to run. A 43-character base64url token carries 2 unused bits in its last character. When the random real token ends in `A` (1 run in 16), the fixture becomes `…B`, and `Buffer.from(bad, 'base64url')` decodes to the same 32 bytes as the real token. VERIFY.md §Settled interfaces and `support.ts` `tokenHashForms` (:275) both allow `token_hash` to be the SHA-256 of the token's 32 decoded bytes. | p6-f08-04 hashes the decoded bytes, which the suite allows. In about 1 run in 16 (measured: 1268 of 20,000 random tokens), `GET /d/<…B>` finds the real link's row and answers 302 to `/blob/library/…`. `refusedReason` then fails with "expected /link-refused, got /blob/library/…". The implementer most likely sees 24 of 24 pass and merges, and from then on `npm test` fails intermittently for every later card. If the intent is to refuse non-canonical encodings instead, the suite only checks that in 1 run of 16 and no criterion asks for it. Either way, the same implementation gets a different result on each run. |

Notes:
- Suite run by hand on a trial merge onto origin/master c969741: 24 tests, 0 pass, 24 fail. 22 fail with "POST /api/library/download (the 15-minute link) is not implemented yet: src/app/api/library/download/route.ts does not exist", 2 with "library does not export download(...)". No import or setup errors.
- The four fixed choices are sound for p6-f08-04: the route files, `library.download`, the clock (mocked `Date`, T0 in 2027) and the store wiring.
- Coverage: every criterion has its tests. The 900 s boundary is checked at 898.999, 899, 899.999, 900, 900.001 and 901 s.
- The `tests/PENDING` line is correct; the diff touches only the two declared modules and is a single test-only commit. `tsc --noEmit` exits 0.
- `npm test` on the trial merge: every failure is environmental (Postgres shared memory, Chrome did not start) and in files this diff does not touch.
````

- Round 2: PASS, 2026-12-30 (fresh `reviewer-code`). No findings.

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| – | – | – | No Critical or High findings. Round 1 High 1 is fixed in the file itself. | – |

Notes:
- Round 1 High 1 is fixed (link.test.ts:95-102 at 30f6037). The fixture flips bit 5 of the last character's index, the highest of its 4 data bits, so the decoded 32 bytes always differ, and the result stays a canonical encoding.
- Scratch loop over 100,000 random tokens: old fixture 6,217 collisions (about 1 in 16); new fixture 0 collisions and 0 non-canonical results. All 64 last characters: 0 collisions.
- The self-checks are sound. They run after `issueLink`, so before p6-f08-04 they never run and cannot hide the expected failure.
- VERIFY.md's non-canonical note is consistent with plan §Library interface row 3 and p6-f08-04's AC1 and AC3.
- Suite at 30f6037: `tsc --noEmit` exit 0. 24 tests, 0 pass, 24 fail, no import or setup errors: 22 on the missing download route, 2 on the missing `library.download`.
- Scope: the branch touches only `tests/f08-download/*` and `tests/PENDING`, the two declared modules.
````

Closure: Passed. Round 1 FAIL (High 1: a nondeterministic last-character fixture), fixed at `30f6037`; round 2 PASS, no findings. Merged at `740e411` (ebook-app master, `--no-ff`; narrow suite `npx tsc --noEmit` + `pending-rule.sh`, both clean; `npm test` skips `tests/f08-download` by `tests/PENDING`; its line `tests/f08-download  p6-f08-04-download-a-version` stays until p6-f08-04). The branch took origin/master in `6305b74` to settle a two-line `tests/PENDING` conflict (both lines kept).

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-06-plan-f08-library` (plan `plans/feature-08-library.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: coordinator-delegated loading edit after `p5-06-plan-f08-library` round 1 (PASS): Files to load now names known-issues-f08 §4 (p5-06-plan-f08-library round 1, findings 1-14) named in its whole-list row. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names these 2 upstream cards in `board/done/`, not `board/todo/` (`p6-f03-02`, `p6-f11-01`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 1 High 1; coordinator decision 2026-12-29, owner-delegated: fail closed): every `library.addVersion` call this card makes or tests passes `{originRef, createdAt}`, stored as `Version.createdAt`, never stamped by `library` (map rows `validator`, `library`; choices A24; known-issues-architecture-part2.md open item 3). No criterion changed here; the coordinator brings the AC text level.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC4): `milestone: M3`, but `depends_on` holds `p6-f11-01-admin-gate` (M4), a shared-module serialisation edge; `p5-milestone-reorder` re-orders it (`plans/milestones.md` §Dependency conflicts). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): depends_on += `p6-f11-08` (keeps `p6-f08-04` behind the f11 cards on `src/app`); the edge to `p6-f11-01` is kept as a real test need (AC4). Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): AC4's test setup only: user B and the visitor are made by this suite's own setup, not by `p6-f11-01`'s tests (coordinator decision, owner-delegated 2026-12-30: recommended option, for the owner's bulk review; the behaviour tested is unchanged). depends_on `p6-f11-01`, `p6-f11-08` → none; Files to load: the `p6-f11-01` row replaced.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0 (test-writer): suite on `card/p6-f08-01-download-link-tests` at `c638703` (from `c969741`): `tests/f08-download/` (`support.ts`, `link.test.ts`, `address.test.ts`, `who.test.ts`, `invariants.test.ts`, `VERIFY.md`) and the line `tests/f08-download  p6-f08-04-download-a-version` in `tests/PENDING`. Run: `cd ebook-app && node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f08-download/**/*.test.ts'`. Expected before `p6-f08-04`: 24 tests, 24 fail, none an import error: 22 `POST /api/library/download (the 15-minute link) is not implemented yet: src/app/api/library/download/route.ts does not exist (p6-f08-04-download-a-version makes this pass)`, 2 `library does not export download(requester, versionId, format) (plan §Library interface row 1): not implemented (p6-f08-04-download-a-version)`. Checked passable: a throwaway model in a scratch copy (deleted, never committed) passed 24 of 24; wrong models caught: expiry at `>` 900 s (4 fail), the token stored plain (3), the address's `exp` not checked (3), no owner check (3), the database's `now()` as the clock (4). Settled interfaces (VERIFY.md §Settled interfaces): route files `src/app/api/library/download/route.ts`, `src/app/d/[token]/route.ts`, `src/app/blob/[...path]/route.ts`; `library.download` a function of `library`'s index; the clock is mocked through `Date`, so the wiring must read the system clock per call, not the database's; stores connected by `composition.libraryStore()`. `npm test` (suite pending): 887 tests, 782 pass, 103 skipped, 2 fail, both outside this diff and timing-bound under ~12 parallel agents: `test/pg-shared.test.ts` "High 1 … SIGKILLed before its first startTestPg" (passed on re-run) and `test/worker-entry.test.ts` "AC4: SIGTERM to the dev runner …" (failed again on re-run; it reads no file this card changed). `tsc --noEmit` 0. `npm run build` not run: no app code changed. `pre-review.sh`: (b)-(e) PASS; (a) FAIL, `tests/PENDING` is not under the card's `modules:` — the pending-suite convention needs that line (the coordinator's brief; `p6-f03-08` declared `ebook-app/tests/PENDING` in its modules), no card in flight holds it; coordinator: add it to `modules:` or accept.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: released to review/ (round 1). failing suite: 24 tests, 24 fail naming the missing route or library.download; branch card/p6-f08-01-download-link-tests at c638703
- 2026-12-30 coordinator: added `ebook-app/tests/PENDING` to modules; a test-first card writes its own PENDING line (definition-of-done, p0f-63). Clears pre-review check (a).
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: released to in-progress/. 
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0 (test-writer, round 1 fix): High 1 fixed at `30f6037` (from `c638703`): the "last character changed" fixture flips the top of the last character's 6 bits (always one of the 4 the 32 bytes keep), so it never decodes to the real token's bytes (200,000 random tokens: 0 collisions, was 1 in 16); `link.test.ts` self-checks that no bad-token fixture equals the real token as text or as decoded bytes; VERIFY.md §Settled interfaces: non-canonical encodings are not required to be refused (owner-delegated 2026-12-30, recommended option: no criterion asks for it). Run: `cd ebook-app && node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f08-download/**/*.test.ts'`: 24 tests, 0 pass, 24 fail, none an import error: 22 `POST /api/library/download (the 15-minute link) is not implemented yet: src/app/api/library/download/route.ts does not exist (p6-f08-04-download-a-version makes this pass)`, 2 `library does not export download(requester, versionId, format) …`. `tsc --noEmit` 0; `pre-review.sh` (a)-(e) PASS. Full `npm test` not run (machine load, as instructed).
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: released to review/ (round 2). round 1 High 1 fixed; failing suite: 24 tests, 24 fail naming the missing route or library.download; branch card/p6-f08-01-download-link-tests at 30f6037
- 2026-12-30 coordinator 2026-12-30: narrow merge suite (suite skipped by PENDING; host load).
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: round 2 PASS; merged at `740e411` after merging origin/master into the branch (`6305b74`, `tests/PENDING` conflict, both lines kept).
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: released to done/. round 2 PASS

---
id: p6-f04-01-dated-disclaimer-wording.m2-gathered
title: "Draft-wording start-up guard, leap second, AC8 window recorded, draftsInForce boundary test, pre-flight figure"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/content-policy, ebook-app/src/instrumentation.ts, ebook-app/test/content-policy-disclaimer.test.ts, ebook-app/test/instrumentation.test.ts, ebook-app/test/startup-refusal.test.ts]
depends_on: [p6-f04-01-dated-disclaimer-wording.m1-gathered, p6-f02-05a-order-draft-kept.f1-language-cas-proven]
milestone: M1
repo: ebook-app
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-2f0ca3a9
claimed_at: 2026-12-29T22:19:48+0530
branch: card/p6-f04-01-dated-disclaimer-wording.m2-gathered
review_round: 1
review_lines: 1
---

# p6-f04-01-dated-disclaimer-wording.m2-gathered — Draft-wording start-up guard and pins

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p6-f04-01-dated-disclaimer-wording.m1-gathered` round 1 (PASS, 2026-12-29, `reviewer-code` Opus 5.5 at `high`): findings 1, 3, 4, 5 and 6, each row word for word (the verdict is on that card's `## Review`). Finding 2's map part goes to `p6-f02-map-sync-2` AC4 and its owner part to the HANDOFF owner line. Models: implementer Sonnet 5.5 at `medium`, reviewer `reviewer-code` Opus 5.5 at `high`.

## Acceptance criteria

- [x] AC1 — Round 1 finding 1 (Medium), word for word, with the coordinator's decision of 2026-12-29 (owner-delegated, recommended option). Done when, at app start-up (`src/instrumentation.ts` `register`), `draftsInForce(now)` is called; in local and dev mode it prints one loud warning naming each draft in force, and when the production flag is set it refuses to start, naming them. The existing convention is `APP_MODE` (`refuseUnlessLocal` in `accounts/adapters/stand-in.ts` refuses any mode but `local`); the implementer checks what "production" means there and uses the same env, without adding a new variable if it can be avoided. Local work is never blocked, and launch cannot ship drafts. Tests: warning in local, refusal in production, silence once every wording in force is approved.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/content-policy/index.ts:128-138 (`draftsInForce`); card AC1 row | AC1's guard is built but nothing uses it. `draftsInForce` has no caller in `src/`. The card says start-up or B20 "must call it", but no card in `todo/` names `draftsInForce`, and no HANDOFF line does either. `status` is now read, but only when someone asks. | Finding 3's failure is unchanged. If launch goes ahead with the HANDOFF owner item missed, every medical, legal or financial book ships the draft wording, and no code check fails. |

- [x] AC2 — Round 1 finding 3 (Low), word for word. Done when `disclaimer` and `setDisclaimer` accept `23:59:60` UTC (as `schema-check.ts` does), or the test name stops claiming "every" and the card records the limit.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Low | src/modules/content-policy/index.ts:75; test/content-policy-disclaimer.test.ts:112 (AC4 test name) | AC4 asks that every RFC 3339 date-time the schema allows is accepted, and the test name claims "every RFC 3339 date-time is accepted". Leap seconds are not: `instant` refuses `second > 59`, but the project's own checker (`ai-text/schema-check.ts:197-206`) accepts `23:59:60` UTC. | `disclaimer('medical','en','2016-12-31T23:59:60Z')` (and the lowercase form) returns `{error:'invalid-input', field:'at'}` for a schema-valid `orderedAt`. `orders` writes `toISOString()`, so real data never holds this value. |

- [x] AC3 — Round 1 finding 4 (Low), word for word. Done when the card records that the check-to-commit window of round-2 finding 2 is accepted (very unlikely) and that the B20 await-then-refuse case is carried to the B20 admin screen card (name it), or a fix closes it.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Low | card AC table, AC8 row ("yes") | Round-2 finding 2's failure was the window between the check and the commit, plus the B20 caller that awaits before calling and then gets `invalid-input`. That finding itself says "Reading the clock once would not close it." The card marks AC8 met because `now()` is now read once. The window is unchanged, and the card does not record it as accepted. | A later reader takes AC8 as resolved. The B20 await-then-refuse case is carried nowhere. |

- [x] AC4 — Round 1 finding 5 (Low), word for word. Done when a test calls `draftsInForce(T)` at the exact instant an approved wording takes effect and sees it agree with `disclaimer(kind, lang, T)`; the `<` mutant then fails.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Low | src/modules/content-policy/index.ts:133 (`effective_from <= $1`) | No test covers `draftsInForce` at the exact instant a wording takes effect: the mutant `<` survives all 20 content-policy tests. | Under that mutant, `draftsInForce(T)` at an approval instant T still lists the draft, while `disclaimer(kind, lang, T)` returns the approved wording. The two disagree and no test fails. The current code is correct. |

- [x] AC5 — Round 1 finding 6 (Low), word for word. Done when the parent card's pre-flight figure reads "5 of 15 failing", or this card records the correction.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Low | card Pre-flight ("151 tests, 7 failing before the code") | The number is wrong. At 1ec084f (only the test file changed) the disclaimer file fails 5 of 15 tests (the AC1, AC2, AC3, AC4 and AC8 (m1) tests), and no other file changed. AC7 passes on the old code, which is right for a regression guard. | A stated figure does not match a re-run (pre-flight's "re-run every number"). |

- [x] AC6 — Coordinator edit 2026-12-29 (from `p6-f02-map-sync-2` round 1 finding 3). The worker process needs the same guard, but no worker entry exists in the app yet. Done when the start-up check is one exported `content-policy` function (for example `guardDraftsAtStart({mode, now})`) that `register` calls, with tests, so the card that creates the worker entry calls the same function; the card records which card that is (grep the board for the worker entry) and adds a dated note to that card's handoff log.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f04-01-dated-disclaimer-wording.m1-gathered.md` §Review | the verdict these rows come from |
| `ebook-app/src/modules/content-policy/index.ts` | `draftsInForce`, `instant` |
| `ebook-app/src/instrumentation.ts` | start-up |
| `ebook-app/src/modules/accounts/adapters/stand-in.ts` | the `APP_MODE` convention |
| `ebook-app/test/content-policy-disclaimer.test.ts` | tests to extend |

## Out of scope

- Any module but `content-policy` and `instrumentation.ts`. The wording text and the legal sentence (owner's).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md` (implementation checklist), 2026-12-29; nothing to fix.

- Modules touched: `content-policy/index.ts`, `src/instrumentation.ts`, `test/content-policy-disclaimer.test.ts`, `test/instrumentation.test.ts`. `test/startup-refusal.test.ts` untouched (see AC1 note). Branch based on origin/master fb73e47; `npm ci` run.
- Tests first: commit 05fba59 holds the tests only; on that code `tsc` fails (no `guardDraftsAtStart` export) and the new tests cannot run. Then 7f9c606 (code). Full `npm test` 292/292, `tsc` 0, `build` ok, `git status` clean.
- "Production" means what `refuseUnlessLocal` means: any `APP_MODE` but `local` (an unset or empty one too). No new variable. Because `register` refuses the sign-in stand-in first in every non-local mode, the refusal path of the guard is reached only through `guardDraftsAtStart` itself (the worker entry, which has no stand-in call, and tests); `register` is tested for the local warning.

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `guardDraftsAtStart` in `content-policy/index.ts`, called by `register` after the four `setup()` calls and before `db.close()`. Tests: local warns once naming each draft and does not throw (`content-policy-disclaimer.test.ts` "AC1, AC6 (m2)" x3; `instrumentation.test.ts` "AC1, AC6 (m2)" runs `register` on a real local Postgres); refusal in `production`, `staging`, `''`, unset, naming each, no warning; silent in local and production once every wording in force is approved. | yes |
| AC2 | `instant` accepts `:60` only at 23:59 UTC in any offset (as `book-model/schema-check.ts` `isDateTime` does) and reads it as one second after 23:59:59. Test "AC2 (m2)": five forms for `disclaimer`, two for `setDisclaimer` (stored `effective_from` checked), four refused (23:58:60, 12:00:60, :61, 23:59:60+05:30). | yes |
| AC3 | Recorded below: the check-to-commit window is accepted; the B20 await-then-refuse case has no card to carry it to (see Note 1). | yes, with Note 1 |
| AC4 | Test "AC4 (m2)": an approved wording added at 1990-01-01T00:00:00Z; at that exact instant `draftsInForce` no longer lists legal/en and agrees with `disclaimer` for all six pairs; one second earlier it is a draft. Mutant `<` fails 1 test. | yes |
| AC5 | Correction recorded below: the parent's "151 tests, 7 failing before the code" should read "5 of 15 tests of the disclaimer file failing" (the reviewer's own re-run at 1ec084f; the parent is in `done/` and is not edited). | yes |
| AC6 | `guardDraftsAtStart({mode, now, warn?})` is the one exported function; `register` calls it with `{mode: process.env.APP_MODE, now: Date.now}`. The card that creates the worker entry is `p6-f02-11-pay-accepts-order` (its AC5 already names the call); dated note added to its handoff log. | yes |

Notes recorded for AC3 and AC5:

1. AC3. Round-2 finding 2 of the parent: the window between `setDisclaimer`'s check of `effectiveFrom` against `now()` and the insert commit (a few milliseconds) is ACCEPTED as very unlikely; the clock is read once, which is all this card claims. The B20 caller that awaits before calling `setDisclaimer` and then gets `invalid-input` for an `effectiveFrom` it chose as "now" must pick a time a little ahead of the call. No card builds the B20 admin screen yet: `grep -il B20 board/todo` finds only design-gate cards, and `p6-f11-*` has no disclaimer wording screen. It is reported to the coordinator to be named on the card that creates it; this card cannot name one that does not exist.
2. AC5. The figure is "5 of 15 failing" (parent `p6-f04-01-dated-disclaimer-wording.m1-gathered` round 1 finding 6, measured by the reviewer at 1ec084f). I did not re-run 1ec084f.

Mutants (content-policy suite, 20 tests; `register` mutants on `instrumentation.test.ts`):

| Mutant | Result |
|---|---|
| `effective_from <= $1` to `<` in the drafts query | killed (1) |
| `mode !== 'local'` to `mode === 'production'` | killed (1) |
| guard never fires (`drafts.length === 99`) | killed (1) |
| warn replaced by a throw | killed (2) |
| warning and refusal omit kind, language and wording ref | killed (2) |
| leap second not moved one second on | killed (1) |
| leap second accepted in any minute | killed (1) |
| `second > 60` to `> 61` | survives: equivalent, `:61` is then an invalid `Date` and is refused anyway |
| `register` passes `'production'` as the mode | killed (2) |
| `register` does not call the guard | killed (1) |
| `register` passes `'local'` as the mode always | survives: the stand-in refusal runs first in every non-local mode, so no `register` test can see it |

No paid call, no `.env.local` read, no SIGKILL of a Postgres, no `ipcrm`.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: PASS, 2026-12-29

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/instrumentation.test.ts (AC1, AC6 (m2) test); card Pre-flight line 90 and mutant row "`register` passes `'local'` as the mode always" | AC1 asks that `register` refuse to start when the mode is not local, but no test covers that refusal. The card says no `register` test can see it. That is wrong: a test can be written today. A probe set `APP_MODE=local` and `DATABASE_URL` to a `startTestPg` URL, called `register()`, then set `APP_MODE=production` before the first `await` resumed. It rejects with /draft/ on the current code. It also kills both `register` mutants that survive the shipped suite: `mode: 'local'` hard-coded, and `.catch(() => {})` on the guard. | `p6-f02-11` AC5 edits this `register` next: it adds `billing.setup()` and a `jobs` instance. If that edit hard-codes the mode or catches the guard's throw, every test still passes. Once `p6-f01-06` AC5 stops refusing the stand-in outside local mode, the web process then starts in production with all six draft wordings in force. Follow-up card on `test/instrumentation.test.ts`, to merge before `p6-f01-06`. |
| 2 | Low | card Pre-flight Note 1 (AC3) | The claim "no card builds B20" is true. But the await-then-refuse case is now written only on this card and in a chat report to the coordinator. The plan that owns B20 is not named. That plan is `plans/feature-11-admin.md`: Risk 11 ("A wording card after `p5-03` and feature 12's translations: AC28-AC31") and Risk 14. `plans/feature-04-validator.md` Risk 6 also sends B20 to "feature 11 later". | The planner who cuts the B20 card from the feature-11 plan reads neither this card nor the chat. They build a "takes effect now" default that awaits before calling `setDisclaimer`, and saving fails at random with `invalid-input` on `effectiveFrom`. Follow-up: the coordinator adds the case to the feature-11 plan's known-issues (`plans/known-issues-plans.md`) or to its Risk 11 line. |

Notes: Diff fb73e47..7f9c606 inside declared modules; tests first (05fba59) then code (7f9c606). Trial merge onto fb73e47: tsc 0, build 0, npm test 292 (290 pass, 1 skipped env, 1 failed: start-up-database-app.test.ts:55 AC4 tmpdir race with another session's ebook-app-pg-* folder; alone 4/4). Card files: disclaimer 20/20, instrumentation 2/2. Worker guard refuses in production, staging, '' and unset, naming each draft; carry to p6-f02-11 correct. Leap second :60 only at 23:59 UTC, read as 00:00:00 next day; boundary test kills <. Mutants: 10 killed; survived: leap fraction kept (unreachable), guard throwing on own error (unreachable), mode case-insensitive (matches refuseUnlessLocal), id asc (predates card), register 'local' and .catch (finding 1).
````

Closure: Passed; finding 1 to `p6-f04-01-dated-disclaimer-wording.m3-gathered`; finding 2 to known-issues-plans; merged at 1ab38d1

## Handoff log

- 2026-12-29 implementer: seeded at the closure of `p6-f04-01-dated-disclaimer-wording.m1-gathered`. Not claimed.
- 2026-12-29 coordinator: added AC6 (worker-process half of the start-up guard, from `p6-f02-map-sync-2` round 1 finding 3).
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (planner, `p6-f02-recut-05`): now depends on `p6-f02-05a-order-draft-kept`. AC1 calls `draftsInForce` in `register`, which needs `db.connect` and `content-policy`'s `setup()` there first; on master `register` connects nothing (it only refuses the stand-in). 05a adds the connect and every module's `setup()` to `register` (its AC5); this card calls the check after them. It holds `content-policy` as `p6-f02-05b-refused-topics-read` does, and `ebook-app/test` as most open code cards do: `claim.sh` keeps them apart. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (planner, `p6-f02-recut-05` round 1 fixes): 05a's start-up AC is now AC4: under `APP_MODE=local` with no `DATABASE_URL` it starts `embedded-postgres` (ADR 0002 D1, D6), so AC1's "local work is never blocked" holds: `register` reaches `draftsInForce` in local mode without any setting, and only a mode other than local without `DATABASE_URL` is refused, before this card's check. `register` closes its pool after the four `setup()` calls: put the check before that `db.close()`. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9 (implementer, Sonnet 5.5): built test-first on fb73e47; branch pushed unmerged; no B20 admin card exists to carry the await-then-refuse case (Pre-flight Note 1); `p6-f02-11` is the card that creates the worker entry and calls `guardDraftsAtStart`.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: released to review/ (round 1). implemented, awaiting review
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: released to done/. Passed: round 1 VERDICT: PASS

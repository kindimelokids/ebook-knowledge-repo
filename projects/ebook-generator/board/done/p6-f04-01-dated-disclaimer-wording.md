---
id: p6-f04-01-dated-disclaimer-wording
title: "Give the disclaimer wording in force when a book was ordered, per kind and language; an admin change adds, never overwrites"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/content-policy]
depends_on: [p6-f02-02-topic-check]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T13:52:55+0530
branch: card/p6-f04-01-dated-disclaimer-wording
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p6-f04-01-dated-disclaimer-wording — The disclaimer wording in force when a book was ordered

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

`content-policy.disclaimer(kind, lang, at)` answers the wording (heading and paragraphs, with its `wordingRef`) for medical, legal or financial content that was in force at the time `at`, and `setDisclaimer` adds a new dated wording without ever changing an old one, so a book ordered before a change keeps its wording in every version (feature-04 AC12, D2). The six drafts (three kinds, English and Hindi) are seeded for the owner to approve before launch. It adds `policy_disclaimers` to `content-policy`, which `p6-f02-02` creates.

## Why these dependencies

`p6-f02-02` creates `content-policy`, its migration folder and `db`; it is the only other open card on `content-policy`.

## Acceptance criteria

- [ ] AC1 — Given `content-policy`'s own migration (through `db.migrate`), when it runs, then `policy_disclaimers` exists and holds the six seeded drafts (medical, legal, financial × English, Hindi), each effective from 1970-01-01T00:00:00Z so that every order finds one, drafted from `book-design.md` §C5 and marked draft for the owner's approval and the Hindi native reader (SPEC Left to Phase 4; HANDOFF 2026-12-23).
- [ ] AC2 — Given a wording W1 effective from T0 and W2 for the same kind and language effective from T2, when `disclaimer(kind, lang, at)` runs with `at` an ISO 8601 date-time string (as `Profile.orderedAt`; known-issues-f03 §4 finding 9) between T0 and T2, then it returns W1's `{wordingRef, heading, paragraphs}`; at or after T2 it returns W2's (feature-04 AC12, D2; plan §Validator interface).
- [ ] AC3 — Given `setDisclaimer(kind, lang, {heading, paragraphs}, effectiveFrom)`, when it runs, then it adds a row and returns its new `wordingRef`; no code path updates or deletes a row, and a heading or paragraph that is empty or holds a line break (book-schema `Text`) is refused with the rule broken.
- [ ] AC4 — Given a kind and language with no wording in force at `at`, when `disclaimer` runs, then it answers `{error: 'no-wording'}`, never another language's wording and never empty text.
- [ ] AC5 — Given the tests, then they run on `db` and an injected clock with no network, and cover a Hindi wording returned in Devanagari unchanged.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-04-validator.md` §Phase table, §Validator interface (rows `content-policy.disclaimer`, `setDisclaimer`) | the exact calls |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §E. Disclaimer page, §Open questions (D2) | what the wording is for, and which one a book keeps |
| `projects/ebook-generator/specs/SPEC.md` §Constraints and decisions (C6), §Left to Phase 4 (disclaimer wording row) | drafts, approved by the owner before launch |
| `projects/ebook-generator/research/book-design.md` §C5 — Front and back matter | what a disclaimer page says in common practice |
| `projects/ebook-generator/architecture/book-schema.json` `$defs` `DisclaimerPage`, `Text` (read with a line limit: lines 1-936 are the schema) | the shape the wording is copied into |
| `projects/ebook-generator/architecture/module-map.md` §Modules (row `content-policy`), §Rules every module keeps (2, 4) | interface, own tables, injected clock |
| `projects/ebook-generator/specs/features/known-issues-f04.md` INDEX only | the feature's list; every entry is accounted in the plan |

Known-issues lists by the rule for `content-policy` (re-run 2026-12-29): none names it; the feature's list above.

## Out of scope

- The admin's screen for the wording (B20) → `p5-09` or feature 11's later slice (plan Risk 6).
- Putting the page in a book → `p6-f04-05`; checking it → `p6-f04-04`; drawing it → `p6-f04-02`.
- The other seven languages' wordings → feature 12's later launches.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 1 item fixed (a test type error from tsc).

## AC evidence

Branch `card/p6-f04-01-dated-disclaimer-wording`, round-1 fixes at e58bc1f (failing tests first, in their own commit before it); `test/content-policy-disclaimer.test.ts`; full suite 85/85, `tsc` clean, `build` ok.

| AC | Evidence |
|---|---|
| AC1 | `migrations/002-disclaimers.sql`; tests "AC1: the migration creates..." and "AC1, AC5: every kind and language..." (six rows, 1970-01-01, status `draft`) |
| AC2 | "AC2: a later wording is returned from its date..."; "AC2: an at that is not an ISO date-time is refused" |
| AC3 | "D2: setDisclaimer refuses an effectiveFrom earlier than now" (round 1 High 1; equal to now allowed); "map rule 4: now is a number" (High 2); "an impossible date is refused" (Medium 5); "AC3: setDisclaimer refuses empty or line-broken text..." (returns `{error:'invalid-text', rule, field}`); append-only trigger, "no code path, not even raw SQL, updates or deletes"; "records when it was added, by the injected clock" |
| AC4 | "AC4: a language with no wording gives no-wording" |
| AC5 | all tests on `db` (test Postgres), fake AI, injected `now`; Hindi Devanagari returned unchanged |

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: FAIL, 2026-12-29

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/content-policy/index.ts:103-123 (`setDisclaimer`, `effectiveFrom`) | `setDisclaimer` accepts an `effectiveFrom` earlier than the injected `now()`. That breaks D2 ("an admin's change applies only to books ordered after it"), which the card's Goal cites. `now` is used only to stamp `created_at`. | Probed with now=2027-05-01: `setDisclaimer('financial','en',F2,'2027-01-01T00:00:00Z')` returns `disc-9`, and `disclaimer('financial','en','2027-02-01T00:00:00Z')` now gives F2 instead of the seeded wording. A realistic case: the owner approves the drafts the only way the code allows, by re-adding them from 1970 (the seeds' own date) after sample or beta orders exist. Every book ordered before that gets a new `wordingRef`. The f04 disclaimer rule (plan §Validator interface: "Each wording equals `disclaimer(kind, lang, orderedAt)` in `wordingRef`, heading and paragraphs") then fails every later version of those books, because `library` keeps the old wording (map rule 6). Rewrites and fixes fail with `{wording: kind}`. |
| 2 | High | src/modules/content-policy/index.ts:65 | `createContentPolicy({ ai, now = () => new Date() }: { ai; now?: () => Date })` breaks module-map rule 4 / A16: "`now: () => number` in milliseconds since the epoch". The map row still reads `createContentPolicy({ai})`. Because `now` is optional, a caller that follows the map silently gets the wall clock, which rule 4 forbids. | The f02 test cards share a clock `{ now: () => number }` and build modules through `unknown` casts (`card/p6-f02-03-quote-tests` `tests/f02-quote/support.ts:18,50`), so tsc does not catch a mismatch. `createContentPolicy({ai, now: clock.now})` makes every `setDisclaimer` throw "now(...).toISOString is not a function". `p6-f04-03` (test-writer) and app wiring that follow the map will hit this. |
| 3 | Medium | migrations/002-disclaimers.sql:12, 26-38; index.ts:90-100 | Nothing stops the drafts from shipping. `status` is never read, `disclaimer()` does not return it, and the trigger forbids the UPDATE that would set it to `approved`. The marker can never change and does nothing. The only approval path is adding new rows, which runs into finding 1. Approval rests only on the HANDOFF owner item ("six disclaimer wordings to approve; Hindi native reader"). | If launch goes ahead with that item missed, every medical, legal or financial book carries the unapproved wording: generation and the validator accept it as in force, and the Hindi has had no native review. No code check fails. |
| 4 | Medium | migrations/002-disclaimers.sql:18-24; test/content-policy-disclaimer.test.ts:86 | The append-only trigger is `before update or delete ... for each row`. It has no `TRUNCATE` guard, and the table owner (the app's own role) can `ALTER TABLE ... DISABLE TRIGGER`. The test name "no code path, not even raw SQL, updates or deletes" claims more than the trigger delivers. No code path truncates today. | Probed: `truncate policy_disclaimers` succeeds and leaves 0 rows, after which `disclaimer('medical','hi',…)` returns `{error:'no-wording'}`. As a non-superuser owner role, `disable trigger` followed by `update ... set heading='changed'` succeeds. |
| 5 | Medium | index.ts:51-56 (`instant`) | The ISO check is a regex followed by `new Date()`, and V8 rolls impossible dates forward instead of rejecting them. This contradicts the card's own "refused, not guessed". | `setDisclaimer('legal','en',L2,'2027-02-30T00:00:00Z')` is accepted and stored as 2027-03-02. `disclaimer('medical','en','2027-02-29T23:00:00Z')` (2027 is not a leap year) returns the wording effective from 2027-03-01. An admin's date typo is silently moved, not refused. |
| 6 | Medium | index.ts:48, 92, 105-114 vs module-map.md:49 | The map row declares only `setDisclaimer → {wordingRef}` and `disclaimer → … \| {error:'no-wording'}`. The code also returns `{error:'invalid-text', rule, field}` and `{error:'invalid-input', field:'kind'\|'lang'\|'effectiveFrom'}`, and `disclaimer` throws on a malformed `at`. None of these is in the map (rule 7). | The B20 admin screen and `p6-f04-03` tests, written from the map, have no declared refusal shape to branch on. A generation caller does not expect a throw from `disclaimer`. |
| 7 | Medium | git history (single commit 5d58029); card Handoff log | There is no failing-first evidence. Tests and code are in one commit, and the log says the first run failed on a missing `pg`, "rather than on the missing feature", and then passed. The DoD Code gate's first item is unmet. | An auditor cannot show that any test failed against missing behaviour. Mitigated: 9 of 9 mutations were killed (see Notes). |
| 8 | Low | migrations/002-disclaimers.sql:32 (legal/en, legal/hi) | "it does not create a lawyer and client relationship" makes a claim about legal effect. That goes beyond "not advice; see a qualified professional", which the handoff log says no draft exceeds. "Money decisions carry risk, and you can lose money" is a general statement and acceptable. | The owner may approve a legal-effect sentence believing the drafts say only "not advice". book-design §C5 gives no wording and says Indian disclaimer rules were not researched. |
| 9 | Low | index.ts:51 | The regex rejects lowercase `t`/`z` and `+0530`, but RFC 3339 `date-time` (the schema's `orderedAt` format) allows lowercase. `disclaimer` then throws. | A schema-valid `orderedAt` of `2027-03-01t00:00:00z` makes `disclaimer` throw. No failure was identified if `orders` writes `toISOString()`. |

Notes: Diff 14e521c..5d58029 touches only content-policy (index.ts, migrations/002) plus test/; checkTopic's body unchanged (factory signature and return changed). 82/82, tsc exit 0, next build ok, git status clean; not a chain card. policy_disclaimers already in account-deletion.md:35; the map row's setup() still says it seeds only policy_refused_topics (map-side wording gap). Mutations 9/9 killed. Boundaries and time zones correct. Wording: drafts not kept from shipping (finding 3); apart from finding 8 they stay within "not advice, see a professional"; Hindi quality UNVERIFIED. Scratch worktree removed, Postgres stopped, no .env.local read, no paid call.
````


- Round 2: PASS, 2026-12-29

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | test/content-policy-disclaimer.test.ts:108-123 (D2 test) | No test covers an `effectiveFrom` with a time-zone offset. The code handles offsets correctly: `+05:30` and `-04:00` values before `now()` are refused, and `05:30:00+05:30` equal to `now()` is allowed. But a mutant that compares as text (`effectiveFrom < new Date(now()).toISOString()`) passes all 22 content-policy tests. | Under that mutant, with now=2027-05-01T00:00Z, `setDisclaimer('financial','en',T,'2027-05-01T05:29:59+05:30')` (that is 2027-04-30T23:59:59Z, in the past) would be accepted, and no test fails. This is a regression the suite would miss. The current code has no failure. |
| 2 | Low | src/modules/content-policy/index.ts:119, 129 | `now()` is read twice: once for the past-date check and once for `created_at`. Probe: with the clock moving from +10 s to +20 s, an `effectiveFrom` equal to the first reading is accepted, and the row gets `effective_from` 00:00:10 and `created_at` 00:00:20. Any `effectiveFrom` equal to `now()` leaves a window that lasts until the insert commits. Reading the clock once would not close it. | An order with `orderedAt` inside the window, whose disclaimer is fetched before the commit, gets the old wording. Later lookups return the new one. This needs the fetch to happen within milliseconds of the order, so it is very unlikely. A related point: a caller (the B20 admin screen, out of scope) that computes "now" and then awaits anything before calling `setDisclaimer` gets `invalid-input` on `effectiveFrom`. |

Notes: Scope 14e521c..e58bc1f (3 commits); 85/85, tsc 0, next build 0, git status clean; not a chain card. High 1 fixed (1 ms, 0.1 ms, 0.5 ms before refused; +05:30 and -04:00 past values refused; equal to now() allowed in Z and +05:30; only writers are the index.ts:127 INSERT and the 1970 seeds). High 2 fixed (now: () => number required; only callers are the two content-policy test files, both number clocks; no bare new Date() or Date.now). Medium 5 fixed (impossible dates, 24:00, :60, +99:99, 2100-02-29 refused; 2028-02-29, 2400-02-29 accepted; disclaimer throws on an impossible at). Mutations 8, 7 killed; text comparison survived (finding 1). Tests first: 657e963 fails 5 tests and tsc on the old code. checkTopic unchanged. Cleanup done; no .env.local read; no paid call.
````

Closure: Passed. Findings 1-2 to `p6-f04-01-dated-disclaimer-wording.m1-gathered`; merged at 2e769b0.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: written by `p5-03-plan-f04-validator` (plan `plans/feature-04-validator.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 implementer (Sonnet 5.5): built test-first in `content-policy` only. The six wordings are DRAFTS written by the implementer, not taken from the spec (it has none): marked `status = 'draft'` and UNVERIFIED in the migration. Owner must approve all six; a native Hindi reader must check the Hindi ones (SPEC Left to Phase 4). No legal claim beyond "not advice, see a qualified professional". `createContentPolicy` gained an optional `now` clock; the topic check is untouched. First test run failed on a missing `pg` (worktree had no node_modules) rather than on the missing feature; it passed after `npm ci`. Released to review.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). implemented, awaiting reviewer-code
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to in-progress/. round 1 FAIL, fixing Highs
- 2026-12-29 implementer (Sonnet 5.5), round 1 fixes (failing tests committed alone first, then the fix; this is the failing-first evidence for Medium 7's ACs):
  - High 1 fixed: `setDisclaimer` refuses an `effectiveFrom` earlier than `now()` with `{error: 'invalid-input', field: 'effectiveFrom'}` (no new error code, **for the map**); equal to `now()` is allowed.
  - High 2 fixed: `createContentPolicy({ai, now})`, `now: () => number` (epoch ms), now **required** (map rule 4 forbids a silent wall clock). All callers updated, `test/content-policy.test.ts` included. The map row's `createContentPolicy({ai})` must read `{ai, now}`: map-sync, not this card.
  - Medium 5 fixed with High 1 (same parsing): impossible dates (30 February) are refused by `setDisclaimer` and make `disclaimer` throw, as any malformed `at` does.
  - Going to `p6-f04-01-dated-disclaimer-wording.m1-gathered`: Mediums 3, 4, 6, 7 (7 is answered here, so the m1 card may drop it), and Lows 8, 9.
  - For Medium 3: the approval path for the drafts is "add the approved wording as a new row effective from now". With High 1 fixed that is safe for past orders. The m1 card builds a guard against draft wording shipping (the `status` column is read by nothing today and the trigger forbids changing it).
  - Round 1's note that the map row's `setup()` says it seeds only `policy_refused_topics` is a map-side gap for map-sync.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 2). round 1 Highs fixed, awaiting round 2
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to done/. Passed: round 2 VERDICT: PASS

---
id: p6-f04-01-dated-disclaimer-wording
title: "Give the disclaimer wording in force when a book was ordered, per kind and language; an admin change adds, never overwrites"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/src/modules/content-policy]
depends_on: [p6-f02-02-topic-check]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T13:52:55+0530
branch: card/p6-f04-01-dated-disclaimer-wording
created: 2026-12-29
review_round: 1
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

Branch `card/p6-f04-01-dated-disclaimer-wording`, commit 5d58029; `test/content-policy-disclaimer.test.ts`; full suite 82/82, `tsc` clean, `build` ok.

| AC | Evidence |
|---|---|
| AC1 | `migrations/002-disclaimers.sql`; tests "AC1: the migration creates..." and "AC1, AC5: every kind and language..." (six rows, 1970-01-01, status `draft`) |
| AC2 | "AC2: a later wording is returned from its date..."; "AC2: an at that is not an ISO date-time is refused" |
| AC3 | "AC3: setDisclaimer refuses empty or line-broken text..." (returns `{error:'invalid-text', rule, field}`); append-only trigger, "no code path, not even raw SQL, updates or deletes"; "records when it was added, by the injected clock" |
| AC4 | "AC4: a language with no wording gives no-wording" |
| AC5 | all tests on `db` (test Postgres), fake AI, injected `now`; Hindi Devanagari returned unchanged |

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: written by `p5-03-plan-f04-validator` (plan `plans/feature-04-validator.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 implementer (Sonnet 5.5): built test-first in `content-policy` only. The six wordings are DRAFTS written by the implementer, not taken from the spec (it has none): marked `status = 'draft'` and UNVERIFIED in the migration. Owner must approve all six; a native Hindi reader must check the Hindi ones (SPEC Left to Phase 4). No legal claim beyond "not advice, see a qualified professional". `createContentPolicy` gained an optional `now` clock; the topic check is untouched. First test run failed on a missing `pg` (worktree had no node_modules) rather than on the missing feature; it passed after `npm ci`. Released to review.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). implemented, awaiting reviewer-code
